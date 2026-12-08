<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
$ky = '';
if (!in_array($page, ['nguoidung', 'nhansu', 'hoso_ts'])) {
    $ds = dsKy($role === 'TS' ? ($_SESSION['maThiSinh'] ?? '') : null);
    $uuTienKyDangDienRa = in_array($page, ['rade', 'coithi', 'chamthi', 'hdpk', 'congbo', 'thongke'], true);
    $ky = chonKy($ds, uuTienDangDienRa: $uuTienKyDangDienRa);
}
function editlink($page, $id, $ky = '')
{
    return '?page=' . urlencode($page) . '&ky=' . urlencode($ky) . '&edit=' . urlencode($id);
}
$laTrangHoiDong = isset($councilTab);
?><div class="so-ui<?php if ($laTrangHoiDong) echo ' grading-workspace'; ?>"><h1><?php echo esc($menu[$page][1]); ?></h1><?php if (isset($ds) && !$laTrangHoiDong) kyChon($page, $ky, $ds);
$soSaveSucceeded = false;
$soSaveError = '';
if (isset($_POST['save']) && !in_array($page, ['tracuu', 'thongke'], true)) {
    try {
        kiemTraPost();
        $p->save($page, $_POST, $ky);
        $soSaveSucceeded = true;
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
        } elseif ($page === 'congbo' && ($_POST['act'] ?? '') === 'publishscore') {
            tb('Đã công bố điểm thi.');
        } elseif ($page === 'congbo' && ($_POST['act'] ?? '') === 'resettest') {
            tb('Đã xóa kết quả test và đặt lại dữ liệu UC14.');
        } else {
            tb('Đã lưu thao tác thành công.');
        }
    } catch (Throwable $e) {
        error_log($e->getMessage());
        $schoolMissing = $page === 'diemthi' && ($_POST['act'] ?? 'save') === 'save' &&
            !array_key_exists('school', $_POST) && $e->getMessage() === 'Vui lòng chọn trường THPT.';
        if (!$schoolMissing) {
            $publishingFailed = $page === 'congbo' && ($_POST['act'] ?? '') === 'publish' && $e instanceof mysqli_sql_exception;
            $soSaveError = $publishingFailed
                ? 'Không thể công bố kết quả. Kết quả vẫn chưa được công bố; vui lòng thực hiện lại thao tác.'
                : ($e instanceof mysqli_sql_exception ? 'Không thể lưu: kiểm tra dữ liệu trùng, ràng buộc hoặc thông tin đang được sử dụng.' : $e->getMessage());
            $modeLoi = $_GET['mode'] ?? '';
            $loiTrongHopThoai = ($laTrangHoiDong && in_array($modeLoi, ['new', 'edit', 'scope'], true))
                || ($page === 'kythi' && $modeLoi === 'add')
                || ($page === 'diemthi' && ($_POST['entryMode'] ?? '') === 'single');
            if (!$loiTrongHopThoai) tb($soSaveError);
        }
    }
}
