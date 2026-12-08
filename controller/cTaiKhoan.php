<?php
include_once("model/mTaiKhoan.php");
class clsCTK
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function login($ten, $pass)
    {
        $p = new clsMTK();
        $r = $p->selectTK($ten);
        if (!$r || !password_verify($pass, $r['matKhau'])) {
            return false;
        }
        // Kiểm tra quyền đăng nhập trước khi tạo phiên.
        $ds = $p->selectQuyen($r['maTaiKhoan']);
        while ($q = mysqli_fetch_assoc($ds)) {
            if ($q['maQuyen'] == 'UC01') {
                session_regenerate_id(true);
                $_SESSION = array();
                $_SESSION['maTaiKhoan'] = $r['maTaiKhoan'];
                $_SESSION['csrf'] = bin2hex(random_bytes(16));
                // Ghi nhận đăng nhập bằng mã tài khoản vừa xác thực.
                $con = (new clsKetNoi())->moketnoi();
                try {
                    nhatKy($con, 'Đăng nhập', 'TaiKhoan', $r['maTaiKhoan']);
                } finally {
                    $con->close();
                }
                return true;
            }
        }
        return false;
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getID($id)
    {
        $p = new clsMTK();
        return $p->selectID($id);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getQuyen($id)
    {
        $p = new clsMTK();
        return $p->selectQuyen($id);
    }
    // Chuyển yêu cầu đổi mật khẩu đến Model.
    public function doiMatKhau($id, $cu, $moi, $xacNhan)
    {
        $p = new clsMTK();
        return $p->doiMatKhau($id, $cu, $moi, $xacNhan);
    }
    public function getNhatKy($id, $toanQuyen)
    {
        $p = new clsMTK();
        return $p->selectNhatKy($id, $toanQuyen);
    }
}
