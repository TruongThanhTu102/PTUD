<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.
 if (!defined('APP_ENTRY')) exit;
$ky = '';
if (!in_array($page, ['nguoidung', 'nhansu', 'hoso_ts'])) {
    if ($page === 'nhapdiem') {
        $ds = $p->getKy($_SESSION['maNhanSu'] ?? '');
        $tuChonKy = !isset($_GET['ky']) && !isset($_POST['save']);
        $ky = chonKy($ds, $tuChonKy, $tuChonKy);
    } else {
        $ds = dsKy($role === 'TS' ? ($_SESSION['maThiSinh'] ?? '') : null);
        $ky = chonKy($ds);
    }
}
function editlink($page, $id, $ky = '')
{
    return '?page=' . urlencode($page) . '&ky=' . urlencode($ky) . '&edit=' . urlencode($id);
}
?><h1><?php echo esc($menu[$page][1]); ?></h1><?php
if (isset($ds) && $page !== 'nhapdiem' && ($page !== 'tracuu' || $ky !== '')) kyChon($page, $ky, $ds);
if (isset($_POST['save']) && !in_array($page, ['tracuu', 'thongke'], true)) {
    try {
        kiemTraPost();
        if ($page === 'nhapdiem' && $ky === '') {
            throw new Exception('Vui lòng chọn kỳ tuyển sinh thuộc phạm vi được phân công.');
        }
        $p->save($page, $_POST, $ky);
        if ($page === 'nhapdiem' && ($_POST['act'] ?? '') === 'resettest') {
            tb('Đã xóa điểm test và đặt lại dữ liệu UC18.');
        } else {
            tb($page === 'nhapdiem' ? 'Nhập điểm thành công' : 'Đã lưu thao tác thành công.');
        }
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
