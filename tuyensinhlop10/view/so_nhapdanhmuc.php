<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
include_once 'controller/cNhapDanhMuc.php';
$imp = new clsCNDM();
$key = 'import_' . $page;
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
        if ($page === 'chamthi') {
            $hasErrors = count(array_filter($st, function ($e) { return $e !== 'Hợp lệ'; })) > 0;
            tb($hasErrors
                ? 'Không thể lưu phân công chấm thi. Vui lòng sửa các dòng không hợp lệ.'
                : "Lưu phân công chấm thi thành công. Đã lưu $ok dòng.");
        } else {
            tb("Đã lưu $ok dòng.");
        }
        foreach ($st as $i => $e) if ($e !== 'Hợp lệ') tb('Dòng ' . ($i + 2) . ': ' . $e);
    }
    if (isset($_POST['cancelImport'])) {
        kiemTraPost();
        unset($_SESSION[$key]);
    }
} catch (Throwable $e) {
    tb($e->getMessage());
}
?><section class="panel">
<h3>Nhập danh sách từ file Excel / CSV</h3>
<p>
<?php if ($page === 'rade') { ?>
<a href="mau/rade.csv" download="rade.csv">Tải file mẫu CSV</a>
<?php } else { ?>
<a href="mau/<?php echo esc($page); ?>.xlsx" download>Tải file mẫu Excel</a> · <a href="mau/<?php echo esc($page); ?>.csv" download>CSV</a>
<?php } ?>
</p>
<form method="post" enctype="multipart/form-data" class="tools"><?php token(); ?><input type="file" name="file" accept=".xlsx,.csv" required>
<button name="previewImport">Tải lên và kiểm tra</button>
</form>
<?php
$d = $_SESSION[$key] ?? null;
if ($d && $d['ky'] === $ky) {
    [$ok, $st] = $imp->process($page, $ky, $d['rows'], true);
?><h3>Bảng xem trước dữ liệu</h3><div class="tablewrap">
<table>
<tr>
<th>Dòng</th><?php foreach ($imp->cot($page) as $col) { $labels = ['type'=>'Loại trường','id'=>'Mã bản ghi','name'=>'Tên trường','address'=>'Địa chỉ','phone'=>'Điện thoại','email'=>'Email','status'=>'Trạng thái','act'=>'Thao tác nhập','ky'=>'Kỳ tuyển sinh','council'=>'Hội đồng','staff'=>$page === 'chamthi' ? 'Giáo viên' : 'Nhân sự','subject'=>$page === 'chamthi' ? 'Môn chấm' : 'Môn thi','room'=>'Phòng thi','role'=>'Vai trò']; echo '<th>' . esc($labels[$col] ?? $col) . '</th>'; } ?><th>Trạng thái kiểm tra</th><th>Lý do</th>
</tr><?php
    $dongXemTruoc = array_keys($d['rows']);
    if ($page === 'chamthi') {
        usort($dongXemTruoc, function ($a, $b) use ($d) {
            foreach ([3, 7, 4, 5] as $cot) {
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
        echo '<tr><td>' . ($i + 2) . '</td>';
        foreach ($imp->cot($page) as $j => $col) echo '<td>' . esc($r[$j] ?? '') . '</td>';
        echo '<td>' . ($st[$i] === 'Hợp lệ' ? 'Hợp lệ' : 'Không hợp lệ') . '</td><td>' . esc($st[$i] === 'Hợp lệ' ? '' : $st[$i]) . '</td></tr>';
    }
?></table>
</div>
<form method="post"><?php token(); ?><button name="confirmImport">Xác nhận nhập</button> <button name="cancelImport" class="secondary">Hủy</button>
</form><?php } ?></section>
