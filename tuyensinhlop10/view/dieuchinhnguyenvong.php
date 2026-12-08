<?php
if (!defined('APP_ENTRY')) exit;

include_once 'controller/cNguyenVong.php';
$p = new clsCNguyenVong();
$maThiSinh = ($_SESSION['maThiSinh'] ?? '');
$dsKy = dsKy($maThiSinh);
$ky = chonKy($dsKy);
$hoso = $ky === '' ? null : $p->getHoSo($maThiSinh, $ky)->fetch_assoc();
$url = '?page=dieuchinh&ky=' . urlencode($ky);
?>
<h1>Điều chỉnh nguyện vọng</h1>
<?php kyChon('dieuchinh', $ky, $dsKy);
if (!$hoso) {
    tb('Không tìm thấy hồ sơ tuyển sinh.');
    return;
}
$maHoSo = $hoso['maHoSo'];
$daLuu = $p->getAllNV($maHoSo)->fetch_all(MYSQLI_ASSOC);
$banGoc = [];
foreach ($daLuu as $nv) {
    $banGoc[(int)$nv['thuTuNguyenVong']] = $nv['maTruong'];
}
ksort($banGoc, SORT_NUMERIC);
$phienBan = clsMNguyenVong::phienBanDanhSach($daLuu);
$truong = array_column($p->getTruong($ky)->fetch_all(MYSQLI_ASSOC), null, 'maTruong');
$tenTruong = array_column($daLuu, 'tenTruong', 'maTruong') + array_column($truong, 'tenTruong', 'maTruong');
$duocSua = $daLuu && $hoso['dangMoDieuChinh'] && $hoso['trangThaiDuThi'] === 'Dự thi' &&
    !in_array('Đã chốt', array_column($daLuu, 'trangThai'), true);
