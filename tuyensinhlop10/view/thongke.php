<?php
if (!defined('APP_ENTRY')) exit;
include_once 'controller/cThongKe.php';
$p = new clsCThongKe();
include 'view/so_chung.php';

$toanKy = $role === 'SO';
$tong = $toanKy ? $p->getTongHop($ky)->fetch_assoc() : null;
$cacTruong = array_column($p->getTheoTruong($ky)->fetch_all(MYSQLI_ASSOC), null, 'maTruong');
$maTruong = $role === 'THPT' ? ($_SESSION['maTruong'] ?? '') : ($_GET['truong'] ?? '');
if (!is_string($maTruong) || !isset($cacTruong[$maTruong])) $maTruong = '';
$bangTruong = $maTruong === '' ? $cacTruong : [$maTruong => $cacTruong[$maTruong]];
$phoDiem = $p->getPhoDiem($ky, $maTruong);
$school = $maTruong !== '' ? $cacTruong[$maTruong] : null;
$chiso = $school ? ['Đăng ký dự thi' => $school['soDangKy'], 'Dự thi thực tế' => $school['soDuThi'],
    'Trúng tuyển' => $school['soDaTuyen'], 'Chỉ tiêu' => $school['soLuongChiTieu']] :
    ($tong ? ['Đăng ký dự thi' => $tong['tongSoDangKy'], 'Dự thi thực tế' => $tong['tongSoDuThi'],
        'Trúng tuyển' => $tong['tongSoTrungTuyen'], 'Chỉ tiêu' => $tong['tongChiTieu']] : []);
