<?php
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
require_once __DIR__ . '/../controller/cNhapDiem.php';
$p = new clsCNhapDiem();
include __DIR__ . '/chung.php';

$nhanSu = $_SESSION['maNhanSu'] ?? '';
if (!$ds->num_rows) {
    tb('Tài khoản chưa có bài thi đã đánh phách trong phạm vi được giao. Vui lòng liên hệ Sở GD&ĐT để kiểm tra phân công.');
    return;
}
$monThi = $ky === '' ? [] : $p->getMonThi($ky, $nhanSu)->fetch_all(MYSQLI_ASSOC);
$monTheoMa = array_column($monThi, 'tenMonThi', 'maMonThi');
$selectedSubject = $_POST['subject'] ?? $_GET['subject'] ?? '';
$selectedRoom = $_POST['room'] ?? $_GET['room'] ?? '';

// Khi đổi kỳ hoặc môn, chọn lại phòng từ phạm vi tương ứng.
if (isset($_GET['kyHienTai']) && $_GET['kyHienTai'] !== $ky) {
    $selectedSubject = $selectedRoom = '';
} elseif (isset($_GET['monHienTai']) && $_GET['monHienTai'] !== $selectedSubject) {
    $selectedRoom = '';
}
if ($selectedSubject === '') {
    $selectedSubject = $monThi[0]['maMonThi'] ?? '';
}
$monHopLe = is_string($selectedSubject) && isset($monTheoMa[$selectedSubject]);
$phongThi = $monHopLe ? $p->getPhongThi($ky, $nhanSu, $selectedSubject)->fetch_all(MYSQLI_ASSOC) : [];
$phongTheoMa = array_column($phongThi, 'tenPhongThi', 'maPhongThi');
if ($selectedRoom === '') {
    $selectedRoom = $phongThi[0]['maPhongThi'] ?? '';
}
$phongHopLe = is_string($selectedRoom) && isset($phongTheoMa[$selectedRoom]);
$chiXem = (bool)($monThi[0]['chiXem'] ?? false);
?>
<form class="panel nhapdiem-filter" method="get">
    <input type="hidden" name="page" value="nhapdiem">
    <input type="hidden" name="kyHienTai" value="<?php echo esc($ky); ?>">
    <input type="hidden" name="monHienTai" value="<?php echo esc($monHopLe ? $selectedSubject : ''); ?>">
    <label>Kỳ tuyển sinh
        <select name="ky" data-nhapdiem-filter>
            <?php luaChonKy($ds, $ky); ?>
        </select>
    </label>
    <label>Môn thi
        <select name="subject" data-nhapdiem-filter <?php if (!$monThi) echo 'disabled'; ?>>
            <?php if (!$monHopLe) { ?><option value="">Chọn môn thi</option><?php } ?>
            <?php foreach ($monTheoMa as $ma => $ten) { ?>
                <option value="<?php echo esc($ma); ?>" <?php if ($selectedSubject === $ma) echo 'selected'; ?>>
                    <?php echo esc($ten); ?>
                </option>
            <?php } ?>
        </select>
    </label>
    <label>Phòng thi
        <select name="room" data-nhapdiem-filter <?php if (!$phongThi) echo 'disabled'; ?>>
            <?php if (!$phongHopLe) { ?><option value="">Chọn phòng thi</option><?php } ?>
            <?php foreach ($phongTheoMa as $ma => $ten) { ?>
                <option value="<?php echo esc($ma); ?>" <?php if ($selectedRoom === $ma) echo 'selected'; ?>>
                    <?php echo esc($ma . ' · ' . $ten); ?>
                </option>
            <?php } ?>
        </select>
    </label>
    <noscript><button type="submit">Xem bài thi</button></noscript>
</form>

