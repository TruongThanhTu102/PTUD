<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cTraCuuDiem.php");
$p = new clsCTraCuuDiem();
include("view/chung.php");
// UC07
        $maThiSinh = ($_SESSION['maThiSinh'] ?? '');
        if ($maThiSinh === '' || $ky === '') {
            tb('Không tìm thấy hồ sơ thí sinh gắn với tài khoản đăng nhập.');
            return;
        }
        $hoSo = $p->getHoSo($maThiSinh, $ky);
        if (mysqli_num_rows($hoSo) == 0) {
            tb('Không tìm thấy hồ sơ thí sinh gắn với tài khoản đăng nhập trong kỳ tuyển sinh này.');
            return;
        }
        $r = ($p->getKy($ky)->fetch_assoc() ? : array());
        if (empty($r['trangThaiCongBoDiem'])) {
            tb('Điểm thi chưa được công bố.');
            return;
        }
?>
<div class="panel tablewrap">
    <?php $kqBang = $p->getAllDiem($maThiSinh, $ky); ?>
    <table>
        <tr>
            <th>Số báo danh</th>
            <th>Môn thi</th>
            <th>Điểm</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="4" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['soBaoDanh'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['diemSo'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>
<?php
        $r = ($p->getTongDiem($maThiSinh, $ky)->fetch_assoc() ? : array());
        tb('Tổng điểm các môn: ' . ($r['tong'] ?? 'Chưa có'));
