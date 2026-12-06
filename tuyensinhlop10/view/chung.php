<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
$ky = '';
if (!in_array($page, ['nguoidung', 'nhansu', 'hoso_ts'])) {
    $ds = dsKy($role === 'TS' ? ($_SESSION['maThiSinh'] ?? '') : null);
    $ky = chonKy($ds, uuTienDangDienRa: $page === "nhapdiem");
}
function editlink($page, $id, $ky = '')
{
    return '?page=' . urlencode($page) . '&ky=' . urlencode($ky) . '&edit=' . urlencode($id);
}
?><h1><?php echo esc($menu[$page][1]); ?></h1><?php if (isset($ds) && ($page !== 'tracuu' || $ky !== '')) kyChon($page, $ky, $ds);
if (isset($_POST['save']) && !in_array($page, ['tracuu', 'thongke'], true)) {
    try {
        kiemTraPost();
        $p->save($page, $_POST, $ky);
        tb($page === 'nhapdiem' ? 'Nhập điểm thành công' : 'Đã lưu thao tác thành công.');
    } catch (Throwable $e) {
        error_log($e->getMessage());
        if ($page === 'nhapdiem' && $e instanceof mysqli_sql_exception) {
            tb('Nhập điểm không thành công. Vui lòng thử lại.');
        } else {
            tb($e instanceof mysqli_sql_exception ? 'Không thể lưu: kiểm tra dữ liệu trùng, ràng buộc hoặc thông tin đang được sử dụng.' : $e->getMessage());
        }
    }
}
if (in_array($page, ['nhansu', 'rade', 'coithi', 'chamthi', 'hdpk'], true)) include 'view/nhapdanhmuc.php';
