<?php
// Trang xác nhận hủy hồ sơ.
if (!defined('APP_ENTRY')) {
    exit;
}

// Nhận hồ sơ và nội dung biểu mẫu từ trang quản lý hồ sơ.
function hienThiHuyHoSo($hoSo, $urlHoSo, $loi, $lyDoChon, $lyDoNhap, $danhSachLyDo)
{
    if (!$hoSo || $hoSo['trangThai'] == 'Đã hủy') {
        tb('Hồ sơ không tồn tại hoặc đã hủy.');
        return;
    }
    ?>
    <h1>Hủy hồ sơ tuyển sinh</h1>
    <section class="panel">
        <p><b>Mã hồ sơ:</b> <?php echo esc(maHoSoHienThi($hoSo['soHoSo'])); ?></p>
        <p><b>Họ và tên:</b> <?php echo esc($hoSo['hoTen']); ?></p>
        <p><b>Trạng thái:</b> <?php echo esc($hoSo['trangThai']); ?></p>
        <?php if ($hoSo['daCoNguyenVong']) { ?>
            <?php if ($loi === '') tb('Không thể hủy hồ sơ đã phát sinh nguyện vọng.'); ?>
            <a class="btn secondary" href="<?php echo esc($urlHoSo); ?>">Quay lại hồ sơ</a>
        <?php } else { ?>
            <form method="post" class="cancel-form">
                <?php token(); ?>
                <label>Lý do hủy hồ sơ
                    <select name="lyDoHuy" id="lyDoHuy" required>
                        <option value="">-- Chọn lý do --</option>
                        <?php foreach ($danhSachLyDo as $lyDo) { ?>
                            <option value="<?php echo esc($lyDo); ?>" <?php if ($lyDoChon == $lyDo) echo 'selected'; ?>>
                                <?php if ($lyDo == 'Khác') {
                                    echo 'Lý do khác';
                                } else {
                                    echo esc($lyDo);
                                } ?>
                            </option>
                        <?php } ?>
                    </select>
                </label>
                <!-- Nếu JavaScript không chạy, ô này vẫn nhập được. PHP kiểm tra khi lưu. -->
                <label id="khungLyDo">Nhập lý do cụ thể (nếu chọn Lý do khác)
                    <textarea name="lyDoKhac" id="lyDoKhac" rows="3" maxlength="255"><?php echo esc($lyDoNhap); ?></textarea>
                </label>
                <div class="cancel-buttons">
                    <button type="submit" name="huy">Xác nhận hủy</button>
                    <a class="btn secondary" href="<?php echo esc($urlHoSo); ?>">Quay lại hồ sơ</a>
                </div>
            </form>
        <?php } ?>
    </section>
    <?php if (!$hoSo['daCoNguyenVong']) { ?>
        <script>
            // Chọn Lý do khác thì hiện ô nhập và yêu cầu nhập nội dung.
            const danhSachLyDo = document.getElementById('lyDoHuy');
            function hienLyDoKhac() {
                var lyDo = danhSachLyDo.value;
                var khung = document.getElementById('khungLyDo');
                var oNhap = document.getElementById('lyDoKhac');
                if (lyDo == 'Khác') {
                    khung.style.display = 'block';
                    oNhap.required = true;
                } else {
                    khung.style.display = 'none';
                    oNhap.required = false;
                }
            }
            danhSachLyDo.addEventListener('change', hienLyDoKhac);
            hienLyDoKhac();
        </script>
    <?php } ?>
<?php
}
