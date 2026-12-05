<?php
// esc() hiển thị dữ liệu an toàn; ?? lấy giá trị mặc định nếu chưa có.
// Trang xem và sửa hồ sơ, bố cục theo file mẫu.
if (!defined('APP_ENTRY')) {
    exit;
}
$kq = $p->getAllHS($ky, '', '', $id);
$record = $kq->fetch_assoc();
if (!$record) {
    tb('Không tìm thấy hồ sơ.');
    return;
}
$readOnly = $mode !== 'edit' || $record['trangThai'] === 'Đã hủy';
$values = $duLieuSua + $record;
?>
<div class="page-title">
    <h1>
        <?php
        if ($readOnly) {
            echo 'Chi tiết hồ sơ tuyển sinh';
        } else {
            echo 'Cập nhật hồ sơ tuyển sinh';
        }
        ?></h1>
    </div>
    <section class="panel">
        <?php if ($readOnly && $record['trangThai'] != 'Đã hủy') { ?>
            <p>
                <a class="action-btn action-edit" href="<?php echo esc($url . '&id=' . urlencode($id) . '&mode=edit'); ?>">Sửa hồ sơ</a>
                <a class="action-btn action-delete" href="<?php echo esc($url . '&id=' . urlencode($id) . '&mode=delete'); ?>">Xóa hồ sơ</a>
            </p>
        <?php } ?>
        <?php if ($record['trangThai']=='Đã hủy') { ?>
            <div class="alert error">
                <p>
                    <b>Lý do hủy:</b> <?php echo esc($record['lyDoHuy'] ?? ''); ?></p>
                <p>
                    <b>Người hủy:</b> <?php echo esc($record['nguoiHuy'] ?? ''); ?></p>
                <p>
                    <b>Thời gian hủy:</b> <?php echo esc($record['ngayHuy'] ?? ''); ?></p>
            </div>
        <?php } ?>
        <form method="post">
            <?php token(); ?>
            <fieldset class="detail-fieldset" <?php if ($readOnly) echo 'disabled'; ?>>
                <label>Mã hồ sơ
                    <input disabled value="<?php echo esc(maHoSoHienThi($record['soHoSo'])); ?>">
                </label>
                <label>Mã học sinh
                    <input disabled value="<?php echo esc(maThiSinhHienThi($record['soThiSinh'])); ?>">
                </label>
                <label>Họ và tên
                    <input name="hoTen" value="<?php echo esc($values['hoTen']); ?>" maxlength="100" required>
                </label>
                <label>Ngày sinh
                    <input type="date" name="ngaySinh" value="<?php echo esc($values['ngaySinh']); ?>" required>
                </label>
                <label>Giới tính
                    <select name="gioiTinh">
                        <option value="1" <?php if ((string)$values['gioiTinh'] === '1') echo 'selected'; ?>>Nam</option>
                        <option value="0" <?php if ((string)$values['gioiTinh'] === '0') echo 'selected'; ?>>Nữ</option>
                        <option value="2" <?php if ((string)$values['gioiTinh'] === '2') echo 'selected'; ?>>Khác</option>
                    </select>
                </label>
                <!-- CCCD không có name nên không gửi lên server, Model cũng không cập nhật CCCD. -->
                <label>CCCD (chỉ xem)
                    <input disabled value="<?php echo esc($record['CCCD']); ?>">
                </label>
                <label>Trường THCS
                    <?php if ($readOnly) { ?>
                        <input disabled value="<?php echo esc($record['tenTruong']); ?>">
                    <?php } else { ?>
                        <select name="maTruong" required>
                            <option value="">Chọn trường THCS</option>
                            <?php $schools = $p->getTruongTHCS();
                            while ($school = $schools->fetch_assoc()) {
                                if ($school['trangThai'] !== 'Hoạt động' && $school['maTruong'] !== $record['maTruong']) continue;
                                ?>
                                <option value="<?php echo esc($school['maTruong']); ?>" <?php if ($school['maTruong'] === $values['maTruong']) echo 'selected'; ?>><?php echo esc($school['tenTruong']); ?></option>
                            <?php } ?>
                        </select>
                    <?php } ?>
                </label>
                <label>Trạng thái
                    <input disabled value="<?php echo esc($record['trangThai']); ?>">
                </label>
                <label>Số điện thoại
                    <input type="tel" name="soDienThoai" value="<?php echo esc($values['soDienThoai']); ?>" maxlength="10">
                </label>
                <label>Email
                    <input type="email" name="email" value="<?php echo esc($values['email']); ?>" maxlength="254">
                </label>
                <label class="full">Địa chỉ
                    <input name="diaChi" value="<?php echo esc($values['diaChi']); ?>" maxlength="255">
                </label>
                <?php if (!$readOnly) { ?>
                    <div class="full">
                        <button name="save">Lưu thay đổi</button>
                        <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                    </div>
                <?php } ?>
            </fieldset>
        </form>
    </section>
