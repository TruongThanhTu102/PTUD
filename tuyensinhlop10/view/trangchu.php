<?php
// Trang tổng quan chỉ hiển thị sau khi đăng nhập.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
?>
<section class="hero dashboard-hero">
    <h1>Trang quản lý tuyển sinh</h1>
    <p>Xin chào, <?php echo esc($hoTen); ?>. Vui lòng chọn chức năng ở menu bên trái.</p>
</section>