$tyLe = static fn($daTuyen, $duThi) => $duThi > 0 ? number_format(100 * $daTuyen / $duThi, 1, ',', '.') . '%' : '—';
$dinhDangSo = static fn($n) => number_format((int)$n, 0, ',', '.');
$cacCotDuThi = array_diff_key($chiso, ['Chỉ tiêu' => true]);
$mocDuThi = max([1, ...array_values($cacCotDuThi)]);
$mocChiTieu = max([1, ...array_column($bangTruong, 'soLuongChiTieu'), ...array_column($bangTruong, 'soDaTuyen')]);
$cacMucDiem = ['duoi5' => 'Dưới 5', 'tu5' => '5 đến dưới 7', 'tu7' => '7 đến dưới 9', 'tu9' => '9 đến 10'];
?>
<?php if ($toanKy && $cacTruong) { ?>
    <form method="get" class="panel tools">
        <input type="hidden" name="page" value="thongke"><input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
        <label>Phạm vi thống kê
            <select name="truong">
                <option value="">Toàn kỳ tuyển sinh</option>
                <?php foreach ($cacTruong as $ma => $d) { ?><option value="<?php echo esc($ma); ?>"<?php if ($maTruong === $ma) echo ' selected'; ?>><?php echo esc($d['tenTruong']); ?></option><?php } ?>
            </select>
        </label>
        <button>Xem thống kê</button>
    </form>
<?php } ?>
<?php if (!$bangTruong && (!$chiso || !array_sum($chiso)) && !$phoDiem) {
    tb($toanKy ? 'Chưa có dữ liệu thống kê cho kỳ tuyển sinh này.' : 'Chưa có dữ liệu thống kê của trường bạn phụ trách trong năm học đã chọn.');
} else { ?>
    <?php if ($chiso) { ?>
        <section class="panel">
            <h2><?php echo esc($school['tenTruong'] ?? 'Tổng hợp kỳ tuyển sinh'); ?></h2>
            <dl class="portal-metrics">
                <?php foreach ($chiso as $ten => $value) { ?>
                    <div><dt><?php echo esc($ten); ?></dt><dd><?php echo number_format((int)$value, 0, ',', '.'); ?></dd></div>
                <?php } ?>
                <div><dt>Tỷ lệ trúng tuyển</dt><dd><?php echo esc($tyLe($chiso['Trúng tuyển'], $chiso['Dự thi thực tế'])); ?></dd></div>
            </dl>
        </section>
    <?php } ?>
    <?php if ($cacCotDuThi || $bangTruong) { ?>
        <div class="report-charts">
            <?php if ($cacCotDuThi) { ?>
                <section class="panel report-chart" aria-labelledby="bao-cao-du-thi">
                    <h2 id="bao-cao-du-thi">Dự thi và trúng tuyển</h2>
                    <ul class="report-bars" role="list">
                        <?php foreach ($cacCotDuThi as $ten => $so) { ?>
                            <li>
                                <div class="report-bar-label"><span><?php echo esc($ten); ?></span><strong><?php echo $dinhDangSo($so); ?></strong></div>
                                <div class="report-track" aria-hidden="true"><span style="--width: <?php echo 100 * $so / $mocDuThi; ?>%"></span></div>
                            </li>
                        <?php } ?>
                    </ul>
                </section>
            <?php } ?>
            <?php if ($bangTruong) { ?>
                <section class="panel report-chart" aria-labelledby="bao-cao-chi-tieu">
                    <h2 id="bao-cao-chi-tieu">Chỉ tiêu và số đã tuyển</h2>
                    <ul class="report-legend" role="list" aria-hidden="true"><li class="quota">Chỉ tiêu</li><li class="enrolled">Đã tuyển</li></ul>
                    <ul class="report-bars report-schools" role="list">
                        <?php foreach ($bangTruong as $t) { ?>
                            <li>
                                <div class="report-bar-label"><span><?php echo esc($t['tenTruong']); ?></span>
                                    <strong aria-hidden="true"><?php echo $dinhDangSo($t['soLuongChiTieu']) . ' / ' . $dinhDangSo($t['soDaTuyen']); ?></strong>
                                    <span class="report-sr">Chỉ tiêu <?php echo $dinhDangSo($t['soLuongChiTieu']); ?>, đã tuyển <?php echo $dinhDangSo($t['soDaTuyen']); ?></span>
                                </div>
                                <div class="report-track quota" aria-hidden="true"><span style="--width: <?php echo 100 * $t['soLuongChiTieu'] / $mocChiTieu; ?>%"></span></div>
                                <div class="report-track enrolled" aria-hidden="true"><span style="--width: <?php echo 100 * $t['soDaTuyen'] / $mocChiTieu; ?>%"></span></div>
                            </li>
                        <?php } ?>
                    </ul>
                </section>
            <?php } ?>
        </div>
    <?php } ?>
    <?php if ($bangTruong) { ?>
        <section class="panel">
            <h2>Chỉ tiêu và kết quả theo trường</h2>
            <div class="tablewrap">
                <table>
                    <thead><tr><th scope="col">Trường THPT</th><th scope="col">Nguyện vọng</th><th scope="col">Dự thi</th><th scope="col">Chỉ tiêu</th><th scope="col">Đã tuyển</th><th scope="col">Tỷ lệ trúng tuyển</th></tr></thead>
                    <tbody><?php foreach ($bangTruong as $t) { ?>
                        <tr><td><?php echo esc($t['tenTruong']); ?></td><td><?php echo (int)$t['soNguyenVong']; ?></td>
                            <td><?php echo (int)$t['soDuThi']; ?></td><td><?php echo (int)$t['soLuongChiTieu']; ?></td>
                            <td><?php echo (int)$t['soDaTuyen']; ?></td><td><?php echo esc($tyLe($t['soDaTuyen'],$t['soDuThi'])); ?></td></tr>
                    <?php } ?></tbody>
                </table>
            </div>
        </section>
    <?php } ?>
    <?php if ($phoDiem) { ?>
        <section class="panel">
            <h2>Phổ điểm các môn đã công bố</h2>
            <ul class="report-legend" role="list" aria-hidden="true">
                <?php foreach ($cacMucDiem as $muc => $ten) { ?><li class="<?php echo esc($muc); ?>"><?php echo esc($ten); ?></li><?php } ?>
            </ul>
            <div class="report-bars scores" aria-hidden="true">
                <?php foreach ($phoDiem as $m) {
                    $tongDiem = max(1, array_sum(array_intersect_key($m, $cacMucDiem)));
                ?>
                    <div class="report-score-row">
                        <span><?php echo esc($m['tenMonThi']); ?></span>
                        <div class="report-track">
                            <?php foreach ($cacMucDiem as $muc => $ten) {
                                if ((int)$m[$muc] === 0) continue;
                            ?>
                                <span class="<?php echo esc($muc); ?>" style="--width: <?php echo 100 * $m[$muc] / $tongDiem; ?>%" title="<?php echo esc($ten . ' điểm · ' . $dinhDangSo($m[$muc]) . ' bài thi'); ?>"></span>
                            <?php } ?>
                        </div>
                    </div>
                <?php } ?>
            </div>
            <div class="tablewrap">
                <table>
                    <thead><tr><th scope="col">Môn thi</th><th scope="col">Dưới 5</th><th scope="col">5 đến dưới 7</th><th scope="col">7 đến dưới 9</th><th scope="col">9 đến 10</th></tr></thead>
                    <tbody><?php foreach ($phoDiem as $m) { ?>
                        <tr><td><?php echo esc($m['tenMonThi']); ?></td><td><?php echo (int)$m['duoi5']; ?></td>
                            <td><?php echo (int)$m['tu5']; ?></td><td><?php echo (int)$m['tu7']; ?></td><td><?php echo (int)$m['tu9']; ?></td></tr>
                    <?php } ?></tbody>
                </table>
            </div>
        </section>
    <?php } ?>
<?php } ?>
</div>