$duThao = $_SESSION['duThaoDieuChinh'][$maHoSo] ?? null;
$loi = '';
if ($duThao && $duThao['version'] !== $phienBan) {
    unset($_SESSION['duThaoDieuChinh'][$maHoSo]);
    $duThao = null;
    $loi = 'Nguyện vọng đã thay đổi. Hệ thống đã tải lại danh sách đã đăng ký.';
}
$rows = $duThao['rows'] ?? $banGoc;
if ($rows && isset($rows[0])) {
    $rows = array_combine(range(1, count($rows)), array_values($rows));
}
ksort($rows, SORT_NUMERIC);
$act = $_POST['adjustAction'] ?? '';
$msg = '';
if ($act !== '') {
    try {
        kiemTraPost();
        if (!$duocSua || ($_GET['ky'] ?? '') !== $ky) {
            throw new Exception('Hiện không thể điều chỉnh nguyện vọng trong kỳ này.');
        }
        if ($loi !== '') throw new Exception($loi);
        if ($act === 'confirm') {
            if ($rows === $banGoc) throw new Exception('Bạn chưa thay đổi nguyện vọng.');
            if (array_keys($rows) !== range(1, count($rows))) {
                throw new Exception('Thứ tự ưu tiên phải liên tiếp từ 1 đến ' . count($rows) . ' trước khi xác nhận.');
            }
            $p->save('dieuchinh', ['schools' => $rows, 'expected' => $phienBan], $ky);
            unset($_SESSION['duThaoDieuChinh'][$maHoSo]);
            $daLuu = $p->getAllNV($maHoSo)->fetch_all(MYSQLI_ASSOC);
            $banGoc = [];
            foreach ($daLuu as $nv) {
                $banGoc[(int)$nv['thuTuNguyenVong']] = $nv['maTruong'];
            }
            ksort($banGoc, SORT_NUMERIC);
            $rows = $banGoc;
            $msg = 'Điều chỉnh nguyện vọng thành công.';
        } elseif ($act === 'reset') {
            unset($_SESSION['duThaoDieuChinh'][$maHoSo]);
            $rows = $banGoc;
        } elseif ($act === 'remove') {
            $priority = filter_var($_POST['priority'] ?? null, FILTER_VALIDATE_INT, [
                'options' => ['min_range' => 1, 'max_range' => clsMNguyenVong::TOI_DA_NGUYEN_VONG],
            ]);
            if ($priority === false || !isset($rows[$priority])) {
                throw new Exception('Không tìm thấy nguyện vọng cần thay đổi.');
            }
            $draft = $rows;
            unset($draft[$priority]);
            if (!$draft) throw new Exception('Giữ ít nhất một nguyện vọng.');
            $rows = $draft;
            $_SESSION['duThaoDieuChinh'][$maHoSo] = ['rows' => $rows, 'version' => $phienBan];
        } elseif (in_array($act, ['edit', 'add'], true)) {
            $draft = $rows;
            if ($act === 'edit') {
                $oldPriority = filter_var($_POST['old_priority'] ?? null, FILTER_VALIDATE_INT, [
                    'options' => ['min_range' => 1, 'max_range' => clsMNguyenVong::TOI_DA_NGUYEN_VONG],
                ]);
                if ($oldPriority === false || !isset($draft[$oldPriority])) {
                    throw new Exception('Không tìm thấy nguyện vọng cần thay đổi.');
                }
                unset($draft[$oldPriority]);
            } elseif (count($draft) >= clsMNguyenVong::TOI_DA_NGUYEN_VONG) {
                throw new Exception('Danh sách đã đủ ' . clsMNguyenVong::TOI_DA_NGUYEN_VONG . ' nguyện vọng.');
            }
            $school = is_string($_POST['school'] ?? null) ? $_POST['school'] : '';
            $priority = filter_var($_POST['priority'] ?? null, FILTER_VALIDATE_INT, [
                'options' => ['min_range' => 1, 'max_range' => clsMNguyenVong::TOI_DA_NGUYEN_VONG],
            ]);
            if (!isset($truong[$school])) throw new Exception('Chọn trường THPT đang nhận nguyện vọng.');
            if (in_array($school, $draft, true)) throw new Exception('Nguyện vọng đã tồn tại.');
            if ($priority === false || $priority < 1 || $priority > clsMNguyenVong::TOI_DA_NGUYEN_VONG) {
                throw new Exception('Thứ tự ưu tiên không hợp lệ.');
            }
            if (isset($draft[$priority])) {
                throw new Exception('Thứ tự ưu tiên ' . $priority . ' đã được sử dụng. Vui lòng chọn thứ tự khác.');
            }
            $draft[$priority] = $school;
            ksort($draft, SORT_NUMERIC);
            $rows = $draft;
            $_SESSION['duThaoDieuChinh'][$maHoSo] = ['rows' => $rows, 'version' => $phienBan];
        } else {
            throw new Exception('Thao tác không hợp lệ.');
        }
    } catch (Throwable $e) {
        $loi = $e instanceof mysqli_sql_exception ? 'Không thể lưu điều chỉnh. Bản nháp vẫn được giữ để bạn thử lại.' : $e->getMessage();
    }
}
$thuTuSua = filter_var($_GET['sua'] ?? null, FILTER_VALIDATE_INT, [
    'options' => ['min_range' => 1, 'max_range' => clsMNguyenVong::TOI_DA_NGUYEN_VONG],
]);
if (!$duocSua || $thuTuSua === false || !isset($rows[$thuTuSua]) || ($act === 'edit' && $loi === '')) $thuTuSua = null;
$coThayDoi = $duocSua && $rows !== $banGoc;
$coTheThem = $duocSua && count($rows) < clsMNguyenVong::TOI_DA_NGUYEN_VONG;
$viTriTrong = array_values(array_diff(range(1, clsMNguyenVong::TOI_DA_NGUYEN_VONG), array_keys($rows)));
?>
<?php if ($msg !== '') { ?><p class="alert success" role="status"><?php echo esc($msg); ?></p><?php } ?>
<?php if ($loi !== '') { ?><p class="alert error" role="alert"><?php echo esc($loi); ?></p><?php } ?>
<section class="panel">
    <div class="list-head">
        <h2><?php echo $coThayDoi ? 'Danh sách chờ xác nhận' : 'Nguyện vọng đã đăng ký'; ?></h2>
        <?php if ($duocSua) { ?><span class="pill"><?php echo count($rows); ?>/<?php echo clsMNguyenVong::TOI_DA_NGUYEN_VONG; ?> nguyện vọng</span><?php } ?>
    </div>
    <p class="muted">Thời hạn điều chỉnh <?php echo esc(date('H:i d/m/Y', strtotime($hoso['ngayBatDauDieuChinh']))); ?> – <?php echo esc(date('H:i d/m/Y', strtotime($hoso['ngayKetThucDieuChinh']))); ?></p>
    <?php if (!$daLuu) {
        tb('Chưa có nguyện vọng để điều chỉnh.');
    } else { ?>
        <?php if (!$duocSua) tb('Hiện không thể điều chỉnh. Bạn có thể xem danh sách đã đăng ký.'); ?>
        <div class="tablewrap">
            <table>
                <thead><tr><th scope="col">Ưu tiên</th><th scope="col">Trường THPT</th><?php if ($duocSua) { ?><th scope="col">Thao tác</th><?php } ?></tr></thead>
                <tbody>
                    <?php foreach ($rows as $thuTu => $school) { ?>
                        <tr><td><?php echo (int)$thuTu; ?></td><td><?php echo esc($tenTruong[$school] ?? $school); ?></td>
                        <?php if ($duocSua) { ?>
                            <td><div class="record-actions">
                                <a class="action-btn" href="<?php echo esc($url . '&sua=' . $thuTu . '#sua-nguyen-vong'); ?>" aria-label="Sửa nguyện vọng <?php echo (int)$thuTu; ?>">Sửa</a>
                                <?php if (count($rows) > 1) { ?>
                                    <form method="post" action="<?php echo esc($url); ?>" onsubmit="return confirm('Xóa dòng này khỏi bản nháp điều chỉnh?')">
                                        <?php token(); ?><input type="hidden" name="priority" value="<?php echo (int)$thuTu; ?>">
                                        <button name="adjustAction" value="remove" class="action-btn action-delete" aria-label="Xóa nguyện vọng <?php echo (int)$thuTu; ?>">Xóa</button>
                                    </form>
                                <?php } ?>
                            </div></td>
                        <?php } ?></tr>
                    <?php } ?>
                </tbody>
            </table>
        </div>
    <?php } ?>
    <?php if ($coThayDoi) { ?>
        <form class="workflow-actions" method="post" action="<?php echo esc($url); ?>">
            <?php token(); ?>
            <button name="adjustAction" value="confirm">Xác nhận điều chỉnh</button>
            <button class="secondary" name="adjustAction" value="reset">Bỏ bản nháp</button>
        </form>
    <?php } ?>
