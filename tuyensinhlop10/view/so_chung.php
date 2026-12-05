<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
$ky = '';
if (!in_array($page, ['nguoidung', 'nhansu', 'hoso_ts'])) {
    $ds = dsKy($role === 'TS' ? $_SESSION['maThiSinh'] : null);
    $ky = chonKy($ds);
}
function editlink($page, $id, $ky = '')
{
    return '?page=' . urlencode($page) . '&ky=' . urlencode($ky) . '&edit=' . urlencode($id);
}
?><div class="so-ui"><h1><?php echo esc($menu[$page][1]); ?></h1><?php if (isset($ds)) kyChon($page, $ky, $ds);
if (isset($_POST['save']) && !in_array($page, ['tracuu', 'thongke'], true)) {
    try {
        kiemTraPost();
        $p->save($page, $_POST, $ky);
        if ($page === 'rade' && ($_POST['act'] ?? '') === 'update') {
            tb('Cập nhật phân công thành công.');
        } elseif ($page === 'rade' && ($_POST['act'] ?? '') === 'cancel') {
            tb('Loại thành viên khỏi hội đồng thành công.');
        } elseif ($page === 'chamthi' && ($_POST['act'] ?? '') === 'update') {
            tb('Cập nhật phân công chấm thi thành công.');
        } elseif ($page === 'chamthi' && ($_POST['act'] ?? '') === 'cancel') {
            tb('Xóa phân công chấm thi thành công.');
        } elseif ($page === 'congbo' && ($_POST['act'] ?? '') === 'publish') {
            tb('Đã công bố kết quả xét tuyển.');
        } else {
            tb('Đã lưu thao tác thành công.');
        }
    } catch (Throwable $e) {
        error_log($e->getMessage());
        $schoolMissing = $page === 'diemthi' && ($_POST['act'] ?? 'save') === 'save' &&
            !array_key_exists('school', $_POST) && $e->getMessage() === 'Vui lòng chọn trường THPT.';
        if (!$schoolMissing) {
            $publishingFailed = $page === 'congbo' && ($_POST['act'] ?? '') === 'publish' && $e instanceof mysqli_sql_exception;
            tb($publishingFailed
                ? 'Không thể công bố kết quả. Kết quả vẫn chưa được công bố; vui lòng thực hiện lại thao tác.'
                : ($e instanceof mysqli_sql_exception ? 'Không thể lưu: kiểm tra dữ liệu trùng, ràng buộc hoặc thông tin đang được sử dụng.' : $e->getMessage()));
        }
    }
}
if (in_array($page, ['rade', 'coithi', 'chamthi', 'hdpk'], true)) {
    ob_start();
    try {
        include __DIR__ . '/so_nhapdanhmuc.php';
        $soImportHtml = ob_get_clean();
    } catch (Throwable $e) {
        ob_end_clean();
        throw $e;
    }
}
