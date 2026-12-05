<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cNguyenVong.php");
$p = new clsCNguyenVong();
include("view/chung.php");
// UC06
        $h = ($p->getHoSo($_SESSION["maThiSinh"], $ky)->fetch_assoc() ? : array());
        if (!$h) {
            tb('Không tìm thấy hồ sơ.');
            return;
        }
        $nv = $p->getAllNV($h["maHoSo"]);
        $old = [];
        while ($r = $nv->fetch_assoc()) $old[$r['thuTuNguyenVong']] = $r['maTruong'];
        if ($nv->num_rows) $nv->data_seek(0);
?>
<div class="panel tablewrap">
    <?php $kqBang = $nv; ?>
    <table>
        <tr>
            <th>Thứ tự</th>
            <th>Trường</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="3" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['thuTuNguyenVong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenTruong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel" method="POST">
    <?php token(); ?>
    <input type="hidden" name="act" value="save">
<?php for ($i = 1; $i <= 3; $i++) { ?>
    <label><?php echo esc('Nguyện vọng ' . $i); ?>
        <select name="schools[]">
        <option value="">— Chọn —</option>
            <?php
            $dsChon = $p->getTruong($ky);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maTruong']); ?>"
                    <?php if ($chon['maTruong'] == ($old[$i] ?? '')) echo "selected"; ?>>
                    <?php echo esc($chon['tenTruong']); ?> (<?php echo esc($chon['maTruong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php } ?>
    <button type="submit" name="save" value="1">Xác nhận danh sách</button>
</form>