</section>
<?php if ($duocSua && ($thuTuSua !== null || $coTheThem)) {
    $dangSua = $thuTuSua !== null;
    $giuLaiNhap = $loi !== '' && (($dangSua && $act === 'edit') || (!$dangSua && $act === 'add'));
    $truongMacDinh = $giuLaiNhap && is_string($_POST['school'] ?? null)
        ? $_POST['school']
        : ($dangSua ? $rows[$thuTuSua] : '');
    $uuTienMacDinh = $giuLaiNhap
        ? (int)($_POST['priority'] ?? 0)
        : ($dangSua ? $thuTuSua : ($viTriTrong[0] ?? clsMNguyenVong::TOI_DA_NGUYEN_VONG));
?>
<section class="panel" id="sua-nguyen-vong">
    <h2><?php echo $dangSua ? 'Sửa nguyện vọng ' . $thuTuSua : 'Thêm nguyện vọng'; ?></h2>
    <form method="post" class="tools" action="<?php echo esc($url . ($dangSua ? '&sua=' . $thuTuSua . '#sua-nguyen-vong' : '')); ?>">
        <?php token(); ?>
        <?php if ($dangSua) { ?><input type="hidden" name="old_priority" value="<?php echo $thuTuSua; ?>"><?php } ?>
        <label>Trường THPT
            <select name="school" required>
                <option value="">Chọn trường</option>
                <?php foreach ($truong as $ma => $item) { ?>
                    <option value="<?php echo esc($ma); ?>"<?php if ($truongMacDinh === $ma) echo ' selected'; ?>><?php echo esc($item['tenTruong']); ?></option>
                <?php } ?>
            </select>
        </label>
        <label>Thứ tự ưu tiên
            <select name="priority">
                <?php for ($i = 1; $i <= clsMNguyenVong::TOI_DA_NGUYEN_VONG; $i++) { ?>
                    <option value="<?php echo $i; ?>"<?php if ($i === $uuTienMacDinh) echo ' selected'; ?>><?php echo $i; ?></option>
                <?php } ?>
            </select>
        </label>
        <button name="adjustAction" value="<?php echo $dangSua ? 'edit' : 'add'; ?>"><?php echo $dangSua ? 'Lưu vào bản nháp' : 'Thêm vào bản nháp'; ?></button>
        <?php if ($dangSua) { ?><a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a><?php } ?>
    </form>
</section>
<?php } ?>
