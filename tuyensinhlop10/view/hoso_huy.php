<?php
// Trang xác nhận xóa riêng, không phụ thuộc hộp thoại JavaScript.
if (!defined('APP_ENTRY')) {
    exit;
}
$ketQua = $p->getAllHS($ky, '', '', $id);
$hoso = $ketQua->fetch_assoc();
if (!$hoso || $hoso['trangThai'] == 'Đã hủy') {
    tb('Hồ sơ không tồn tại hoặc đã hủy.');
    return;
}
$dsLyDo = array('Chuyển địa phương', 'Không còn nhu cầu dự tuyển',
    'Không đủ điều kiện dự tuyển', 'Lập hồ sơ nhầm', 'Khác');
?>
<h1>Xác nhận xóa hồ sơ</h1>
<section class="panel">
    <p><b>Mã hồ sơ:</b> <?php echo esc(maHoSoHienThi($hoso['soHoSo'])); ?></p>
    <p><b>Họ và tên:</b> <?php echo esc($hoso['hoTen']); ?></p>
    <p><b>Trạng thái:</b> <?php echo esc($hoso['trangThai']); ?></p>
    <form method="post" class="cancel-form">
        <?php token(); ?>
        <label>Lý do xóa hồ sơ
            <select name="lyDoHuy" id="lyDoHuy" required onchange="hienLyDoKhac()">
                <option value="">-- Chọn lý do --</option>
                <?php foreach ($dsLyDo as $lyDo) { ?>
                    <option value="<?php echo esc($lyDo); ?>" <?php if ($lyDoChon == $lyDo) echo 'selected'; ?>>
                        <?php if ($lyDo == 'Khác') { echo 'Lý do khác'; } else { echo esc($lyDo); } ?>
                    </option>
                <?php } ?>
            </select>
        </label>
        <!-- Nếu JavaScript không chạy, ô này vẫn nhập được. PHP kiểm tra khi lưu. -->
        <label id="khungLyDo">Nhập lý do cụ thể (nếu chọn Lý do khác)
            <textarea name="lyDoKhac" id="lyDoKhac" rows="3" maxlength="255"><?php echo esc($lyDoNhap); ?></textarea>
        </label>
        <p class="muted">Hồ sơ sẽ bị xóa khỏi kỳ tuyển sinh. Hệ thống lưu lý do xóa trong nhật ký.</p>
        <div class="cancel-buttons">
            <button type="submit" name="huy">Xác nhận xóa</button>
            <a class="btn secondary" href="<?php echo esc($url); ?>">Quay lại</a>
        </div>
    </form>
</section>
<script>
    // Chọn Lý do khác thì hiện ô nhập và yêu cầu nhập nội dung.
    function hienLyDoKhac() {
        var lyDo = document.getElementById('lyDoHuy').value;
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
    hienLyDoKhac();
</script>
