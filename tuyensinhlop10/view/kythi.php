<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cKyTuyenSinh.php");
$p = new clsCKyTuyenSinh();
include("view/so_chung.php");
$themKy = !$soSaveSucceeded && ($_GET['mode'] ?? '') === 'add';
$urlKyDanhSach = '?page=kythi' . ($ky === '' ? '' : '&ky=' . urlencode($ky));
$xemKy = $ky !== '' && ($_GET['ky'] ?? '') === $ky;
$r = !$themKy && $xemKy ? ($p->getID($ky)->fetch_assoc() ?: []) : [];
$cacKy = $p->getAllKy()->fetch_all(MYSQLI_ASSOC);
$namDeXuat = $cacKy ? (int)$cacKy[0]['namTuyenSinh'] + 1 : (int)DongHoHeThong::hienTai()->format('Y');
$duLieuNhap = $soSaveError !== '' && ($_POST['act'] ?? '') === 'save' ? array_filter($_POST, 'is_string') : [];
?>
<div class="panel tablewrap">
    <div class="list-head">
        <h2>Danh sách kỳ tuyển sinh</h2>
        <a class="btn" href="<?php echo esc($urlKyDanhSach . '&mode=add'); ?>" aria-haspopup="dialog">Thêm kỳ tuyển sinh</a>
    </div>
    <table>
        <thead><tr><th>Mã kỳ</th><th>Năm học</th><th>Trạng thái</th></tr></thead>
        <tbody>
            <?php if (!$cacKy) { ?><tr><td colspan="3" class="muted">Chưa có dữ liệu.</td></tr><?php } ?>
            <?php foreach ($cacKy as $dong) { ?>
                <tr>
                    <td><?php echo esc($dong['maKyTuyenSinh']); ?></td>
                    <td><?php echo esc(nhanNamHoc($dong)); ?></td>
                    <td><?php echo esc($dong['trangThai']); ?></td>
                </tr>
            <?php } ?>
        </tbody>
    </table>
</div>

<?php if ($themKy || $r) { ?>
<?php if ($themKy) { moHopThoai('thiet-lap-ky', 'Thêm kỳ tuyển sinh', $urlKyDanhSach); ?>
    <?php if ($soSaveError !== '') tb($soSaveError); ?>
<?php } ?>
<form class="so-form<?php if (!$themKy) echo ' panel'; ?>" method="POST">
    <?php token(); ?>
    <input type="hidden" name="act" value="save">
    <?php if (!$themKy) { ?><h3>Cập nhật kỳ tuyển sinh</h3><?php } ?>
    <?php if ($themKy) { ?>
        <label>Năm tuyển sinh
            <input type="number" name="year" value="<?php echo esc($duLieuNhap['year'] ?? ($namDeXuat <= 2100 ? $namDeXuat : '')); ?>" min="2000" max="2100" step="1" required>
        </label>
    <?php } else { ?>
        <input type="hidden" name="id" value="<?php echo esc($r['maKyTuyenSinh']); ?>">
        <input type="hidden" name="year" value="<?php echo esc($r['namTuyenSinh']); ?>">
        <p><strong><?php echo esc(nhanNamHoc($r)); ?></strong></p>
    <?php } ?>
<?php echo '<div class="fields">';
        foreach (['ngayBatDau' => 'Bắt đầu kỳ', 'ngayKetThuc' => 'Kết thúc kỳ', 'ngayBatDauDangKy' => 'Bắt đầu đăng ký', 'ngayKetThucDangKy' => 'Kết thúc đăng ký', 'ngayBatDauDieuChinh' => 'Bắt đầu điều chỉnh', 'ngayKetThucDieuChinh' => 'Kết thúc điều chỉnh', 'ngayBatDauThi' => 'Bắt đầu thi', 'ngayKetThucThi' => 'Kết thúc thi', 'ngayBatDauPhucKhao' => 'Bắt đầu phúc khảo', 'ngayKetThucPhucKhao' => 'Kết thúc phúc khảo', 'ngayBatDauXetTuyen' => 'Bắt đầu xét tuyển', 'ngayKetThucXetTuyen' => 'Kết thúc xét tuyển'] as $f => $label) {
            $type = in_array($f, ['ngayBatDau', 'ngayKetThuc', 'ngayBatDauThi', 'ngayKetThucThi']) ? 'date' : 'datetime-local';
?>
    <label><?php echo esc($label); ?>
        <input type="<?php echo esc($type); ?>" name="<?php echo esc($f); ?>" value="<?php echo esc(str_replace(' ', 'T', $duLieuNhap[$f] ?? $r[$f] ?? '')); ?>" required>
    </label>
<?php
        }
        foreach (['duKienCongBoDiem' => 'Dự kiến công bố điểm thi', 'duKienCongBoKetQua' => 'Dự kiến công bố kết quả xét tuyển'] as $f => $label) {
            $daCongBo = $f === 'duKienCongBoDiem' ? !empty($r['trangThaiCongBoDiem']) : !empty($r['trangThaiCongBoKetQua']);
?>
    <label><?php echo esc($label); ?>
        <input type="datetime-local" name="<?php echo esc($f); ?>"
            value="<?php echo esc(str_replace(' ', 'T', $duLieuNhap[$f] ?? $r[$f] ?? '')); ?>" <?php if ($daCongBo) echo 'disabled'; ?>>
    </label>
<?php
        }
        echo '</div>';
?>
    <button type="submit" name="save" value="1">Lưu</button>
</form>
<?php if ($themKy) { ?></dialog><?php } ?>
<?php } ?>

<div class="panel tablewrap">
    <h2>Lịch thi</h2>
    <?php $kqBang = $p->getLichThi($ky); ?>
    <table>
        <tr>
            <th>Môn</th>
            <th>Ngày</th>
            <th>Giờ</th>
            <th>Buổi</th>
            <th>Phút</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="5" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['tenMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['ngayThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['gioBatDau'] ?? "—"); ?></td>
                <td><?php echo esc($dong['buoiThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['thoiGianLamBai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST">
    <h2>Thiết lập lịch thi</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="lich">

    <label>Môn thi
        <select name="subject">
            <?php
        $dsChon = $p->getMonThi();
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maMonThi']); ?>"
                    <?php if ($chon['maMonThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenMonThi']); ?> (<?php echo esc($chon['maMonThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Ngày thi
        <input type="date" name="date" value="" required>
    </label>

    <label>Giờ bắt đầu
        <input type="time" name="time" value="" required>
    </label>

    <label>Buổi thi
        <select name="session">
            <?php foreach (['Sáng', 'Chiều'] as $chon) { ?>
                <option value="<?php echo esc($chon); ?>" <?php if ($chon == ('')) echo "selected"; ?>>
                    <?php echo esc($chon); ?>
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Số phút
        <input type="number" name="minutes" value="<?php echo esc(120); ?>" step="any" required>
    </label>

    <button type="submit" name="save" value="1">Lưu lịch thi</button>
</form>

<?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
