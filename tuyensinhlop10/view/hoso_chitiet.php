<?php
// UC03: hiển thị chi tiết hoặc biểu mẫu sửa theo chế độ do xemhoso.php truyền vào.
function hienThiChiTietHoSo($hoSo, $urlHoSo, $urlDanhSach, $choPhepSua, $duLieuSua, $danhSachTruong)
{
    if (!$hoSo) {
        tb('Không tìm thấy hồ sơ.');
        return;
    }

    // DEMO UC03 — Một biểu mẫu dùng cho cả Xem và Sửa. $choPhepSua quyết định chế độ.
    $chiXem = !$choPhepSua;
    // Giữ lại dữ liệu đã nhập khi cập nhật thất bại.
    $duLieuHienThi = $hoSo;
    foreach ($duLieuSua as $truong => $giaTri) {
        $duLieuHienThi[$truong] = $giaTri;
    }
?>
    <div class="page-title">
        <h1><?php echo $chiXem ? 'Chi tiết hồ sơ tuyển sinh' : 'Cập nhật hồ sơ tuyển sinh'; ?></h1>
    </div>
    <section class="panel">
        <?php if ($chiXem && $hoSo['trangThai'] !== 'Đã hủy') { ?>
            <p>
                <a class="action-btn action-edit" href="<?php echo esc($urlHoSo . '&mode=edit'); ?>">Sửa hồ sơ</a>
                <a class="action-btn action-delete" href="<?php echo esc($urlHoSo . '&mode=cancel'); ?>">Hủy hồ sơ</a>
            </p>
        <?php } ?>
        <?php if ($hoSo['trangThai'] === 'Đã hủy') { ?>
            <div class="alert error">
                <p>
                    <b>Lý do hủy:</b> <?php echo esc($hoSo['lyDoHuy'] ?? ''); ?>
                </p>
                <p>
                    <b>Người hủy:</b> <?php echo esc($hoSo['nguoiHuy'] ?? ''); ?>
                </p>
                <p>
                    <b>Thời gian hủy:</b> <?php echo esc($hoSo['ngayHuy'] ?? ''); ?>
                </p>
            </div>
        <?php } ?>
        <form method="post">
            <?php token(); ?>
            <fieldset class="detail-fieldset" <?php if ($chiXem) echo 'disabled'; ?>>
                <label>Mã hồ sơ
                    <input disabled value="<?php echo esc(maHoSoHienThi($hoSo['soHoSo'])); ?>">
                </label>
                <label>Mã học sinh
                    <input disabled value="<?php echo esc(maThiSinhHienThi($hoSo['soThiSinh'])); ?>">
                </label>
                <label>Họ và tên
                    <input name="hoTen" value="<?php echo esc($duLieuHienThi['hoTen']); ?>" maxlength="100" required>
                </label>
                <label>Ngày sinh
                    <input type="date" name="ngaySinh" value="<?php echo esc($duLieuHienThi['ngaySinh']); ?>" required>
                </label>
                <label>Giới tính
                    <select name="gioiTinh">
                        <option value="1" <?php if ((string)$duLieuHienThi['gioiTinh'] === '1') echo 'selected'; ?>>Nam</option>
                        <option value="0" <?php if ((string)$duLieuHienThi['gioiTinh'] === '0') echo 'selected'; ?>>Nữ</option>
                        <option value="2" <?php if ((string)$duLieuHienThi['gioiTinh'] === '2') echo 'selected'; ?>>Khác</option>
                    </select>
                </label>
                <label>CCCD
                    <input name="CCCD" inputmode="numeric" pattern="[0-9]{12}" maxlength="12"
                        title="CCCD phải gồm 12 chữ số" value="<?php echo esc($duLieuHienThi['CCCD']); ?>">
                </label>
                <label>Trường THCS
                    <?php if ($chiXem) { ?>
                        <input disabled value="<?php echo esc($hoSo['tenTruong']); ?>">
                    <?php } else { ?>
                        <select name="maTruong" required>
                            <option value="">Chọn trường THCS</option>
                            <?php while ($danhSachTruong && ($truong = $danhSachTruong->fetch_assoc())) {
                                if ($truong['trangThai'] !== 'Hoạt động' && $truong['maTruong'] !== $hoSo['maTruong']) {
                                    continue;
                                }
                            ?>
                                <option value="<?php echo esc($truong['maTruong']); ?>" <?php if ($truong['maTruong'] === $duLieuHienThi['maTruong']) echo 'selected'; ?>><?php echo esc($truong['tenTruong']); ?></option>
                            <?php } ?>
                        </select>
                    <?php } ?>
                </label>
                <label>Trạng thái
                    <input disabled value="<?php echo esc($hoSo['trangThai']); ?>">
                </label>
                <label>Số điện thoại
                    <input type="tel" name="soDienThoai" value="<?php echo esc($duLieuHienThi['soDienThoai']); ?>" maxlength="10">
                </label>
                <label>Email
                    <input type="email" name="email" value="<?php echo esc($duLieuHienThi['email']); ?>" maxlength="254">
                </label>
                <label class="full">Địa chỉ
                    <input name="diaChi" value="<?php echo esc($duLieuHienThi['diaChi']); ?>" maxlength="255">
                </label>
                <?php if (!$chiXem) { ?>
                    <div class="full">
                        <button name="save">Lưu thay đổi</button>
                        <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Hủy</a>
                    </div>
                <?php } ?>
            </fieldset>
        </form>
        <?php if ($chiXem) { ?>
            <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Quay lại danh sách hồ sơ</a>
        <?php } ?>
    </section>
<?php
}
