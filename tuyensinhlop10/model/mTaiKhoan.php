<?php
include_once("ketnoi.php");
class clsMTK
{
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectTK($ten)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $ten = q($con, $ten);
        $sql = "SELECT a.*, v.tenVaiTro, COALESCE(n.hoTen,t.hoTen,a.tenDangNhap) AS hoTen FROM TaiKhoan a
                JOIN VaiTro v ON a.maVaiTro = v.maVaiTro
                LEFT JOIN NhanSu n ON a.maNhanSu=n.maNhanSu
                LEFT JOIN ThiSinh t ON a.maThiSinh=t.maThiSinh
                WHERE (a.tenDangNhap = $ten OR a.tenDangNhapCu = $ten) AND a.trangThai = 'Hoạt động'
                AND v.trangThai = 'Hoạt động' AND (a.maNhanSu IS NULL OR n.trangThaiHoatDong='Đang hoạt động')
                ORDER BY (a.tenDangNhap = $ten) DESC LIMIT 1";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return mysqli_fetch_assoc($re);
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectID($id)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $id = q($con, $id);
        $sql = "SELECT a.*, v.tenVaiTro, COALESCE(n.hoTen,t.hoTen,a.tenDangNhap) AS hoTen FROM TaiKhoan a
                JOIN VaiTro v ON a.maVaiTro = v.maVaiTro
                LEFT JOIN NhanSu n ON a.maNhanSu=n.maNhanSu
                LEFT JOIN ThiSinh t ON a.maThiSinh=t.maThiSinh
                WHERE a.maTaiKhoan = $id AND a.trangThai = 'Hoạt động'
                AND v.trangThai = 'Hoạt động' AND (a.maNhanSu IS NULL OR n.trangThaiHoatDong='Đang hoạt động')";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return mysqli_fetch_assoc($re);
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectQuyen($id)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $id = q($con, $id);
        $sql = "SELECT q.maQuyen FROM TaiKhoan a
                JOIN VaiTro v ON v.maVaiTro = a.maVaiTro
                JOIN VaiTroQuyen r ON r.maVaiTro = a.maVaiTro
                JOIN QuyenTruyCap q ON q.maQuyen = r.maQuyen
                LEFT JOIN TaiKhoanQuyen tq ON tq.maTaiKhoan=a.maTaiKhoan
                    AND tq.maQuyen=q.maQuyen
                WHERE a.maTaiKhoan = $id AND a.trangThai = 'Hoạt động'
                AND v.trangThai = 'Hoạt động' AND q.trangThai = 'Hoạt động'
                AND (a.maVaiTro <> 'ADMIN' OR tq.maQuyen IS NOT NULL)";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Đổi mật khẩu của chính tài khoản đang đăng nhập.
    public function doiMatKhau($id, $cu, $moi, $xacNhan)
    {
        if (strlen($moi) < 8 || $moi != $xacNhan) {
            throw new Exception('Mật khẩu mới phải có ít nhất 8 ký tự và khớp xác nhận.');
        }
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $i = q($con, $id);
        $con->begin_transaction();
        try {
            $sql = "SELECT matKhau FROM TaiKhoan WHERE maTaiKhoan=$i AND trangThai='Hoạt động' FOR UPDATE";
            $tk = mysqli_fetch_assoc($con->query($sql));
            if (!$tk || !password_verify($cu, $tk['matKhau'])) {
                throw new Exception('Mật khẩu hiện tại không đúng.');
            }
            $hash = q($con, password_hash($moi, PASSWORD_DEFAULT));
            $con->query("UPDATE TaiKhoan SET matKhau=$hash WHERE maTaiKhoan=$i");
            nhatKy($con, 'Đổi mật khẩu', 'TaiKhoan', $id);
            $con->commit();
        } catch (Throwable $e) {
            $con->rollback();
            throw $e;
        } finally {
            $p->dongketnoi($con);
        }
    }
    // Lấy nhật ký theo mã tài khoản, không lấy tên từ biểu mẫu.
    public function selectNhatKy($id, $toanQuyen)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $i = q($con, $id);
        $sql = "SELECT j.*, a.tenDangNhap, COALESCE(n.hoTen,t.hoTen) hoTen
                FROM NhatKyHeThong j
                LEFT JOIN TaiKhoan a ON a.maTaiKhoan=j.maTaiKhoan
                LEFT JOIN NhanSu n ON n.maNhanSu=a.maNhanSu
                LEFT JOIN ThiSinh t ON t.maThiSinh=a.maThiSinh";
        if (!$toanQuyen) {
            $sql .= " WHERE j.maTaiKhoan=$i";
        }
        $re = $con->query($sql . " ORDER BY j.id DESC LIMIT 200");
        $p->dongketnoi($con);
        return $re;
    }
}
