<?php
// UC09: xem kết quả đã công bố của hồ sơ gắn với tài khoản đăng nhập.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
?>
<?php
include_once 'controller/cKetQuaXetTuyen.php';
$p = new clsCKQXT();
$ts = $_SESSION['maThiSinh'] ?? '';
?>
<h1>Kết quả xét tuyển</h1>
<?php
try {
    $ds = dsKy($ts);
    $ky = chonKy($ds, !isset($_GET['ky']));
} catch (Exception $e) {
    tb('Không thể tải kết quả. Vui lòng thử lại.');
    return;
}
kyChon('ketqua', $ky, $ds);
if (!$ky) {
    tb('Không tìm thấy hồ sơ thí sinh trong kỳ tuyển sinh này.');
    return;
}
try {
    $kq = $p->getKetQua($ts, $ky);
} catch (Exception $e) {
    tb('Không thể tải kết quả. Vui lòng thử lại.');
    return;
}
$r = $kq->fetch_assoc();
if (!$r) {
    tb('Không tìm thấy hồ sơ thí sinh trong kỳ tuyển sinh này.');
    return;
}
if (!$r['trangThaiCongBoKetQua']) {
    tb('Kết quả xét tuyển chưa được công bố.');
    return;
}
if (!$r['maNguyenVong']) {
    tb('Không có nguyện vọng để xét tuyển.');
    return;
}
if ($r['trangThaiDuThi'] === 'Không dự thi') {
    tb('Thí sinh không dự thi trong kỳ tuyển sinh này.');
    return;
}
$rows = [];
$dau = null;
$missing = false;
$kq->data_seek(0);
while ($m = $kq->fetch_assoc()) {
    $rows[] = $m;
    if ($dau === null && $m['ketQua'] === 'Đậu') {
        $dau = $m;
    }
    if ($m['ketQua'] === null) {
        $missing = true;
    }
}
// Thiếu kết quả nguyện vọng thì báo thiếu dữ liệu trước khi hiển thị đậu hoặc rớt.
if ($missing) {
    tb('Chưa có dữ liệu kết quả xét tuyển.');
    return;
}
if (!isset($_GET['detail'])) {
?>
<section class="hero"><strong>
<?php echo esc($r['hoTen']); ?>
</strong>
<p>Kỳ tuyển sinh: <?php echo esc($r['tenKyTuyenSinh']); ?>
</p>
<p>Mã hồ sơ: <?php echo esc(maHoSoHienThi($r['soHoSo'])); ?> · Số báo danh: <?php echo esc($r['soBaoDanh']); ?>
</p>
<?php if ($dau) { ?>
<h2 class="green">TRÚNG TUYỂN</h2>
<p>
<?php echo esc($dau['tenTruong']); ?> · Nguyện vọng <?php echo esc($dau['thuTuNguyenVong']); ?>
</p>
<p>Điểm xét tuyển: <?php echo esc($dau['tongDiem']); ?> · Điểm chuẩn: <?php echo esc($dau['diemChuan'] ?? '—'); ?>
</p>
<?php
} else {
?>
<h2>KHÔNG TRÚNG TUYỂN</h2>
<?php } ?>

<a class="btn" href="?page=ketqua&ky=<?php echo urlencode($ky); ?>&detail=1">Xem chi tiết kết quả</a>
</section>
<?php } else { ?>
<section class="panel tablewrap">
<table>
<tr>
<th>Nguyện vọng</th>
<th>Trường</th>
<th>Điểm xét tuyển</th>
<th>Điểm chuẩn</th>
<th>Kết quả</th>
</tr>
<?php foreach ($rows as $m) { ?>
<tr>
<td>
<?php echo esc($m['thuTuNguyenVong']); ?>
</td>
<td>
<?php echo esc($m['tenTruong']); ?>
</td>
<td>
<?php echo esc($m['tongDiem']); ?>
</td>
<td>
<?php echo esc($m['diemChuan']); ?>
</td>
<td>
<?php echo esc($m['ketQua']); ?>
</td></tr>
<?php } ?>

</table>
<a class="btn secondary" href="<?php echo esc('?page=ketqua&ky=' . urlencode($ky)); ?>">Quay lại</a>
</section>
<?php } ?>

