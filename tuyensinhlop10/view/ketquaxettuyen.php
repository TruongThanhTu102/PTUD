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
// DEMO UC09 — Kiểm tra kỳ đã công bố kết quả trước khi hiển thị.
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
// Xử lý lại dòng vừa đọc. Model đã sắp thứ tự nguyện vọng nên lấy nguyện vọng đậu đầu tiên.
$m = $r;
do {
    // Thiếu kết quả nguyện vọng thì chưa thể kết luận đậu hay rớt.
    if ($m['ketQua'] === null) {
        tb('Chưa có dữ liệu kết quả xét tuyển.');
        return;
    }
    $rows[] = $m;
    if ($dau === null && $m['ketQua'] === 'Đậu') {
        $dau = $m;
    }
} while ($m = $kq->fetch_assoc());
// DEMO UC09 — Mặc định xem tổng quát; detail=1 mở bảng từng nguyện vọng.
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

