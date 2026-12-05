<?php
// UC19: hiển thị đơn trong phạm vi phụ trách và ghi nhận điểm phúc khảo.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once 'controller/cDiemPhucKhao.php';
$p = new clsCDiemPhucKhao();
$nhanSu = $_SESSION['maNhanSu'] ?? '';
$dsKy = dsKy();
$ky = chonKy($dsKy);
if (empty($_GET['ky']) && $nhanSu !== '') {
    $ky = $p->getKyCoDon($nhanSu) ?? $ky;
}

$url = static fn(array $params = []): string => '?' . http_build_query(['page' => $page, 'ky' => $ky] + $params);
$urlDanhSach = $url();
$maDon = is_string($_GET['don'] ?? null) ? $_GET['don'] : '';
$diemNhap = is_string($_POST['score'] ?? null) ? trim($_POST['score']) : '';
$thongBao = '';
$loiLuu = '';
if (isset($_POST['save'])) {
    try {
        kiemTraPost();
        $p->save($page, ['id' => $maDon, 'score' => $diemNhap, 'confirmed' => $_POST['confirmed'] ?? ''], $ky);
        $thongBao = 'Đã cập nhật điểm phúc khảo cho đơn ' . $maDon . '.';
        $maDon = '';
    } catch (mysqli_sql_exception $e) {
        error_log($e->getMessage());
        $loiLuu = 'Không thể cập nhật điểm phúc khảo. Vui lòng thử lại.';
    } catch (Exception $e) {
        $loiLuu = $e->getMessage();
    }
}

$don = $ky !== '' && $nhanSu !== '' ? $p->getAllDon($ky, $nhanSu)->fetch_all(MYSQLI_ASSOC) : [];
$donDangChon = null;
foreach ($don as $dong) {
    if ($dong['maYeuCau'] === $maDon && $dong['coTheCapNhat']) {
        $donDangChon = $dong;
        break;
    }
}
$hienThiDiem = static fn($diem): string => $diem === null ? '—' : number_format((float)$diem, 2);
?>
<h1><?php echo esc($menu[$page][1]); ?></h1>
<?php
if ($dsKy->num_rows) {
    $dsKy->data_seek(0);
    kyChon($page, $ky, $dsKy);
}
if ($thongBao !== '') tb($thongBao);
if (!$donDangChon && ($maDon !== '' || $loiLuu !== '')) {
    tb($loiLuu ?: 'Đơn này hiện không thể cập nhật điểm.');
}
?>
<section class="panel">
    <h2>Danh sách đơn phúc khảo</h2>
    <div class="tablewrap">
        <table>
            <thead>
                <tr>
                    <th>Mã đơn</th>
                    <th>Số phách</th>
                    <th>Môn thi</th>
                    <th>Điểm cũ</th>
                    <th>Điểm mới</th>
                    <th>Chênh lệch</th>
                    <th>Cán bộ chấm</th>
                    <th>Trạng thái</th>
                    <th>Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <?php if (!$don) { ?>
                    <tr>
                        <td colspan="9" class="muted"><?php echo $ky === '' ? 'Chưa có năm học để tra cứu.' : 'Chưa có đơn phúc khảo trong phạm vi phụ trách ở năm học này.'; ?></td>
                    </tr>
                <?php } ?>
                <?php foreach ($don as $dong) {
                    $ma = $dong['maYeuCau'];
                    $diemCu = $dong['diemLucDangKy'];
                    $diemMoi = $dong['diemSauPhucKhao'];
                    $chenhLech = $diemCu !== null && $diemMoi !== null ? (float)$diemMoi - (float)$diemCu : null;
                    $trangThai = $dong['coTheCapNhat'] ? 'Chờ cập nhật điểm' : trangThaiPK($dong['trangThai']);
                    ?>
                    <tr>
                        <td><?php echo esc($ma); ?></td>
                        <td><?php echo esc($dong['maPhach'] ?? '—'); ?></td>
                        <td><?php echo esc($dong['tenMonThi']); ?></td>
                        <td><?php echo esc($hienThiDiem($diemCu)); ?></td>
                        <td><?php echo esc($hienThiDiem($diemMoi)); ?></td>
                        <td><?php echo esc(($chenhLech > 0 ? '+' : '') . $hienThiDiem($chenhLech)); ?></td>
                        <td><?php echo esc($dong['nguoiCham'] ?? '—'); ?></td>
                        <td><?php if ($dong['coTheCapNhat']) { ?><span class="pill"><?php echo esc($trangThai); ?></span><?php } else { echo esc($trangThai); } ?></td>
                        <td>
                            <?php if ($dong['coTheCapNhat']) { ?>
                                <a class="action-btn" href="<?php echo esc($url(['don' => $ma])); ?>" aria-haspopup="dialog" aria-label="Cập nhật điểm đơn <?php echo esc($ma); ?>">Cập nhật điểm</a>
                            <?php } else { ?>
                                <span class="muted">—</span>
                            <?php } ?>
                        </td>
                    </tr>
                <?php } ?>
            </tbody>
        </table>
    </div>
</section>

<?php if ($donDangChon) {
    moHopThoai('cap-nhat-diem-phuc-khao', 'Cập nhật điểm đơn ' . $maDon, $urlDanhSach);
    ?>
    <?php if ($loiLuu !== '') { ?><p class="notice" role="alert"><?php echo esc($loiLuu); ?></p><?php } ?>
    <p><?php echo esc($donDangChon['tenMonThi']); ?> · Số phách <strong><?php echo esc($donDangChon['maPhach'] ?? '—'); ?></strong> · Điểm cũ <strong><?php echo esc($hienThiDiem($donDangChon['diemLucDangKy'])); ?></strong></p>
    <form method="post" action="<?php echo esc($url(['don' => $maDon])); ?>">
        <?php token(); ?>
        <label>Điểm phúc khảo đã thống nhất
            <input type="number" name="score" value="<?php echo esc($diemNhap); ?>" min="0" max="10" step="0.01" required autofocus>
        </label>
        <label>
            <input type="checkbox" name="confirmed" value="1"<?php if (($_POST['confirmed'] ?? '') === '1') echo ' checked'; ?> required>
            Tôi xác nhận hai cán bộ đã chấm xong và điểm nhập là kết quả đã thống nhất.
        </label>
        <div class="workflow-actions">
            <button type="submit" name="save" value="1">Xác nhận cập nhật điểm</button>
            <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>" data-close-dialog>Hủy</a>
        </div>
    </form>
    </dialog>
<?php } ?>
