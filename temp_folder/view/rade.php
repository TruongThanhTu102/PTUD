<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cHoiDong.php");
$p = new clsCHoiDong();
include("view/so_chung.php");
// UC15, UC20, UC21, UC24
        $loai = array('rade' => 'Ra đề', 'coithi' => 'Coi thi', 'chamthi' => 'Chấm thi', 'hdpk' => 'Phúc khảo');
        $loai = $loai[$page];
?>
<div class="panel tablewrap">
    <h2>Danh sách hội đồng</h2>
    <?php $kqBang = $p->getAllHD($ky, $loai); ?>
    <table>
        <tr>
            <th>Mã hội đồng</th>
            <th>Tên</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="3" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maHoiDong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenHoiDong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST">
    <h2>Tạo hội đồng</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="council">

    <label>Tên hội đồng
        <input type="text" name="name" value="" required>
    </label>

    <button type="submit" name="save" value="1">Tạo hội đồng</button>
</form>

<div class="panel tablewrap">
    <h2>Danh sách phân công</h2>
    <?php $kqBang = $p->getPhanCong($ky, $loai); ?>
    <table>
        <tr>
            <th>Mã phân công</th>
            <th>Nhân sự</th>
            <th>Môn</th>
            <th>Phòng</th>
            <th>Vai trò</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="6" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maPhanCong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['hoTen'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maPhongThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['vaiTro'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST">
    <h2>Phân công nhân sự</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="assign">

    <label>Hội đồng
        <select name="council">
            <?php
        $dsChon = $p->getAllHD($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maHoiDong']); ?>"
                    <?php if ($chon['maHoiDong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenHoiDong']); ?> (<?php echo esc($chon['maHoiDong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Nhân sự
        <select name="staff">
            <?php
        $dsChon = $p->getNhanSu();
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maNhanSu']); ?>"
                    <?php if ($chon['maNhanSu'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maNhanSu']); ?>)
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
<?php if (in_array($page, ['coithi', 'chamthi'])) { ?>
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
<?php } ?>
    <label>Vai trò trong hội đồng
        <input type="text" name="role" value="" required>
    </label>

    <button type="submit" name="save" value="1">Lưu phân công</button>
</form>

<form class="panel so-form" method="POST">
    <h2>Cập nhật phân công</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="update">

    <label>Phân công cần sửa
        <select name="id">
            <?php
        $dsChon = $p->getPhanCong($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhanCong']); ?>"
                    <?php if ($chon['maPhanCong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maPhanCong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Hội đồng
        <select name="council">
            <?php
        $dsChon = $p->getAllHD($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maHoiDong']); ?>"
                    <?php if ($chon['maHoiDong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenHoiDong']); ?> (<?php echo esc($chon['maHoiDong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Nhân sự
        <select name="staff">
            <?php
        $dsChon = $p->getNhanSu();
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maNhanSu']); ?>"
                    <?php if ($chon['maNhanSu'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maNhanSu']); ?>)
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
<?php if (in_array($page, ['coithi', 'chamthi'])) { ?>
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
<?php } ?>
    <label>Vai trò
        <input type="text" name="role" value="" required>
    </label>

    <button type="submit" name="save" value="1">Cập nhật phân công</button>
</form>

<form class="panel so-form" method="POST" onsubmit="return confirm('Bạn có chắc chắn muốn thực hiện thao tác này?')">
    <h2>Hủy phân công</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="cancel">

    <label>Phân công cần hủy
        <select name="id">
            <?php
        $dsChon = $p->getPhanCong($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhanCong']); ?>"
                    <?php if ($chon['maPhanCong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maPhanCong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Hủy phân công</button>
</form>
<?php if ($page === 'chamthi') { ?>
<form class="panel so-form" method="POST">
    <h2>Phân công phạm vi chấm</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="scope">

    <label>Phân công
        <select name="id">
            <?php
            $dsChon = $p->getPhanCong($ky, $loai);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhanCong']); ?>"
                    <?php if ($chon['maPhanCong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maPhanCong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Bài thi
        <select name="paper">
            <?php
            $dsChon = $p->getBaiThi($ky);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maBaiThi']); ?>"
                    <?php if ($chon['maBaiThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['ten']); ?> (<?php echo esc($chon['maBaiThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Gán phạm vi chấm</button>
</form>
<?php } if ($page === 'hdpk') { ?>
<div class="panel tablewrap">
    <?php $kqBang = $p->getPhanCongPK($ky); ?>
    <table>
        <tr>
            <th>Đơn</th>
            <th>Số phách</th>
            <th>Môn</th>
            <th>Người chấm</th>
            <th>Vị trí</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="5" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maYeuCau'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maPhach'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['hoTen'] ?? "—"); ?></td>
                <td><?php echo esc($dong['viTri'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<p class="notice">Phân công hai người chấm cho từng yêu cầu được thực hiện tại Quản lý danh sách phúc khảo (UC23).</p>
<?php
        }
?>
<?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
