<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
include_once 'controller/cNhapDanhMuc.php';
$imp = new clsCNDM();
$theoPhach = $impPage === 'hdpk_bai';
$key = 'import_' . $impPage;
$dungBieuMau = ($_POST['importPage'] ?? $page) === $impPage;
$cotXemTruoc = array_diff($imp->cot($impPage), ['ky', 'council']);
moHopThoai('nhap-excel', $theoPhach ? 'Nhập nhanh phân công theo số phách' :
    ($page === 'hdpk' ? 'Nhập nhanh thành viên phúc khảo' : 'Nhập nhanh phân công'), $importBackUrl, $importOpen, true);
try {
    if ($dungBieuMau && isset($_POST['previewImport'])) {
        kiemTraPost();
        if ($ky === '') throw new Exception('Chọn kỳ tuyển sinh trước khi nhập danh sách.');
        unset($_SESSION[$key]);
        $rows = $imp->read($impPage, $_FILES['file'] ?? []);
        $_SESSION[$key] = ['ky' => $ky, 'rows' => $rows];
    }
    if ($dungBieuMau && isset($_POST['confirmImport'])) {
        kiemTraPost();
        $d = $_SESSION[$key] ?? null;
        if (!$d || $d['ky'] !== $ky) throw new Exception('Không có dữ liệu xem trước.');
        [$ok, $st] = $imp->process($impPage, $ky, $d['rows'], false);
        unset($_SESSION[$key]);
        if ($page === 'chamthi') {
            $hasErrors = count(array_filter($st, function ($e) { return $e !== 'Hợp lệ'; })) > 0;
            tb($hasErrors
                ? 'Không thể lưu phân công chấm thi. Vui lòng sửa các dòng không hợp lệ.'
                : "Lưu phân công chấm thi thành công. Đã lưu $ok dòng.");
        } else {
            tb("Đã lưu $ok dòng.");
        }
        foreach ($st as $i => $e) if ($e !== 'Hợp lệ') tb('Dòng ' . ($theoPhach ? $i : $i + 2) . ': ' . $e);
    }
    if ($dungBieuMau && isset($_POST['cancelImport'])) {
        kiemTraPost();
        unset($_SESSION[$key]);
    }
} catch (Throwable $e) {
    tb($e->getMessage());
}
?>
<p>
<?php if ($theoPhach) { ?>
<a href="mau/hdpk_bai.xlsx" download>Tải mẫu Excel</a>. Đơn phải được tiếp nhận. Điền mã môn, số phách và mã hai cán bộ cùng hội đồng đã được phân công môn đó.
<?php } else { ?>
<a href="mau/<?php echo esc($page); ?>.xlsx" download>Tải file mẫu Excel</a> · <a href="mau/<?php echo esc($page); ?>.csv" download>CSV</a>.
Điền mã <?php echo $page === 'chamthi' ? 'giáo viên' : 'cán bộ'; ?> và mã môn<?php if (in_array($page, ['chamthi', 'coithi'], true)) echo ', kèm mã phòng thi'; ?>. File sẽ được nhập vào năm học đang chọn.
<?php } ?>
</p>
<form method="post" action="<?php echo esc($importUrl); ?>" enctype="multipart/form-data" class="tools"><?php token(); ?>
<input type="hidden" name="importPage" value="<?php echo esc($impPage); ?>">
<label>File danh sách <input type="file" name="file" accept="<?php echo $theoPhach ? '.xlsx' : '.xlsx,.csv'; ?>" required<?php if ($ky === '') echo ' disabled'; ?>></label>
<button name="previewImport"<?php if ($ky === '') echo ' disabled'; ?>>Tải lên và kiểm tra</button>
</form>
<?php
$d = $_SESSION[$key] ?? null;
if ($importOpen && $d && $d['ky'] === $ky) {
    [$ok, $st] = $imp->process($impPage, $ky, $d['rows'], true);
?><h3>Bảng xem trước dữ liệu</h3><div class="tablewrap">
<table>
<tr>
<th>Dòng</th><?php foreach ($cotXemTruoc as $col) { $labels = ['type'=>'Loại trường','id'=>'Mã bản ghi','name'=>'Tên trường','address'=>'Địa chỉ','phone'=>'Điện thoại','email'=>'Email','status'=>'Trạng thái','act'=>'Thao tác nhập','ky'=>'Kỳ tuyển sinh','council'=>'Hội đồng','staff'=>$page === 'chamthi' ? 'Giáo viên' : 'Nhân sự','subject'=>$page === 'chamthi' ? 'Môn chấm' : 'Môn thi','room'=>'Phòng thi','role'=>'Vai trò','phach'=>'Số phách','staff1'=>'Cán bộ thứ nhất','staff2'=>'Cán bộ thứ hai']; echo '<th>' . esc($labels[$col] ?? $col) . '</th>'; } ?><th>Trạng thái kiểm tra</th><th>Lý do</th>
</tr><?php
    $dongXemTruoc = array_keys($d['rows']);
    if ($page === 'chamthi' || $theoPhach) {
        usort($dongXemTruoc, function ($a, $b) use ($d, $theoPhach) {
            foreach ($theoPhach ? [6, 4, 5, 1, 2] : [3, 7, 4, 5] as $cot) {
                $soSanh = strcmp((string)($d['rows'][$a][$cot] ?? ''), (string)($d['rows'][$b][$cot] ?? ''));
                if ($soSanh !== 0) {
                    return $soSanh;
                }
            }
            return $a <=> $b;
        });
    }
    foreach ($dongXemTruoc as $i) {
        $r = $d['rows'][$i];
        echo '<tr><td>' . ($theoPhach ? $i : $i + 2) . '</td>';
        foreach ($cotXemTruoc as $j => $col) echo '<td>' . esc($r[$j] ?? '') . '</td>';
        echo '<td>' . ($st[$i] === 'Hợp lệ' ? 'Hợp lệ' : 'Không hợp lệ') . '</td><td>' . esc($st[$i] === 'Hợp lệ' ? '' : $st[$i]) . '</td></tr>';
    }
?></table>
</div>
<form method="post" action="<?php echo esc($importUrl); ?>" class="workflow-actions"><?php token(); ?>
    <input type="hidden" name="importPage" value="<?php echo esc($impPage); ?>">
    <button name="confirmImport"<?php if ($theoPhach && $ok !== count($d['rows'])) echo ' disabled'; ?>>Xác nhận nhập</button>
    <button name="cancelImport" class="secondary">Hủy</button>
</form><?php } ?></dialog>
