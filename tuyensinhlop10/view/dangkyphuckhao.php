<?php
// UC08: hiển thị môn đủ điều kiện và cho thí sinh kiểm tra lại lựa chọn trước khi gửi.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cDangKyPhucKhao.php");
$p = new clsCDKPK();
$ts = $_SESSION['maThiSinh'] ?? '';
$ds = dsKy($ts);
$ky = chonKy($ds, !isset($_GET['ky']));
$selected = array();
$xemTruoc = false;
$maYeuCauDaTao = [];
$loiDangKy = '';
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
        $selected = $_POST['mon'] ?? [];
        if (!is_array($selected)) {
            $selected = [];
            throw new Exception('Danh sách môn thi không hợp lệ.');
        }
        foreach ($selected as $maBaiThi) {
            if (!is_string($maBaiThi)) {
                $selected = [];
                throw new Exception('Danh sách môn thi không hợp lệ.');
            }
        }
        // Sắp xếp mã bài thi để bước xác nhận đối chiếu đúng dù thứ tự gửi khác nhau.
        sort($selected, SORT_STRING);
        if (isset($_POST['chonlai'])) {
            unset($_SESSION['xemTruocPhucKhao']);
        // Chỉ tạo đơn khi thí sinh bấm xác nhận gửi.
        } elseif (isset($_POST['gui'])) {
            $banXemTruoc = ['thiSinh' => $ts, 'ky' => $ky, 'mon' => $selected];
            if (!$selected || ($_SESSION['xemTruocPhucKhao'] ?? null) !== $banXemTruoc) {
                throw new Exception('Vui lòng xem trước danh sách môn trước khi xác nhận.');
            }
            $xemTruoc = true;
            // DEMO UC08 — Xác nhận gửi: đối chiếu danh sách môn đã xem trước rồi gọi Controller.
            $maYeuCauDaTao = $p->insert($ts, $ky, $selected, '');
            unset($_SESSION['xemTruocPhucKhao']);
            $selected = [];
            $xemTruoc = false;
        } else {
            unset($_SESSION['xemTruocPhucKhao']);
            if (!$selected) {
                throw new Exception('Vui lòng chọn ít nhất một môn.');
            }
            $xemTruoc = true;
        }
    }
} catch (mysqli_sql_exception $e) {
    $loiDangKy = 'Không thể lưu yêu cầu. Vui lòng thử lại.';
} catch (Exception $e) {
    $loiDangKy = $e->getMessage();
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
// Dòng đầu đã được đọc để hiển thị họ tên và số báo danh. Đọc lại từ đầu để lấy đủ các môn.
mysqli_data_seek($kq, 0);
$rows = array();
$monHopLe = array();
while ($m = mysqli_fetch_assoc($kq)) {
    if (!$m['maBaiThi']) {
        continue;
    }
    $rows[] = $m;

    // Chỉ bật ô chọn cho bài đã chấm, có điểm và mã phách, trong kỳ còn mở và chưa có đơn.
    $kyChoDangKy = !$m['trangThaiCongBoKetQua'] && $m['trongHan'];
    $baiDaCham = $m['diemSo'] !== null && $m['maPhach'] && $m['trangThaiBai'] == 'Đã chấm';
    if ($kyChoDangKy && $baiDaCham && !$m['maYeuCau']) {
        $monHopLe[] = $m['maBaiThi'];
    }
}
if ($xemTruoc) {
    // Đối chiếu môn được chọn với danh sách còn đủ điều kiện tại thời điểm xem trước.
    $monDaXem = [];
    foreach ($monHopLe as $maBaiThi) {
        if (in_array($maBaiThi, $selected, true)) {
            $monDaXem[] = $maBaiThi;
        }
    }
    sort($monDaXem, SORT_STRING);
    if (count($monDaXem) !== count($selected)) {
        $xemTruoc = false;
        unset($_SESSION['xemTruocPhucKhao']);
        $loiDangKy = 'Danh sách có môn không còn đủ điều kiện. Vui lòng chọn lại.';
    } else {
        $_SESSION['xemTruocPhucKhao'] = ['thiSinh' => $ts, 'ky' => $ky, 'mon' => $monDaXem];
    }
}
?>
<?php if ($maYeuCauDaTao) { ?>
    <p class="alert success" role="status">Đăng ký phúc khảo thành công.</p>
<?php } elseif ($loiDangKy !== '') { ?>
    <p class="alert error" role="alert"><?php echo esc($loiDangKy); ?></p>
<?php } ?>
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
                <?php if (!$xemTruoc) { ?><th>Chọn</th><?php } ?>
                <th>Môn thi</th><th>Điểm công bố</th>
                <?php if (!$xemTruoc) { ?><th>Điểm lúc đăng ký</th><?php } ?>
                <th>Mã yêu cầu</th><th>Trạng thái</th>
            </tr>
            <?php foreach ($rows as $m) {
                $ma = $m['maBaiThi'];
                if ($xemTruoc && !in_array($ma, $selected, true)) {
                    continue;
                }
            ?>
            <tr>
                <?php if (!$xemTruoc) { ?>
                    <td><input type="checkbox" name="mon[]" value="<?php echo esc($ma); ?>"
                    <?php if (!in_array($ma, $monHopLe, true)) { echo 'disabled'; } ?>
                    <?php if (in_array($ma, $selected, true) && in_array($ma, $monHopLe, true)) { echo 'checked'; } ?>>
                    </td>
                <?php } ?>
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
            <?php foreach ($monDaXem as $ma) { ?>
                <input type="hidden" name="mon[]" value="<?php echo esc($ma); ?>">
            <?php } ?>
            <div class="workflow-actions">
                <button name="gui">Xác nhận đăng ký</button>
                <button name="chonlai" class="secondary">Chọn lại</button>
            </div>
        <?php } else { ?>
            <div class="workflow-actions">
                <button name="preview">Xem danh sách đã chọn</button>
            </div>
        <?php } ?>
    </form>
</section>