<?php
if ($ky === '') {
    tb('Kỳ đã chọn không có bài thi thuộc phạm vi của bạn. Vui lòng chọn kỳ trong danh sách.');
    return;
}
if (!$monHopLe) {
    tb($monThi ? 'Môn thi không thuộc phạm vi được phân công.' : 'Không có phạm vi chấm thi được phân công.');
    return;
}
if (!$phongHopLe) {
    tb($phongThi ? 'Phòng thi không thuộc phạm vi được phân công.' : 'Không có phòng thi thuộc phạm vi chấm được phân công.');
    return;
}
$rows = $p->getBaiThi($ky, $nhanSu, $selectedSubject, $selectedRoom);
if (!$rows->num_rows) {
    tb('Không có bài thi thuộc phạm vi chấm trong phòng thi này.');
    return;
}
if ($chiXem) {
    tb('Điểm thi của năm học này đã khóa. Bạn có thể xem điểm theo môn và phòng thi.');
}
?>
<section class="panel nhapdiem-bai">
    <div class="nhapdiem-bai-heading">
        <h2><?php echo esc($monTheoMa[$selectedSubject] . ' · ' . $selectedRoom); ?></h2>
        <p><?php echo $rows->num_rows; ?> bài thi</p>
    </div>
    <?php if (!$chiXem) { ?>
        <form method="post" action="<?php echo esc('?' . http_build_query(['page' => 'nhapdiem', 'ky' => $ky])); ?>">
            <?php token(); ?>
            <input type="hidden" name="act" value="save">
            <input type="hidden" name="subject" value="<?php echo esc($selectedSubject); ?>">
            <input type="hidden" name="room" value="<?php echo esc($selectedRoom); ?>">
    <?php } ?>
    <div class="tablewrap">
        <table>
            <thead>
                <tr>
                    <th scope="col">Số phách</th>
                    <th scope="col">Điểm</th>
                    <th scope="col">Trạng thái</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($row = $rows->fetch_assoc()) {
                    $score = $row['diemSo'];
                    if (!$chiXem && is_array($_POST['scores'] ?? null) && array_key_exists($row['maBaiThi'], $_POST['scores'])) {
                        $postedScore = $_POST['scores'][$row['maBaiThi']];
                        $score = is_scalar($postedScore) ? $postedScore : '';
                    }
                ?>
                    <tr>
                        <th scope="row"><?php echo esc($row['maPhach']); ?></th>
                        <td>
                            <?php if ($chiXem) { ?>
                                <?php echo esc($score ?? '—'); ?>
                            <?php } else { ?>
                                <input type="number" min="0" max="10" step="0.01" inputmode="decimal"
                                    aria-label="<?php echo esc('Điểm bài số phách ' . $row['maPhach']); ?>"
                                    name="scores[<?php echo esc($row['maBaiThi']); ?>]" value="<?php echo esc($score); ?>">
                            <?php } ?>
                        </td>
                        <td><?php echo esc($row['trangThai']); ?></td>
                    </tr>
                <?php } ?>
            </tbody>
        </table>
    </div>
    <?php if (!$chiXem) { ?>
            <div class="nhapdiem-actions">
                <button type="submit" name="save" value="1">Lưu điểm</button>
            </div>
        </form>
    <?php } ?>
</section>
<?php if ($ky === 'KYUC18' && $nhanSu === 'NSUC18') { ?>
<form class="test-reset-action" method="post" action="<?php echo esc('?page=nhapdiem&ky=KYUC18'); ?>" onsubmit="return confirm('Xóa điểm test và đặt lại UC18 từ đầu? Thao tác này chỉ ảnh hưởng KYUC18.')">
    <?php token(); ?>
    <input type="hidden" name="act" value="resettest">
    <input type="hidden" name="kyTest" value="KYUC18">
    <button class="secondary test-reset-button" name="save" value="1" title="Xóa điểm đã nhập và đưa các bài KYUC18 về Chưa chấm">Đặt lại test UC18</button>
</form>
<?php } ?>
