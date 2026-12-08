<?php
// UC03: hiển thị hồ sơ và biểu mẫu xác nhận hủy. xemhoso.php xử lý khi gửi biểu mẫu.
function hienThiHuyHoSo($hoSo, $urlDanhSach, $loi, $lyDoChon, $lyDoNhap, $danhSachLyDo)
{
    if (!$hoSo) {
        tb('Hồ sơ không tồn tại.');
        return;
    }
    // Hồ sơ đã hủy hoặc đã có nguyện vọng chỉ hiển thị thông tin, không hiện nút xác nhận hủy.
    $daHuy = $hoSo['trangThai'] === 'Đã hủy';
    // DEMO UC03 — Hồ sơ đã hủy hoặc đã có nguyện vọng thì ẩn nút hủy. Model kiểm tra lại lúc lưu.
    $coTheHuy = !$daHuy && !$hoSo['daCoNguyenVong'];
?>
    <h1>Hủy hồ sơ tuyển sinh</h1>
    <section class="panel">
        <p><b>Mã hồ sơ:</b> <?php echo esc(maHoSoHienThi($hoSo['soHoSo'])); ?></p>
        <p><b>Họ và tên:</b> <?php echo esc($hoSo['hoTen']); ?></p>
        <p><b>Trạng thái:</b> <?php echo esc($hoSo['trangThai']); ?></p>
        <?php if ($daHuy) { ?>
            <p><b>Lý do hủy:</b> <?php echo esc($hoSo['lyDoHuy'] ?? ''); ?></p>
            <p><b>Thời gian hủy:</b> <?php echo esc($hoSo['ngayHuy'] ?? ''); ?></p>
            <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Quay lại danh sách hồ sơ</a>
        <?php } elseif (!$coTheHuy) { ?>
            <?php if ($loi === '') tb('Không thể hủy hồ sơ đã phát sinh nguyện vọng.'); ?>
            <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Quay lại danh sách hồ sơ</a>
        <?php } else { ?>
            <form method="post" class="cancel-form" onsubmit="return confirm('Bạn có chắc muốn hủy hồ sơ này không?');">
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
                    <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Thoát</a>
                </div>
            </form>
        <?php } ?>
    </section>
    <?php if ($coTheHuy) { ?>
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
