<?php
include_once("ketnoi.php");
// UC19 – Xử lý dữ liệu của chức năng này.
class clsMDiemPhucKhao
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
                case 'diempk':
                    if (($data['confirmed'] ?? '') !== '1') {
                        throw new Exception('Cần xác nhận hai người chấm đã hoàn thành việc chấm.');
                    }
                    if (!is_numeric($data['score'] ?? null) || $data['score'] < 0 || $data['score'] > 10) {
                        throw new Exception('Điểm không hợp lệ.');
                    }
                    $r = $c->query("SELECT d.*,b.diemSo,b.maMonThi,p.maHoiDong FROM DonPhucKhao d
                       JOIN BaiThi b USING(maBaiThi)
                       JOIN PhanCong p ON p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi AND EXISTS (SELECT 1 FROM PhanCongPhucKhao x JOIN PhanCong pc ON pc.maPhanCong=x.maPhanCong WHERE x.maYeuCau=d.maYeuCau AND pc.maHoiDong=p.maHoiDong)
                       JOIN HoiDong h USING(maHoiDong)
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                       WHERE d.maYeuCau=$id AND b.maKyTuyenSinh=$k AND p.maNhanSu=$ns AND p.trangThai<>'Đã hủy' AND h.trangThai='Đang hoạt động' AND h.loaiHoiDong='Phúc khảo' AND k.trangThaiCongBoKetQua=0 AND d.trangThai='Đang chấm' FOR UPDATE")->fetch_assoc();
                    if (!$r) {
                        throw new Exception('Không có quyền hoặc đơn chưa được phân công.');
                    }
                    $hd = q($c, $r['maHoiDong']);
                    $check = $c->query("SELECT x.maNhanSu FROM PhanCongPhucKhao x
                       JOIN PhanCong p USING(maPhanCong)
                       JOIN NhanSu n ON n.maNhanSu=x.maNhanSu
                       WHERE x.maYeuCau=$id AND p.maHoiDong=$hd AND p.maNhanSu=x.maNhanSu AND p.trangThai<>'Đã hủy' AND n.trangThaiHoatDong='Đang hoạt động'");
                    if ($check->num_rows !== 2) {
                        throw new Exception('Cần đủ hai cán bộ chấm hợp lệ.');
                    }
                    $new = q($c, maMoi('KPK'));
                    $old = q($c, $r['diemLucDangKy'] ?? $r['diemSo']);
                    $bt = q($c, $r['maBaiThi']);
                    $c->query("INSERT INTO KetQuaPhucKhao(maKetQuaPhucKhao,maYeuCauPhucKhao,diemTruocPhucKhao,diemSauPhucKhao,maNhanSu,maHoiDong,trangThai) VALUES($new,$id,$old,{$v['score']},$ns,$hd,'Đã công bố')");
                    $c->query("UPDATE BaiThi SET diemSo={$v['score']} WHERE maBaiThi=$bt");
                    $c->query("UPDATE DonPhucKhao SET trangThai='Đã hoàn thành' WHERE maYeuCau=$id");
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
    
    // Truy vấn danh sách đơn chờ chấm
    public function selectDonChoCham($maKy, $maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $sql = "SELECT d.maYeuCau,b.maPhach,b.maMonThi,d.diemLucDangKy,d.trangThai,(SELECT GROUP_CONCAT(n.hoTen SEPARATOR ', ')
                FROM PhanCongPhucKhao x
                JOIN NhanSu n USING(maNhanSu)
                WHERE x.maYeuCau=d.maYeuCau) nguoiCham
                FROM DonPhucKhao d
                JOIN BaiThi b USING(maBaiThi)
                WHERE b.maKyTuyenSinh=$k AND EXISTS(SELECT 1
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                WHERE p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi AND p.maNhanSu=$ns AND h.loaiHoiDong='Phúc khảo' AND h.trangThai='Đang hoạt động' AND p.trangThai<>'Đã hủy') AND d.trangThai='Đang chấm' AND EXISTS (SELECT 1 FROM PhanCongPhucKhao x JOIN PhanCong pc ON pc.maPhanCong=x.maPhanCong JOIN PhanCong a ON a.maHoiDong=pc.maHoiDong WHERE x.maYeuCau=d.maYeuCau AND a.maNhanSu=$ns AND a.maMonThi=b.maMonThi AND a.maKyTuyenSinh=b.maKyTuyenSinh AND a.trangThai<>'Đã hủy')";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    
    // Truy vấn danh sách tất cả đơn (Đã sửa để lấy thêm điểm sau phúc khảo)
    public function selectAllDon($maKy, $maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $sql = "SELECT d.maYeuCau,b.maPhach,b.maMonThi,d.diemLucDangKy,
                kq.diemSauPhucKhao, d.trangThai,
                (SELECT GROUP_CONCAT(n.hoTen SEPARATOR ', ')
                FROM PhanCongPhucKhao x
                JOIN NhanSu n USING(maNhanSu)
                WHERE x.maYeuCau=d.maYeuCau) nguoiCham
                FROM DonPhucKhao d
                JOIN BaiThi b USING(maBaiThi)
                LEFT JOIN KetQuaPhucKhao kq ON kq.maYeuCauPhucKhao = d.maYeuCau
                WHERE b.maKyTuyenSinh=$k AND EXISTS(SELECT 1
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                WHERE p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi AND p.maNhanSu=$ns AND h.loaiHoiDong='Phúc khảo' AND h.trangThai='Đang hoạt động' AND p.trangThai<>'Đã hủy')";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}