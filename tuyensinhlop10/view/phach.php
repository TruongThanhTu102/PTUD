<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cPhach.php");
$p = new clsCPhach();
include("view/chung.php");
// UC17
$soPhachTim = trim((string)($_GET['soPhach'] ?? ''));
?>
<form class="tools" method="get">
    <input type="hidden" name="page" value="phach">
    <input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
    <label>Số phách
        <input type="text" name="soPhach" value="<?php echo esc($soPhachTim); ?>" placeholder="Nhập số phách">
    </label>
    <button type="submit">Tra cứu bài thi</button>
</form>

<?php if ($soPhachTim !== '') {
    $kqPhach = $p->getPhachTheoSo($ky, $soPhachTim);
    if ($kqPhach->num_rows === 0) {
        tb('Không tìm thấy bài thi có số phách này.');
    } else {
        $baiThi = $kqPhach->fetch_assoc();
?>
<div class="panel tablewrap">
    <table>
        <tr>
            <th>Mã bài</th>
            <th>Môn</th>
            <th>Số phách</th>
            <th>Trạng thái</th>
        </tr>
        <tr>
            <td><?php echo esc($baiThi['maBaiThi']); ?></td>
            <td><?php echo esc($baiThi['maMonThi']); ?></td>
            <td><?php echo esc($baiThi['maPhach']); ?></td>
            <td><?php echo esc($baiThi['trangThai']); ?></td>
        </tr>
    </table>
</div>
<?php
    }
} ?>

<div class="panel tablewrap">
    <?php $kqBang = $p->getAllPhach($ky); ?>
    <table>
        <tr>
            <th>Mã bài</th>
            <th>Môn</th>
            <th>Số phách</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="4" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maBaiThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maPhach'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel" method="POST">
    <?php token(); ?>
    <input type="hidden" name="act" value="save">

    <label>Môn cần tạo phách
        <select name="subject">
            <?php
        $dsChon = $p->getMonThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maMonThi']); ?>"
                    <?php if ($chon['maMonThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenMonThi']); ?> (<?php echo esc($chon['maMonThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Tạo và lưu số phách</button>
</form>
<?php
