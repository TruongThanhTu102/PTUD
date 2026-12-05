<?php
if (!defined('APP_ENTRY') || !$role) {
    http_response_code(403);
    exit;
}
if ($page == 'doimatkhau' && isset($_POST['doiMatKhau'])) {
    try {
        kiemTraPost();
        $pTK->doiMatKhau($_SESSION['maTaiKhoan'], $_POST['cu'], $_POST['moi'], $_POST['xacNhan']);
        tb('Đổi mật khẩu thành công.');
    } catch (Throwable $e) {
        tb($e instanceof mysqli_sql_exception ? 'Không thể đổi mật khẩu.' : $e->getMessage());
    }
}
?>
<?php if ($page == 'thongtincanhan') { ?>
    <h1>Thông tin cá nhân</h1>
    <section class="panel">
        <p>Họ tên: <?php echo esc($hoTen); ?></p>
        <p>Tên đăng nhập: <?php echo esc($tk['tenDangNhap']); ?></p>
        <p>Vai trò: <?php echo esc($tenVaiTro); ?></p>
        <p>Mã tài khoản: <?php echo esc(maTaiKhoanHienThi($tk['soTaiKhoan'])); ?></p>
    </section>
<?php } else { ?>
    <h1>Đổi mật khẩu</h1>
    <form method="POST" class="panel" style="max-width: 520px;">
        <?php token(); ?>
        <label>Mật khẩu hiện tại<input type="password" name="cu" required autocomplete="current-password"></label>
        <label>Mật khẩu mới<input type="password" name="moi" required minlength="8" autocomplete="new-password"></label>
        <label>Nhập lại mật khẩu mới<input type="password" name="xacNhan" required autocomplete="new-password"></label>
        <button name="doiMatKhau">Lưu mật khẩu</button>
    </form>
<?php } ?>
