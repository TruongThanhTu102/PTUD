<?php
// UC04: Thí sinh chỉ xem hồ sơ của mình và cập nhật thông tin liên hệ.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once('controller/cHoSoThiSinh.php');
$p = new clsCHoSoThiSinh();
$maTS = ($_SESSION['maThiSinh'] ?? '');
$url = '?page=hoso_ts';
$edit = ($_GET['mode'] ?? '') === 'edit';
$thongBao = '';
$loi = '';

// Không lấy mã thí sinh từ URL hoặc biểu mẫu.
$r = $maTS ? $p->getThiSinh($maTS)->fetch_assoc() : null;
if (!$r) {
    echo '<h1>Xem hồ sơ thí sinh</h1>';
    tb('Không tìm thấy hồ sơ thí sinh.');
    return;
}
$kq = $p->getHoSo($maTS);
$dsHoSo = array();
while ($dong = mysqli_fetch_assoc($kq)) {
    $dsHoSo[] = $dong;
}
$phone = $r['soDienThoai'] ?? '';
$email = $r['email'] ?? '';
$address = $r['diaChi'] ?? '';

// Chỉ gửi ba trường được phép sửa; CCCD và dữ liệu tuyển sinh không được cập nhật.
if (isset($_POST['save'])) {
    $edit = true;
    try {
        kiemTraPost();
        if (!$dsHoSo) {
            throw new Exception('Chưa có hồ sơ tuyển sinh để cập nhật.');
        }
        foreach (array('phone', 'email', 'address') as $ten) {
            if (!isset($_POST[$ten]) || !is_string($_POST[$ten])) {
                throw new Exception('Thông tin liên hệ không hợp lệ.');
            }
        }
        $phone = trim($_POST['phone']);
        $email = trim($_POST['email']);
        $address = trim($_POST['address']);
        if (!preg_match('/^\d{9,15}$/', $phone)) {
            throw new Exception('Số điện thoại phải gồm 9 đến 15 chữ số.');
        }
        if (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 254) {
            throw new Exception('Email không hợp lệ.');
        }
        if ($address === '' || doDai($address) > 255) {
            throw new Exception('Địa chỉ không được bỏ trống và tối đa 255 ký tự.');
        }
        // Model lưu thông tin liên hệ và nhật ký trong cùng giao dịch.
        $p->save('hoso_ts', array(
            'act' => 'save',
            'id' => $maTS,
            'phone' => $phone,
            'email' => $email,
            'address' => $address
        ), '');
        $thongBao = 'Cập nhật thông tin liên hệ thành công.';
        $edit = false;
    } catch (Throwable $e) {
        $loi = $e instanceof mysqli_sql_exception
            ? 'Không thể lưu thông tin. Vui lòng thử lại.' : $e->getMessage();
    }
}
// Model ưu tiên hồ sơ hợp lệ trong kỳ đang diễn ra; nếu không có, lấy kỳ gần nhất.
$hoSo = $dsHoSo[0] ?? null;
$gioiTinh = array(0 => 'Nữ', 1 => 'Nam', 2 => 'Khác');
// Thông tin trống không đồng nghĩa với không thuộc diện ưu tiên.
$thongTin = array(
    'Họ và tên' => $r['hoTen'],
    'Ngày sinh' => $r['ngaySinh'] ? date('d/m/Y', strtotime($r['ngaySinh'])) : '',
    'Giới tính' => $gioiTinh[$r['gioiTinh']] ?? '',
    'Số CCCD' => $r['CCCD'] ?? '',
    'Số điện thoại' => $phone,
    'Email' => $email,
    'Địa chỉ' => $address
);
?>
<style>
    /* Chỉ giữ CSS đặc thù của hồ sơ cá nhân thí sinh. */
    .ts-profile .profile-info p {
        margin: 0;
        overflow-wrap: anywhere;
    }

    .ts-profile .profile-info span {
        display: block;
        color: #526477;
        margin-bottom: 5px;
        font-size: 14px;
    }

    .ts-profile .profile-info {
        gap: 20px 28px;
    }

    .ts-profile .profile-info .full {
        grid-column: 1 / -1;
    }

    .ts-profile .profile-heading {
        border-bottom: 1px solid #dfe6ef;
        padding-bottom: 16px;
        margin-bottom: 20px;
    }

    .ts-profile .profile-heading h2 {
        margin: 0 0 5px;
    }

    .ts-profile .profile-heading p {
        margin: 0;
    }
