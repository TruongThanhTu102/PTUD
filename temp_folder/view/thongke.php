<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cThongKe.php");
$p = new clsCThongKe();
include("view/so_chung.php");
// UC16
        if ($role === 'SO') {
?>
<div class="panel tablewrap">
    <h2>Tổng hợp kết quả tuyển sinh</h2>
    <?php $kqBang = $p->getTongHop($ky); ?>
    <table>
        <tr>
            <th>Đăng ký dự thi</th>
            <th>Dự thi thực tế</th>
            <th>Trúng tuyển</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="3" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['tongSoDangKy'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tongSoDuThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tongSoTrungTuyen'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>
<?php
            $r = ($p->getTongHop($ky)->fetch_assoc() ? : array());
            tb('Tỷ lệ trúng tuyển: ' . (!empty($r['tongSoDuThi']) ? round(100 * $r['tongSoTrungTuyen'] / $r['tongSoDuThi'], 2) . '%' : 'Chưa có dữ liệu'));
        }
?>
<div class="panel tablewrap">
    <h2>Thống kê theo trường</h2>
    <?php $kqBang = $p->getTheoTruong($ky); ?>
    <table>
        <tr>
            <th>Trường</th>
            <th>Số nguyện vọng</th>
            <th>Chỉ tiêu</th>
            <th>Đã tuyển</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="4" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['tenTruong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['soNguyenVong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['soLuongChiTieu'] ?? "—"); ?></td>
                <td><?php echo esc($dong['soDaTuyen'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
