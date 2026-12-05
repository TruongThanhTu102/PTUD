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
            $ns = q($c, $_SESSION['maNhanSu'] ?? '');
            $v = [];
            foreach ($data as $key => $value) if (is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'nhapdiem':
                    $dem = 0;
                    if (!is_array($data['scores'] ?? null)) throw new Exception('Chưa nhập điểm.');
                    foreach ($data['scores'] as $paper => $score) {
                        if ($score === '') {
                            continue;
                        }
                        if (!is_numeric($score) || $score < 0 || $score > 10) {
                            throw new Exception('Điểm phải từ 0 đến 10.');
                        }
                        $id = q($c, $paper);
                        $score = q($c, $score);
                        $r = $c->query("SELECT b.maBaiThi FROM BaiThi b
                       JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                       JOIN PhamViCham v USING(maBaiThi)
                       JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                       JOIN HoiDong h USING(maHoiDong)
                       JOIN HoSoTuyenSinh hs ON hs.maHoSo=b.maHoSo
                       WHERE b.maBaiThi=$id AND b.maKyTuyenSinh=$k AND b.maPhach IS NOT NULL AND b.trangThai<>'Vắng thi' AND p.maNhanSu=$ns AND p.trangThai<>'Đã hủy' AND h.loaiHoiDong='Chấm thi' AND h.trangThai='Đang hoạt động' AND k.trangThaiCongBoDiem=0
                         AND hs.trangThai<>'Đã hủy' FOR UPDATE");
                        if (!$r->num_rows) {
                            throw new Exception('Ngoài phạm vi hoặc điểm đã công bố.');
                        }
                        $c->query("UPDATE BaiThi SET diemSo=$score,trangThai='Đã chấm' WHERE maBaiThi=$id");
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
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectBaiThi($maKy, $maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $sql = "SELECT DISTINCT b.maBaiThi,b.maPhach,b.maMonThi,b.maPhongThi,b.diemSo
                FROM BaiThi b
                JOIN PhamViCham v USING(maBaiThi)
                JOIN PhanCong p ON p.maPhanCong=v.maPhanCong AND p.maMonThi=b.maMonThi AND p.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN HoiDong h USING(maHoiDong)
                JOIN HoSoTuyenSinh hs ON hs.maHoSo=b.maHoSo
                WHERE b.maKyTuyenSinh=$k AND b.maPhach IS NOT NULL AND p.maNhanSu=$ns AND p.trangThai<>'Đã hủy' AND h.loaiHoiDong='Chấm thi' AND h.trangThai='Đang hoạt động'
                  AND hs.trangThai<>'Đã hủy'";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
