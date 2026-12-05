<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
include_once 'controller/cNhapDanhMuc.php';
$imp = new clsCNDM();
$key = 'import_' . $page;
if ($page === 'nhansu') {
    $moNhap = $mode === 'import' || isset($_POST['previewImport']) || isset($_POST['confirmImport']) || isset($_POST['cancelImport']);
    moHopThoai('nhap-nhan-su', 'Nhập nhanh nhân sự', $urlDanhSach, $moNhap, true);
}
try {
    if (isset($_POST['previewImport'])) {
        kiemTraPost();
        unset($_SESSION[$key]);
        $rows = $imp->read($page, $_FILES['file'] ?? []);
        $_SESSION[$key] = ['ky' => $ky, 'rows' => $rows];
    }
    if (isset($_POST['confirmImport'])) {
        kiemTraPost();
        $d = $_SESSION[$key] ?? null;
        if (!$d || $d['ky'] !== $ky) throw new Exception('Không có dữ liệu xem trước.');
        [$ok, $st] = $imp->process($page, $ky, $d['rows'], false);
        unset($_SESSION[$key]);
        tb("Đã lưu $ok dòng.");
        foreach ($st as $i => $e) if ($e !== 'Hợp lệ') tb('Dòng ' . ($i + 2) . ': ' . $e);
    }
    if (isset($_POST['cancelImport'])) {
        kiemTraPost();
        unset($_SESSION[$key]);
    }
} catch (Throwable $e) {
    tb($e->getMessage());
}
?>
<?php if ($page !== 'nhansu') { ?><section class="panel"><h3>Nhập danh sách Excel / CSV</h3><?php } ?>
<p>
<a href="mau/<?php echo esc($page); ?>.xlsx" download>Tải file mẫu Excel</a> · <a href="mau/<?php echo esc($page); ?>.csv" download>CSV</a>
</p>
<form method="post"<?php if ($page === 'nhansu') { ?> action="<?php echo esc($urlDanhSach . '&mode=import'); ?>"<?php } ?> enctype="multipart/form-data" class="<?php echo $page === 'nhansu' ? 'upload' : 'tools'; ?>"><?php token(); ?><input type="file" name="file" accept=".xlsx,.csv" required>
<button name="previewImport"><?php echo $page === 'nhansu' ? 'Tải lên và kiểm tra' : 'Xem trước'; ?></button>
</form>
<?php
$d = $_SESSION[$key] ?? null;
if ($d && $d['ky'] === $ky) {
    [$ok, $st] = $imp->process($page, $ky, $d['rows'], true);
?>
<?php if ($page === 'nhansu') { ?>
    <h3>Bảng xem trước dữ liệu</h3>
    <p class="muted">Hợp lệ: <?php echo $ok; ?> / <?php echo count($d['rows']); ?> dòng</p>
    <div class="scroll">
        <table class="ns-preview">
            <thead><tr>
                <th>Dòng</th><th>Mã nhân sự</th><th>Họ và tên</th><th>CCCD</th>
                <th>Điện thoại</th><th>Email</th><th>Đơn vị công tác</th>
                <th>Chuyên môn</th><th>Chức vụ</th><th>Trạng thái hoạt động</th>
                <th>Thao tác nhập</th><th>Trạng thái</th><th>Lý do</th>
            </tr></thead>
            <tbody>
            <?php foreach ($d['rows'] as $i => $r) { ?>
                <tr>
                    <td><?php echo $i + 2; ?></td>
                    <?php for ($j = 0; $j < 10; $j++) {
                        $v = $r[$j] ?? '';
                        if ($j === 5) $v = $donVi[$v] ?? $v;
                        if ($j === 6) $v = $chuyenMon[$v] ?? $v;
                        if ($j === 7) $v = $chucVu[$v] ?? $v;
                    ?>
                        <td><?php echo esc($v); ?></td>
                    <?php } ?>
                    <td><?php echo $st[$i] === 'Hợp lệ' ? 'Hợp lệ' : 'Không hợp lệ'; ?></td>
                    <td><?php echo esc($st[$i] === 'Hợp lệ' ? '' : $st[$i]); ?></td>
                </tr>
            <?php } ?>
            </tbody>
        </table>
    </div>
<?php } else { ?>
<div class="tablewrap"><table>
<tr><th>Dòng</th><?php foreach ($imp->cot($page) as $col) echo '<th>' . esc($col) . '</th>'; ?><th>Kiểm tra</th></tr>
<?php foreach ($d['rows'] as $i => $r) {
    echo '<tr><td>' . ($i + 2) . '</td>';
    foreach ($r as $v) echo '<td>' . esc($v) . '</td>';
    echo '<td>' . esc($st[$i]) . '</td></tr>';
} ?>
</table></div>
<?php } ?>
<form method="post"<?php if ($page === 'nhansu') { ?> action="<?php echo esc($urlDanhSach . '&mode=import'); ?>"<?php } ?>><?php token(); ?><button name="confirmImport">Xác nhận nhập</button> <button name="cancelImport" class="secondary">Hủy</button>
</form><?php } ?>
<?php if ($page === 'nhansu') { ?></dialog><?php } else { ?></section><?php } ?>
