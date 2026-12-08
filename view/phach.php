<?php
if (!defined('APP_ENTRY')) exit;
include_once 'controller/cPhach.php';
$p = new clsCPhach();
$ds = dsKy();
$ky = chonKy($ds, uuTienDangDienRa: true);
$monOptions = array_column($p->getMonThi($ky)->fetch_all(MYSQLI_ASSOC), 'tenMonThi', 'maMonThi');
$mon = is_string($_GET['subject'] ?? null) && isset($monOptions[$_GET['subject']]) ? $_GET['subject'] : '';
$so = is_string($_GET['soPhach'] ?? null) ? trim($_GET['soPhach']) : '';
$draft = $_SESSION['xemTruocPhach'][$ky][$mon] ?? null;
$act = $_POST['phachAction'] ?? '';
$msg = '';
$error = '';
if ($act !== '') {
    try {
        kiemTraPost();
        if ($act === 'resettest') {
            if ($ky !== 'KYUC17' || ($_GET['ky'] ?? '') !== 'KYUC17'
                || ($_POST['kyTest'] ?? '') !== 'KYUC17') {
                throw new Exception('Kỳ tuyển sinh không hợp lệ. Vui lòng chọn lại kỳ cần thao tác.');
            }
            $p->save('phach', ['act' => 'resettest', 'kyTest' => 'KYUC17'], $ky);
            unset($_SESSION['xemTruocPhach']['KYUC17']);
            $draft = null;
            $msg = 'Đã đặt lại dữ liệu test UC17.';
        } elseif ($mon === '' || $ky === '' || ($_GET['ky'] ?? '') !== $ky) {
            throw new Exception('Chọn kỳ tuyển sinh và môn thi.');
        } elseif ($act === 'preview') {
            $rows = $p->xemTruoc($ky, $mon);
            if (!$rows) throw new Exception('Không có bài thi cần tạo số phách.');
            $draft = ['token' => bin2hex(random_bytes(16)), 'rows' => $rows];
            $_SESSION['xemTruocPhach'][$ky][$mon] = $draft;
        } elseif (in_array($act, ['confirm', 'cancel'], true)) {
            if (!$draft || !is_string($_POST['draft'] ?? null) || !hash_equals($draft['token'], $_POST['draft'])) {
                throw new Exception('Bản xem trước đã thay đổi. Vui lòng tạo lại số phách.');
            }
            if ($act === 'confirm') {
                $p->save('phach', ['act' => 'save', 'subject' => $mon, 'draft' => $draft['rows']], $ky);
                $msg = 'Đã lưu số phách cho ' . count($draft['rows']) . ' bài thi.';
            }
            $draft = null;
            unset($_SESSION['xemTruocPhach'][$ky][$mon]);
        } else {
            throw new Exception('Thao tác không hợp lệ.');
        }
    } catch (Throwable $e) {
        $error = $e instanceof mysqli_sql_exception ? 'Không thể lưu số phách. Vui lòng tạo lại bản xem trước.' : $e->getMessage();
    }
}
$bai = ($so === '' ? $p->getAllPhach($ky, $mon) : $p->getPhachTheoSo($ky, $so))->fetch_all(MYSQLI_ASSOC);
$pending = array_filter($bai, static fn($x) => !$x['maPhach'] && $x['trangThai'] !== 'Vắng thi');
$url = '?page=phach&ky=' . urlencode($ky) . '&subject=' . urlencode($mon);
?>
<h1>Quản lý phách</h1>
<?php kyChon('phach', $ky, $ds); ?>
<?php if ($msg) { ?><p class="alert success" role="status"><?php echo esc($msg); ?></p><?php } ?>
<?php if ($error) { ?><p class="alert error" role="alert"><?php echo esc($error); ?></p><?php } ?>
<section class="panel">
    <h2>Danh sách bài thi</h2>
    <form class="filter" method="get">
        <input type="hidden" name="page" value="phach"><input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
        <label>Môn thi
            <select name="subject">
                <option value="">Tất cả môn thi</option>
                <?php foreach ($monOptions as $ma => $ten) { ?><option value="<?php echo esc($ma); ?>"<?php if ($mon === $ma) echo ' selected'; ?>><?php echo esc($ten); ?></option><?php } ?>
            </select>
        </label>
        <label>Số phách <input name="soPhach" maxlength="20" value="<?php echo esc($so); ?>"></label>
        <button>Tra cứu</button>
    </form>
    <?php if ($mon !== '' && $so === '') { ?>
        <form method="post" action="<?php echo esc($url); ?>" class="workflow-actions">
            <?php token(); ?>
            <span><?php echo count($pending); ?> bài chưa có số phách</span>
            <?php if ($pending) { ?><button name="phachAction" value="preview">Tạo số phách</button><?php } ?>
        </form>
    <?php } ?>
    <div class="tablewrap">
        <table>
            <thead><tr><th scope="col">Mã bài</th><th scope="col">Môn thi</th><th scope="col">Số phách</th><th scope="col">Trạng thái</th></tr></thead>
            <tbody>
                <?php if (!$bai) { ?><tr><td colspan="4">Không tìm thấy bài thi.</td></tr><?php } ?>
                <?php foreach ($bai as $item) { ?>
                    <tr><td><?php echo esc($item['maBaiThi']); ?></td><td><?php echo esc($item['tenMonThi']); ?></td><td><?php echo esc($item['maPhach'] ?? 'Chưa tạo'); ?></td><td><?php echo esc($item['trangThai']); ?></td></tr>
                <?php } ?>
            </tbody>
        </table>
    </div>
</section>
<?php if ($draft && $so === '') { ?>
<section class="panel">
    <h2>Xem trước số phách môn <?php echo esc($monOptions[$mon]); ?></h2>
    <div class="tablewrap">
        <table>
            <thead><tr><th scope="col">Mã bài</th><th scope="col">Số phách dự kiến</th></tr></thead>
            <tbody><?php foreach ($draft['rows'] as $ma => $phach) { ?><tr><td><?php echo esc($ma); ?></td><td><?php echo esc($phach); ?></td></tr><?php } ?></tbody>
        </table>
    </div>
    <form method="post" action="<?php echo esc($url); ?>" class="workflow-actions">
        <?php token(); ?><input type="hidden" name="draft" value="<?php echo esc($draft['token']); ?>">
        <button name="phachAction" value="confirm">Lưu số phách</button>
        <button name="phachAction" value="cancel" class="secondary">Hủy</button>
    </form>
</section>
<?php } ?>
<?php if ($ky === 'KYUC17' && ($_SESSION['maNhanSu'] ?? '') === 'NSPHACH') { ?>
<form class="test-reset-action" method="post" action="<?php echo esc('?page=phach&ky=KYUC17'); ?>" onsubmit="return confirm('Xóa số phách đã tạo và đặt lại UC17 từ đầu? Thao tác này chỉ ảnh hưởng KYUC17.')">
    <?php token(); ?>
    <input type="hidden" name="phachAction" value="resettest">
    <input type="hidden" name="kyTest" value="KYUC17">
    <button class="secondary test-reset-button" title="Xóa số phách phát sinh và đưa KYUC17 về trạng thái ban đầu">Đặt lại test UC17</button>
</form>
<?php } ?>
