<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cDiemThi.php");
$p = new clsCDiemThi();
include("view/so_chung.php");
// UC13
?>
<div class="panel tablewrap">
    <h2>Danh sách điểm thi</h2>
    <?php $kqBang = $p->getAllDiemThi($ky); ?>
    <table>
        <tr>
            <th>Mã điểm</th>
            <th>Tên</th>
            <th>Địa chỉ</th>
            <th>Số phòng</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="4" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maDiemThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenDiemThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['diaChi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['soPhongThi'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST">
    <h2>Thêm / cập nhật điểm thi</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="save">

    <label>Mã điểm thi
        <input type="text" name="id" value="" required>
    </label>

    <label>Trường THPT
        <select name="school">
            <?php
        $dsChon = $p->getTruongTHPT();
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maTruong']); ?>"
                    <?php if ($chon['maTruong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenTruong']); ?> (<?php echo esc($chon['maTruong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Số phòng dự kiến
        <input type="number" name="rooms" value="<?php echo esc(1); ?>" step="any" required>
    </label>

    <button type="submit" name="save" value="1">Thêm / cập nhật điểm thi</button>
</form>

<div class="panel tablewrap">
    <h2>Danh sách phòng thi</h2>
    <?php $kqBang = $p->getPhongThi($ky); ?>
    <table>
        <tr>
            <th>Mã phòng</th>
            <th>Tên phòng</th>
            <th>Điểm thi</th>
            <th>Sức chứa</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="4" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maPhongThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenPhongThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maDiemThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['sucChua'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST">
    <h2>Thêm phòng thi</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="room">

    <label>Điểm thi
        <select name="site">
            <?php
        $dsChon = $p->getDiemThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maDiemThi']); ?>"
                    <?php if ($chon['maDiemThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenDiemThi']); ?> (<?php echo esc($chon['maDiemThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Tên phòng
        <input type="text" name="name" value="" required>
    </label>

    <label>Sức chứa
        <input type="number" name="capacity" value="<?php echo esc(24); ?>" step="any" required>
    </label>

    <button type="submit" name="save" value="1">Thêm phòng</button>
</form>

<form class="panel so-form" method="POST">
    <h2>Tạo bài thi</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="paper">

    <label>Hồ sơ dự thi
        <select name="id">
            <?php
        $dsChon = $p->getHoSoDuThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maHoSo']); ?>"
                    <?php if ($chon['maHoSo'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc(maHoSoHienThi($chon['soHoSo'])); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Môn thi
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

    <label>Phòng thi
        <select name="room">
            <?php
        $dsChon = $p->getPhongThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhongThi']); ?>"
                    <?php if ($chon['maPhongThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenPhongThi']); ?> (<?php echo esc($chon['maPhongThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Tạo bài thi (dữ liệu tổ chức thi)</button>
</form>

<?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
