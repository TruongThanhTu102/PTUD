<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cDangKyPhucKhao.php");
$p = new clsCDKPK();
$ts = ($_SESSION['maThiSinh'] ?? '');
$ds = dsKy($ts);
$ky = chonKy($ds);
$selected = array();
$xemTruoc = false;
?>
<h1>Đăng ký phúc khảo</h1>
<?php
kyChon('dangky', $ky, $ds);
if (!$ky) {
    tb('Không tìm thấy hồ sơ thí sinh.');
    return;
}
try {
    if (isset($_POST['preview']) || isset($_POST['gui']) || isset($_POST['chonlai'])) {
        kiemTraPost();
        if (isset($_POST['mon']) && is_array($_POST['mon'])) {
            $selected = $_POST['mon'];
        }
        if (!isset($_POST['chonlai'])) {
            if (count($selected) == 0) {
                throw new Exception('Vui lòng chọn ít nhất một môn.');
            }
            $xemTruoc = true;
        }
        if (isset($_POST['gui'])) {
            // Model kiểm tra lại toàn bộ môn và lưu trong một transaction.
            $p->insert($ts, $ky, $selected, '');
            tb('Đăng ký phúc khảo thành công.');
            $selected = array();
            $xemTruoc = false;
        }
    }
} catch (mysqli_sql_exception $e) {
    tb('Đăng ký phúc khảo không thành công. Vui lòng thử lại.');
} catch (Exception $e) {
    tb($e->getMessage());
}
$kq = $p->getMonThi($ts, $ky);
$r = mysqli_fetch_assoc($kq);
if (!$r) {
    tb('Không tìm thấy hồ sơ thí sinh.');
    return;
}
?>
<section class="hero">
    <strong><?php echo esc($r['hoTen']); ?></strong>
    <p>Mã hồ sơ: <?php echo esc(maHoSoHienThi($r['soHoSo'])); ?> · Số báo danh: <?php echo esc($r['soBaoDanh']); ?></p>
</section>
<?php
if (!$r['trangThaiCongBoDiem']) {
    tb('Điểm thi chưa được công bố.');
    return;
}
if (!$r['trongHan']) {
    tb('Hiện không trong thời gian đăng ký phúc khảo.');
}
mysqli_data_seek($kq, 0);
$rows = array();
$monHopLe = array();
while ($m = mysqli_fetch_assoc($kq)) {
    if ($m['maBaiThi']) {
        $rows[] = $m;
        if (!$m['trangThaiCongBoKetQua'] && $m['trongHan'] && $m['diemSo'] !== null && $m['maPhach'] && $m['trangThaiBai'] == 'Đã chấm' && !$m['maYeuCau']) {
            $monHopLe[] = $m['maBaiThi'];
        }
    }
}
// Nếu một môn vừa mất điều kiện, trở về danh sách để thí sinh chọn lại.
if ($xemTruoc) {
    foreach ($selected as $ma) {
        if (!in_array($ma, $monHopLe)) {
            $xemTruoc = false;
            tb('Danh sách có môn không còn đủ điều kiện. Vui lòng chọn lại.');
            break;
        }
    }
}
?>
<section class="panel">
    <?php if ($xemTruoc) { ?>
        <h3>Danh sách môn đã chọn</h3>
    <?php } else { ?>
        <h3>Danh sách điểm thi và yêu cầu phúc khảo</h3>
    <?php } ?>
    <form method="post">
        <?php token(); ?>
        <div class="tablewrap">
        <table>
            <tr>
                <th>Chọn</th><th>Môn thi</th><th>Điểm công bố</th>
                <?php if (!$xemTruoc) { ?><th>Điểm lúc đăng ký</th><?php } ?>
                <th>Mã yêu cầu</th><th>Trạng thái</th>
            </tr>
            <?php foreach ($rows as $m) {
                $ma = $m['maBaiThi'];
                if ($xemTruoc && !in_array($ma, $selected)) {
                    continue;
                }
            ?>
            <tr>
                <td><input type="checkbox" name="mon[]" value="<?php echo esc($ma); ?>"
                    <?php if (!in_array($ma, $monHopLe)) { echo 'disabled'; } ?>
                    <?php if (in_array($ma, $selected) && in_array($ma, $monHopLe)) { echo 'checked'; } ?>>
                </td>
                <td><?php echo esc($m['tenMonThi']); ?></td>
                <td><?php echo esc($m['diemSo'] ?? '—'); ?></td>
                <?php if (!$xemTruoc) { ?>
                    <td><?php echo esc($m['diemLucDangKy'] ?? '—'); ?></td>
                <?php } ?>
                <td><?php echo esc($m['maYeuCau']); ?></td>
                <td><?php echo esc(trangThaiPK($m['trangThai'] ?? 'Chưa đăng ký')); ?></td>
            </tr>
            <?php } ?>
        </table>
        </div>
        <?php if (count($monHopLe) == 0) {
            tb('Không có môn đủ điều kiện đăng ký phúc khảo.');
        } elseif ($xemTruoc) { ?>
            <button name="gui">Xác nhận đăng ký</button>
            <button name="chonlai" class="secondary">Chọn lại</button>
            <a class="btn secondary" href="<?php echo esc('?page=dangky&ky=' . urlencode($ky)); ?>">Hủy</a>
        <?php } else { ?>
            <button name="preview">Xem danh sách đã chọn</button>
        <?php } ?>
    </form>
</section>
