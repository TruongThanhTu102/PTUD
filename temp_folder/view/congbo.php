<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cCongBo.php");
$p = new clsCCongBo();
include("view/so_chung.php");
// UC14
        $r = ($p->getKy($ky)->fetch_assoc() ? : array());
        tb('Điểm thi: ' . (!empty($r['trangThaiCongBoDiem']) ? 'Đã công bố' : 'Chưa công bố') . ' | Kết quả: ' . (!empty($r['trangThaiCongBoKetQua']) ? 'Đã công bố' : 'Chưa công bố'));
?>
<form class="panel so-form" method="POST" onsubmit="return confirm('Bạn có chắc chắn muốn thực hiện thao tác này?')">
    <h2>Công bố điểm thi</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="publishscore">

    <button type="submit" name="save" value="1">Công bố điểm thi</button>
</form>

<div class="panel tablewrap">
    <h2>Danh sách kết quả xét tuyển</h2>
    <?php $kqBang = $p->getAllKQ($ky); ?>
    <table>
        <tr>
            <th>Mã NV</th>
            <th>Mã hồ sơ</th>
            <th>Trường</th>
            <th>NV</th>
            <th>Mã KQ</th>
            <th>Điểm</th>
            <th>Kết quả</th>
            <th>Đã kiểm tra</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="8" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maNguyenVong'] ?? "—"); ?></td>
                <td><?php echo esc(maHoSoHienThi($dong['soHoSo'])); ?></td>
                <td><?php echo esc($dong['tenTruong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['thuTuNguyenVong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maKetQua'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tongDiem'] ?? "—"); ?></td>
                <td><?php echo esc($dong['ketQua'] ?? "—"); ?></td>
                <td><?php echo esc($dong['daKiemTra'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>
<?php echo '<p class="muted">Nhập kết quả đã xét từ nguồn nghiệp vụ; hệ thống không tự tính thuật toán xét tuyển.</p>'; ?>
<form class="panel so-form" method="POST">
    <h2>Nhập kết quả xét tuyển</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="result">

    <label>Nguyện vọng
        <select name="id">
            <?php
        $dsChon = $p->getNguyenVong($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maNguyenVong']); ?>"
                    <?php if ($chon['maNguyenVong'] == ('')) echo "selected"; ?>>
                    <?php echo esc(maHoSoHienThi($chon['soHoSo']) . ' / ' . $chon['ten']); ?> (<?php echo esc($chon['maNguyenVong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Tổng điểm
        <input type="number" name="score" value="" step="any" required>
    </label>

    <label>Kết quả
        <select name="result">
            <?php foreach (['Đậu', 'Không đậu'] as $chon) { ?>
                <option value="<?php echo esc($chon); ?>" <?php if ($chon == ('')) echo "selected"; ?>>
                    <?php echo esc($chon); ?>
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Lưu kết quả</button>
</form>

<form class="panel so-form" method="POST">
    <h2>Điểm chuẩn</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="cutoff">

    <label>Trường có chỉ tiêu
        <select name="id">
            <?php
        $dsChon = $p->getTruong($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maTruong']); ?>"
                    <?php if ($chon['maTruong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenTruong']); ?> (<?php echo esc($chon['maTruong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Nguyện vọng
        <select name="rank">
            <?php foreach (['1', '2', '3'] as $chon) { ?>
                <option value="<?php echo esc($chon); ?>" <?php if ($chon == ('')) echo "selected"; ?>>
                    <?php echo esc($chon); ?>
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Điểm chuẩn
        <input type="number" name="score" value="" step="any" required>
    </label>

    <button type="submit" name="save" value="1">Lưu điểm chuẩn</button>
</form>

<form class="panel so-form" method="POST">
    <h2>Kiểm tra kết quả</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="check">

    <label>Kết quả đã kiểm tra
        <select name="id">
            <?php
        $dsChon = $p->getKetQua($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maKetQua']); ?>"
                    <?php if ($chon['maKetQua'] == ('')) echo "selected"; ?>>
                    <?php echo esc(maHoSoHienThi($chon['soHoSo']) . ' / ' . $chon['ten']); ?> (<?php echo esc($chon['maKetQua']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Xác nhận đã kiểm tra</button>
</form>

<form class="panel so-form" method="POST" onsubmit="return confirm('Bạn có chắc chắn muốn thực hiện thao tác này?')">
    <h2>Công bố kết quả xét tuyển</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="publish">
<?php echo '<p>Xác nhận công bố danh sách đã kiểm tra?</p>'; ?>
    <button type="submit" name="save" value="1">Công bố kết quả</button>
</form>

<?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
