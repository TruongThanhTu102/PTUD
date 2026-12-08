<?php
include_once("ketnoi.php");
// UC18 – Xử lý dữ liệu của chức năng này.
class clsMNhapDiem
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky, $conn = null)
    {
        $p = new clsKetNoi();
        $c = $conn ?? $p->moketnoi();
        if (!$conn) {
            $c->begin_transaction();
        }
        try {
            $k = q($c, $ky);
            $trangThaiKy = trangThaiKySQL($c, 'k');
            $ns = q($c, ($_SESSION['maNhanSu'] ?? ''));
            $v = [];
            foreach ($data as $key => $value) if (is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'nhapdiem':
                    if ($act === 'resettest') {
                        if ($ky !== 'KYUC18' || ($_SESSION['maNhanSu'] ?? '') !== 'NSUC18'
                            || ($data['kyTest'] ?? '') !== 'KYUC18') {
                            throw new Exception('Chỉ được đặt lại dữ liệu test UC18 bằng tài khoản kiểm thử.');
                        }
                        if (!$c->query("SELECT 1 FROM KyTuyenSinh WHERE maKyTuyenSinh='KYUC18' FOR UPDATE")->num_rows) {
                            throw new Exception('Chưa nhập dữ liệu test UC18.');
                        }
                        $c->query("UPDATE BaiThi
                                   SET diemSo=NULL,trangThai='Chưa chấm'
                                   WHERE maKyTuyenSinh='KYUC18'
                                     AND maBaiThi IN ('BTUC1801','BTUC1802','BTUC1803','BTUC18X')");
                        $c->query("UPDATE HoSoTuyenSinh
                                   SET daDuThi=0
                                   WHERE maKyTuyenSinh='KYUC18'
                                     AND maHoSo IN ('HSUC1801','HSUC1802','HSUC1803','HSUC18X')");
                        $c->query("UPDATE KyTuyenSinh
                                   SET trangThaiCongBoDiem=0,ngayCongBoDiem=NULL,
                                       trangThaiCongBoKetQua=0,ngayCongBoKetQua=NULL
                                   WHERE maKyTuyenSinh='KYUC18'");
                        break;
                    }
                    $dem = 0;
                    $subject = $data['subject'] ?? '';
                    $room = $data['room'] ?? '';
                    if (!is_string($subject) || trim($subject) === '' || !is_string($room) || trim($room) === '') {
                        throw new Exception('Chọn môn thi và phòng thi.');
                    }
                    $subject = q($c, trim($subject));
                    $room = q($c, trim($room));
                    $assignedRoom = $c->query("SELECT b.maBaiThi
                       FROM BaiThi b
                       JOIN PhamViCham v ON v.maBaiThi=b.maBaiThi
                       JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                       JOIN HoiDong h USING(maHoiDong)
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                       WHERE b.maKyTuyenSinh=$k AND b.maMonThi=$subject AND b.maPhongThi=$room
                         AND p.maNhanSu=$ns AND p.trangThai<>'Đã hủy'
                         AND h.loaiHoiDong='Chấm thi' AND h.trangThai='Đang hoạt động'
                         AND k.trangThaiCongBoDiem=0 AND $trangThaiKy<>'Đã kết thúc'
                       LIMIT 1 FOR UPDATE");
                    if (!$assignedRoom->num_rows) {
                        throw new Exception('Phòng thi không thuộc phạm vi được phân công.');
                    }
                    if (!is_array($data['scores'] ?? null)) {
                        throw new Exception('Chưa nhập điểm.');
                    }
                    foreach ($data['scores'] as $paper => $score) {
                        if (!is_string($score) && !is_numeric($score)) {
                            throw new Exception('Điểm thi không hợp lệ. Vui lòng kiểm tra và nhập lại.');
                        }
                        $score = trim((string)$score);
                        if ($score === '') {
                            continue;
                        }
                        if (!preg_match('/^(?:0|[1-9]\d?)(?:\.\d{1,2})?$/', $score) || (float)$score > 10) {
                            throw new Exception('Điểm thi không hợp lệ. Vui lòng kiểm tra và nhập lại.');
                        }
                        $id = q($c, $paper);
                        $scoreSql = q($c, $score);
                        $r = $c->query("SELECT b.maBaiThi FROM BaiThi b
                       JOIN PhamViCham v ON v.maBaiThi=b.maBaiThi
                       JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                       JOIN HoiDong h USING(maHoiDong)
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                       WHERE b.maBaiThi=$id AND b.maKyTuyenSinh=$k AND b.maMonThi=$subject AND b.maPhongThi=$room
                         AND b.maPhach IS NOT NULL AND b.trangThai<>'Vắng thi'
                         AND p.maNhanSu=$ns AND p.trangThai<>'Đã hủy'
                         AND h.loaiHoiDong='Chấm thi' AND h.trangThai='Đang hoạt động'
                         AND k.trangThaiCongBoDiem=0 AND $trangThaiKy<>'Đã kết thúc' FOR UPDATE");
                        if (!$r->num_rows) {
                            throw new Exception('Bài thi không thuộc phạm vi chấm được phân công.');
                        }
                        $c->query("UPDATE BaiThi SET diemSo=$scoreSql,trangThai='Đã chấm' WHERE maBaiThi=$id");
                        $c->query("UPDATE HoSoTuyenSinh h JOIN BaiThi b USING(maHoSo) SET h.daDuThi=1
                            WHERE b.maBaiThi=$id AND h.daDuThi=0");
                        $dem++;
                    }
                    if ($dem === 0) throw new Exception('Chưa nhập điểm.');
                    break;
                default:
                    throw new Exception('Thao tác không hợp lệ.');
            }
            nhatKy($c, $page . ' - ' . $act, 'NghiepVu', $data['id'] ?? $ky);
            if (!$conn) {
                $c->commit();
            }
            return true;
        } catch (Throwable $e) {
            if (!$conn) {
                $c->rollback();
            }
            throw $e;
        } finally {
            if (!$conn) {
                $c->close();
            }
        }
    }
    private function phamViBaiThi($con, $maNhanSu)
    {
        $ns = q($con, $maNhanSu);
        $trangThaiKy = trangThaiKySQL($con, 'k');
        return "FROM BaiThi b
                JOIN PhamViCham v ON v.maBaiThi=b.maBaiThi
                JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN HoiDong h USING(maHoiDong)
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN MonThi m ON m.maMonThi=b.maMonThi
                WHERE p.maNhanSu=$ns AND p.trangThai<>'Đã hủy'
                  AND b.maPhach IS NOT NULL AND b.trangThai<>'Vắng thi'
                  AND h.loaiHoiDong='Chấm thi' AND (h.trangThai='Đang hoạt động' OR $trangThaiKy='Đã kết thúc')";
    }

    public function selectKy($maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $phamVi = $this->phamViBaiThi($con, $maNhanSu);
        $trangThaiKy = trangThaiKySQL($con, 'k');
        $re = $con->query("SELECT DISTINCT k.maKyTuyenSinh,k.namHoc,k.namTuyenSinh,$trangThaiKy AS trangThai
            $phamVi ORDER BY k.namTuyenSinh DESC");
        $p->dongketnoi($con);
        return $re;
    }

    public function selectMonThi($maKy, $maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $phamVi = $this->phamViBaiThi($con, $maNhanSu);
        $trangThaiKy = trangThaiKySQL($con, 'k');
        $sql = "SELECT DISTINCT m.maMonThi,m.tenMonThi,
                    (k.trangThaiCongBoDiem=1 OR $trangThaiKy='Đã kết thúc') AS chiXem
                $phamVi AND b.maKyTuyenSinh=$k
                ORDER BY m.tenMonThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Danh sách phòng chỉ gồm những phòng có bài thi trong phạm vi được giao.
    public function selectPhongThi($maKy, $maNhanSu, $maMonThi)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $trangThaiKy = trangThaiKySQL($con, 'k');
        $subject = q($con, $maMonThi);
        $sql = "SELECT DISTINCT b.maPhongThi,ph.tenPhongThi
                FROM BaiThi b
                JOIN PhamViCham v ON v.maBaiThi=b.maBaiThi
                JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN HoiDong h USING(maHoiDong)
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN PhongThi ph ON ph.maPhongThi=b.maPhongThi AND ph.maKyTuyenSinh=b.maKyTuyenSinh
                WHERE b.maKyTuyenSinh=$k AND b.maMonThi=$subject AND p.maNhanSu=$ns
                  AND b.maPhach IS NOT NULL AND b.trangThai<>'Vắng thi'
                  AND p.trangThai<>'Đã hủy' AND h.loaiHoiDong='Chấm thi'
                  AND (h.trangThai='Đang hoạt động' OR $trangThaiKy='Đã kết thúc')
                ORDER BY b.maPhongThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Danh sách bài thi không kèm thông tin nhận dạng thí sinh.
    public function selectBaiThi($maKy, $maNhanSu, $maMonThi, $maPhongThi)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $subject = q($con, $maMonThi);
        $room = q($con, $maPhongThi);
        $trangThaiKy = trangThaiKySQL($con, 'k');
        $sql = "SELECT DISTINCT b.maBaiThi,b.maPhach,b.maMonThi,m.tenMonThi,b.maPhongThi,b.diemSo,b.trangThai
                FROM BaiThi b
                JOIN PhamViCham v ON v.maBaiThi=b.maBaiThi
                JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN HoiDong h USING(maHoiDong)
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN MonThi m ON m.maMonThi=b.maMonThi
                WHERE b.maKyTuyenSinh=$k AND b.maMonThi=$subject AND b.maPhongThi=$room
                  AND b.maPhach IS NOT NULL AND b.trangThai<>'Vắng thi'
                  AND p.maNhanSu=$ns AND p.trangThai<>'Đã hủy'
                  AND h.loaiHoiDong='Chấm thi' AND (h.trangThai='Đang hoạt động' OR $trangThaiKy='Đã kết thúc')
                ORDER BY b.maPhach";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }

}