</style>
<div class="ts-profile">
    <div class="page-title">
        <h1><?php echo $edit ? 'Cập nhật thông tin liên hệ' : 'Hồ sơ của tôi'; ?></h1>
    </div>
    <?php if ($thongBao !== '') tb($thongBao); ?>
    <?php if ($loi !== '') tb($loi); ?>
    <section class="panel">
        <div class="list-head profile-heading">
            <div>
                <h2><?php echo esc($r['hoTen']); ?></h2>
                <p class="muted">Mã thí sinh: <?php echo esc(maThiSinhHienThi($r['soThiSinh'])); ?></p>
            </div>
            <?php if (!$edit && $dsHoSo) { ?>
                <a class="btn" href="<?php echo esc($url . '&mode=edit'); ?>">Chỉnh sửa</a>
            <?php } ?>
        </div>
        <h3>Thông tin cá nhân</h3>
        <?php if (!$edit) { ?>
            <div class="fields profile-info">
                <?php foreach ($thongTin as $nhan => $giaTri) { ?>
                    <p <?php if ($nhan === 'Địa chỉ') echo 'class="full"'; ?>>
                        <span><?php echo esc($nhan); ?></span>
                        <b><?php echo esc(trim((string)$giaTri) !== '' ? $giaTri : 'Chưa cập nhật'); ?></b>
                    </p>
                <?php } ?>
            </div>
        <?php } else { ?>
            <form method="post" action="<?php echo esc($url . '&mode=edit'); ?>">
                <?php token(); ?>
                <fieldset class="detail-fieldset">
                    <?php foreach (array_slice($thongTin, 0, 4, true) as $nhan => $giaTri) { ?>
                        <label><?php echo esc($nhan); ?>
                            <input readonly value="<?php echo esc($giaTri); ?>">
                        </label>
                    <?php } ?>
                    <label>Số điện thoại
                        <input type="tel" name="phone" maxlength="15" pattern="[0-9]{9,15}" required value="<?php echo esc($phone); ?>">
                    </label>
                    <label>Email
                        <input type="email" name="email" maxlength="254" required value="<?php echo esc($email); ?>">
                    </label>
                    <label class="full">Địa chỉ
                        <input name="address" maxlength="255" required value="<?php echo esc($address); ?>">
                    </label>
                    <div class="full">
                        <p class="muted">Chỉ được chỉnh sửa thông tin liên hệ.</p>
                        <button type="submit" name="save" value="1">Lưu thay đổi</button>
                        <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                    </div>
                </fieldset>
            </form>
        <?php } ?>
    </section>
    <?php if (!$edit) { ?>
        <section class="panel">
            <h2>Thông tin tuyển sinh</h2>
            <?php if (!$hoSo) { ?>
                <p>Chưa có hồ sơ tuyển sinh.</p>
            <?php } else { ?>
                <div class="fields profile-info">
                    <?php
                    $hoSo['maHienThi'] = maHoSoHienThi($hoSo['soHoSo']);
                    $thongTinHoSo = array('Kỳ tuyển sinh' => 'tenKyTuyenSinh', 'Mã hồ sơ' => 'maHienThi', 'Trường THCS' => 'tenTruong', 'Trạng thái hồ sơ' => 'trangThai', 'Thông tin học tập' => 'thongTinHocTap', 'Đối tượng ưu tiên' => 'doiTuongUuTien', 'Khu vực tuyển sinh' => 'khuVucTuyenSinh', 'Trạng thái ưu tiên' => 'trangThaiUuTien');
                    foreach ($thongTinHoSo as $nhan => $cot) { ?>
                        <p><span><?php echo esc($nhan); ?></span><b><?php echo esc(trim((string)($hoSo[$cot] ?? '')) !== '' ? $hoSo[$cot] : 'Chưa cập nhật'); ?></b></p>
                    <?php } ?>
                </div>
            <?php } ?>
        </section>
    <?php } ?>
</div>
