<?php
if (!defined('APP_ENTRY')) exit;
?>
<main class="portal-login">
    <section class="login-cover" aria-labelledby="portal-login-brand">
        <img class="login-cover-image" src="image/campus-tuyen-sinh.webp" alt="" fetchpriority="high">
        <div class="login-cover-content">
            <span class="portal-brand-icon"><img src="image/school.svg" alt=""></span>
            <div>
                <p class="login-location">TP. Hồ Chí Minh</p>
                <h1 id="portal-login-brand">Cổng tuyển sinh<br>lớp 10</h1>
            </div>
        </div>
    </section>
    <section class="login-panel" aria-labelledby="login-title">
        <div class="login-panel-inner">
            <h2 id="login-title">Đăng nhập</h2>
            <p id="login-help">Sử dụng tài khoản do nhà trường hoặc quản trị viên cấp.</p>
            <?php if ($loi !== '') { ?>
                <div class="login-error" role="alert"><?php echo esc($loi); ?></div>
            <?php } ?>
            <form method="post" action="index.php?page=login" aria-describedby="login-help">
                <?php token(); ?>
                <label for="ten-dang-nhap">Tên đăng nhập</label>
                <input id="ten-dang-nhap" name="ten" type="text" maxlength="100" required autocomplete="username" autocapitalize="none" spellcheck="false" value="<?php echo esc(is_string($_POST['ten'] ?? null) ? $_POST['ten'] : ''); ?>">
                <label for="mat-khau">Mật khẩu</label>
                <div class="login-password">
                    <input id="mat-khau" name="pass" type="password" required autocomplete="current-password">
                    <button type="button" class="secondary password-visibility" data-password-toggle
                        aria-label="Hiện mật khẩu" aria-controls="mat-khau" hidden>
                        <svg data-eye-open aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M2 12s3.5-6 10-6 10 6 10 6-3.5 6-10 6S2 12 2 12Z"/>
                            <circle cx="12" cy="12" r="2.5"/>
                        </svg>
                        <svg data-eye-closed aria-hidden="true" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round" hidden>
                            <path d="m3 3 18 18M10.4 6.13A11.5 11.5 0 0 1 12 6c6.5 0 10 6 10 6a15 15 0 0 1-3.3 3.57M6.2 7.9A15 15 0 0 0 2 12s3.5 6 10 6a10 10 0 0 0 4.1-.87"/>
                            <path d="M10.2 10.2a2.5 2.5 0 0 0 3.6 3.6"/>
                        </svg>
                    </button>
                </div>
                <button type="submit" name="login" value="1" class="login-submit">Đăng nhập</button>
            </form>
        </div>
    </section>
</main>
