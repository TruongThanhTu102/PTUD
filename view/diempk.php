<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cDiemPhucKhao.php");
$p = new clsCDiemPhucKhao();
include("view/chung.php");
// UC19
?>
<div class="panel tablewrap">
    <h2>Danh sách đơn phúc khảo</h2>
    <?php $kqBang = $p->getAllDon($ky, $_SESSION["maNhanSu"]); ?>
    <table>
        <tr>
            <th>Mã đơn</th>
            <th>Phách</th>
            <th>Môn</th>
            <th>Điểm cũ</th>
            <th>Điểm mới</th>
            <th>Chênh lệch</th>
            <th>Cán bộ chấm</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
                <td colspan="8" class="muted">Chưa có dữ liệu.</td>
            </tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { 
            $diemCu = $dong['diemLucDangKy'] ?? 0;
            $diemMoi = $dong['diemSauPhucKhao'] ?? null;
            
            // Tính chênh lệch
            $chenhLech = '';
            if ($diemMoi !== null) {
                $diff = $diemMoi - $diemCu;
                if ($diff > 0) {
                    $chenhLech = '<span style="color: green;">+' . number_format($diff, 2) . '</span>';
                } elseif ($diff < 0) {
                    $chenhLech = '<span style="color: red;">' . number_format($diff, 2) . '</span>';
                } else {
                    $chenhLech = '0.00';
                }
            }
        ?>
            <tr>
                <td><?php echo esc($dong['maYeuCau'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maPhach'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($diemCu); ?></td>
                <td>
                    <?php if ($diemMoi !== null) { ?>
                        <strong style="color: #19579b;"><?php echo esc(number_format($diemMoi, 2)); ?></strong>
                    <?php } else { ?>
                        <span class="muted">—</span>
                    <?php } ?>
                </td>
                <td><?php echo $chenhLech; ?></td>
                <td><?php echo esc($dong['nguoiCham'] ?? "—"); ?></td>
                <td><?php echo esc(trangThaiPK($dong['trangThai'] ?? '—')); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel" method="POST" onsubmit="return confirm('Xác nhận cập nhật điểm phúc khảo?')">
    <?php token(); ?>
    <input type="hidden" name="act" value="save">

    <label>Yêu cầu cần cập nhật điểm
        <select name="id" required>
            <option value="">-- Chọn yêu cầu --</option>
            <?php
        $dsChon = $p->getDonChoCham($ky, $_SESSION["maNhanSu"]);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maYeuCau']); ?>"
                    <?php if ($chon['maYeuCau'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['maPhach']); ?> (<?php echo esc($chon['maYeuCau']); ?>) - Điểm cũ: <?php echo esc($chon['diemLucDangKy']); ?>
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Điểm phúc khảo đã thống nhất
        <input type="number" name="score" value="" min="0" max="10" step="0.01" required>
    </label>
<label><input type="checkbox" name="confirmed" value="1" required> Tôi xác nhận hai cán bộ đã chấm xong và điểm nhập là kết quả đã thống nhất.</label>
    <button type="submit" name="save" value="1">Xác nhận cập nhật điểm</button>
</form>