<?php
// UC01: Chỉ hiển thị trang đăng nhập khi chưa có phiên hợp lệ.
if (!defined('APP_ENTRY')) { exit; }
?>
<div class="ts-login">
    <section class="ts-intro">
        <div class="ts-mark">TS<span>10</span></div>
        <div class="ts-kicker">HỆ THỐNG QUẢN LÝ TUYỂN SINH</div>
        <h1>Mở cánh cửa<br>đến tương lai.</h1>
        <p>Cổng nghiệp vụ tuyển sinh lớp 10 · Dream Team</p>
    </section>
    <section class="ts-form">
        <div class="ts-form-inner">
            <h1>Đăng nhập</h1>
            <p>Vui lòng sử dụng tài khoản được cấp.</p>
            <?php if ($loi != '') { ?>
                <div class="ts-error"><?php echo esc($loi); ?></div>
            <?php } ?>
            <!-- POST gửi thông tin đăng nhập tới index.php. -->
            <form method="post" action="index.php?page=login">
                <?php token(); ?>
                <label>Tên đăng nhập
                    <input type="text" name="ten" required autocomplete="username">
                </label>
                <label>Mật khẩu
                    <input type="password" name="pass" required autocomplete="current-password">
                </label>
                <button type="submit" name="login">Đăng nhập →</button>
            </form>
            
        </div>
    </section>
</div>
