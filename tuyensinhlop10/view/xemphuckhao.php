<?php
// UC23: quản lý yêu cầu phúc khảo, không thay đổi điểm thi.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once 'controller/cQuanLyPhucKhao.php';
$p = new clsCQLPK();
// Mã nhân sự lấy từ phiên đăng nhập, không lấy từ dữ liệu người dùng gửi.
$ns = $_SESSION['maNhanSu'] ?? '';
if ($ns === '') {
    tb('Tài khoản chưa được liên kết với nhân sự.');
    return;
}

// Đọc danh sách kỳ một lần để tránh phải đặt lại con trỏ mysqli_result.
$dsKy = array();
$kqKy = $p->getKy($ns);
if ($kqKy instanceof mysqli_result) {
    while ($k = mysqli_fetch_assoc($kqKy)) {
        $dsKy[] = $k;
    }
} else {
    tb('Không thể tải danh sách kỳ tuyển sinh.');
    return;
}

// Chỉ chấp nhận kỳ tuyển sinh thuộc phạm vi quản lý.
$ky = '';
if (count($dsKy) > 0) {
    $ky = $dsKy[0]['maKyTuyenSinh'];
}
if (isset($_GET['ky'])) {
    $ky = '';
    foreach ($dsKy as $k) {
        if ($_GET['ky'] === $k['maKyTuyenSinh']) {
            $ky = $k['maKyTuyenSinh'];
            break;
        }
    }
}
$id = is_string($_GET['id'] ?? null) ? $_GET['id'] : '';
$moPhanCong = ($_GET['mode'] ?? '') === 'assign';
$coBieuMauPhanCong = false;
$mon = is_string($_GET['mon'] ?? null) ? $_GET['mon'] : '';
$tt = is_string($_GET['tt'] ?? null) ? $_GET['tt'] : '';
// Giá trị gốc dùng để truy vấn; trangThaiPK() chỉ đổi tên khi hiển thị.
$dsTrangThai = array('Đã gửi', 'Đã tiếp nhận', 'Đang chấm', 'Đã hoàn thành');
if (!in_array($tt, $dsTrangThai, true)) {
    $tt = '';
}
$ve = '?page=phuckhao&ky=' . urlencode($ky ?? '') . '&mon=' . urlencode($mon) . '&tt=' . urlencode($tt);
$urlChiTiet = $ve . '&id=' . urlencode($id);
$thongBao = '';
$loi = '';

// Tiếp nhận hoặc phân công; Model kiểm tra quyền, trạng thái và người chấm.
// UC23: tiếp nhận đơn trước, sau đó chọn hai người chấm cho đơn đã tiếp nhận.
if ($ky && (isset($_POST['receive']) || isset($_POST['assign']))) {
    try {
        kiemTraPost();
        if ($id === '') {
            throw new Exception('Chưa chọn yêu cầu phúc khảo.');
        }
        if (isset($_POST['receive'])) {
            // DEMO UC23 — Nút Tiếp nhận chuyển mã kỳ và mã đơn sang Controller.
            $p->tiepNhan($ns, $ky, $id);
            $thongBao = 'Tiếp nhận yêu cầu thành công.';
        } else {
            // Kiểm tra dữ liệu đầu vào; Model kiểm tra lại chuyên môn và hội đồng.
            $pc1 = $_POST['pc1'] ?? '';
            $pc2 = $_POST['pc2'] ?? '';
            if (!is_string($pc1) || !is_string($pc2) || $pc1 === '' || $pc2 === '') {
                throw new Exception('Vui lòng chọn đủ 02 người chấm phúc khảo.');
            }
            if ($pc1 === $pc2) {
                throw new Exception('Phải chọn 02 người chấm khác nhau.');
            }
            // DEMO UC23 — Nút Phân công chuyển hai mã phân công sang Controller.
            $p->update($ns, $ky, $id, $pc1, $pc2);
            $thongBao = 'Phân công người chấm phúc khảo thành công.';
        }
    } catch (mysqli_sql_exception $e) {
        if (isset($_POST['receive'])) {
            $loi = 'Tiếp nhận yêu cầu không thành công. Vui lòng thử lại.';
        } else {
            $loi = 'Phân công không thành công. Vui lòng thử lại.';
        }
    } catch (Exception $e) {
        $loi = $e->getMessage();
    }
}

// Chỉ truy vấn chi tiết trong phạm vi quản lý của tài khoản.
$r = null;
if ($ky && $id !== '') {
    $r = $p->getAllPK($ns, $ky, '', '', $id)->fetch_assoc();
    if (!$r) {
        $loi = 'Không tìm thấy yêu cầu trong phạm vi quản lý.';
    }
}
?>
<div class="page-title">
    <h1><?php echo $r ? 'Chi tiết yêu cầu phúc khảo' : 'Quản lý danh sách phúc khảo'; ?></h1>
</div>
<?php
$phanCongThanhCong = $thongBao !== '' && isset($_POST['assign']);
$daHuyThaoTacPhanCong = ($_GET['huyPhanCong'] ?? '') === '1'
    && ($_SERVER['REQUEST_METHOD'] ?? '') === 'GET'
    && !$moPhanCong && $r && !$r['chiXem'] && $r['trangThai'] === 'Đã tiếp nhận';
if ($thongBao !== '' && !$phanCongThanhCong) {
    tb($thongBao);
}
$loiPhanCong = $loi !== '' && isset($_POST['assign']);
if ($loi !== '' && !$loiPhanCong) {
    tb($loi);
}
?>
<?php if ($loiPhanCong || $phanCongThanhCong || $daHuyThaoTacPhanCong) { ?>
    <dialog class="portal-dialog" aria-labelledby="phuckhao-phancong-ketqua" data-open-on-load>
        <header class="portal-dialog-header">
            <h2 id="phuckhao-phancong-ketqua"><?php
                if ($loiPhanCong) {
                    echo 'Không thể phân công';
                } elseif ($daHuyThaoTacPhanCong) {
                    echo 'Đã hủy thao tác phân công';
                } else {
                    echo esc($thongBao);
                }
            ?></h2>
            <form method="dialog">
                <button type="submit" class="secondary" data-close-dialog autofocus>Đóng</button>
            </form>
        </header>
        <?php if ($loiPhanCong) { ?>
            <p class="alert error"><?php echo esc($loi); ?></p>
        <?php } elseif ($daHuyThaoTacPhanCong) { ?>
            <p>Lựa chọn người chấm chưa được lưu.</p>
        <?php } ?>
    </dialog>
<?php } ?>
<?php
if (!$ky) {
    tb('Không có kỳ tuyển sinh hợp lệ thuộc phạm vi quản lý.');
    return;
}
?>
<?php if ($r) { ?>
    <section class="panel">
        <h2>Thông tin yêu cầu</h2>
        <fieldset class="detail-fieldset">
            <label>Mã yêu cầu
                <input readonly value="<?php echo esc($r['maYeuCau']); ?>">
            </label>
            <label>Môn thi
                <input readonly value="<?php echo esc($r['tenMonThi']); ?>">
            </label>
            <label>Mã phách
                <input readonly value="<?php echo esc($r['maPhach']); ?>">
            </label>
            <label>Điểm đã công bố
                <input readonly value="<?php echo esc($r['diemCongBo']); ?>">
            </label>
            <label>Ngày yêu cầu
                <input readonly value="<?php echo esc(date('d/m/Y - H:i', strtotime($r['ngayYeuCau']))); ?>">
            </label>
            <label>Trạng thái
                <input readonly value="<?php echo esc(trangThaiPK($r['trangThai'])); ?>">
            </label>
        </fieldset>
    </section>
    <?php // Chỉ tiếp nhận yêu cầu đang chờ xử lý. ?>
    <?php if (!$r['chiXem'] && $r['trangThai'] === 'Đã gửi') { ?>
        <section class="panel">
            <h2>Tiếp nhận yêu cầu</h2>
            <p>Tiếp nhận yêu cầu trước khi phân công người chấm phúc khảo.</p>
            <form method="post" action="<?php echo esc($urlChiTiet); ?>" onsubmit="return confirm('Xác nhận tiếp nhận yêu cầu này?')">
                <?php token(); ?>
                <button type="submit" name="receive">Tiếp nhận yêu cầu</button>
            </form>
        </section>
    <?php } elseif (!$r['chiXem'] && $r['trangThai'] === 'Đã tiếp nhận' && !$moPhanCong) { ?>
        <a class="btn" href="<?php echo esc($urlChiTiet . '&mode=assign'); ?>">Phân công người chấm phúc khảo</a>
    <?php } elseif (!$r['chiXem'] && $r['trangThai'] === 'Đã tiếp nhận') { ?>
        <?php
        // Lấy những người đủ điều kiện từ Model, kiểm tra có đủ cặp cùng hội đồng.
        $people = $p->getNguoi($ns, $ky, $r['maMonThi']);
        $arr = array();
        $groups = array();
        while ($n = $people->fetch_assoc()) {
            $arr[] = $n;
            $groups[$n['maHoiDong']][$n['maNhanSu']] = true;
        }
        $enough = false;
        foreach ($groups as $g) {
            if (count($g) >= 2) {
                $enough = true;
            }
        }
        $coBieuMauPhanCong = $enough;
        ?>
        <section class="panel">
            <h2>Phân công người chấm phúc khảo</h2>
            <?php if (!$enough) { ?>
                <p>Không đủ người chấm phù hợp để phân công.</p>
            <?php } else { ?>
                <p>Chọn hai người chấm khác nhau, đúng môn thi và cùng hội đồng.</p>
                <form method="post" action="<?php echo esc($urlChiTiet . '&mode=assign'); ?>" data-phuckhao-phancong onsubmit="return confirm('Xác nhận phân công hai người chấm?')">
                    <?php token(); ?>
                    <div class="fields">
                        <?php foreach (array(1, 2) as $j) { ?>
                            <label>Người chấm thứ <?php echo $j; ?>
                                <select name="pc<?php echo $j; ?>" required>
                                    <option value="">-- Chọn người chấm --</option>
                                    <?php foreach ($arr as $n) { ?>
                                        <option value="<?php echo esc($n['maPhanCong']); ?>" data-nhan-su="<?php echo esc($n['maNhanSu']); ?>" <?php if ($loi !== '' && ($_POST['pc' . $j] ?? '') === $n['maPhanCong']) echo 'selected'; ?>>
                                            <?php echo esc($n['hoTen'] . ' · ' . $n['maHoiDong']); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                        <?php } ?>
                    </div>
                    <div class="workflow-actions">
                        <button type="submit" name="assign">Xác nhận phân công</button>
                        <a class="btn secondary" href="<?php echo esc($urlChiTiet . '&huyPhanCong=1'); ?>">Hủy phân công</a>
                    </div>
                </form>
            <?php } ?>
        </section>
    <?php } elseif (in_array($r['trangThai'], array('Đang chấm', 'Đã hoàn thành'), true)) { ?>
        <!-- Đã phân công: chỉ xem, không thay đổi người chấm hoặc điểm thi. -->
        <section class="panel">
            <h2>Thông tin phân công</h2>
            <?php $pc = $p->getDaPC($ns, $ky, $id); ?>
            <?php if (!$pc->num_rows) { ?>
                <p>Chưa có thông tin phân công.</p>
            <?php } else { ?>
                <fieldset class="detail-fieldset">
                    <?php while ($n = $pc->fetch_assoc()) { ?>
                        <label>Người chấm thứ <?php echo esc($n['viTri']); ?>
                            <input readonly value="<?php echo esc($n['hoTen']); ?>">
                        </label>
                    <?php } ?>
                </fieldset>
            <?php } ?>
        </section>
    <?php } ?>
    <?php if (!$coBieuMauPhanCong) { ?>
        <a class="btn secondary" href="<?php echo esc($ve); ?>">Quay lại danh sách</a>
    <?php } ?>
<?php } else { ?>
    <!-- Danh sách và bộ lọc dùng CSS chung; không hiển thị khi đang xem chi tiết. -->
    <section class="panel">
        <h2>Danh sách yêu cầu phúc khảo</h2>
        <form method="get" class="filter">
            <input type="hidden" name="page" value="phuckhao">
            <label>Kỳ tuyển sinh
                <select name="ky">
                    <?php foreach ($dsKy as $k) { ?>
                        <option value="<?php echo esc($k['maKyTuyenSinh']); ?>" <?php if ($ky == $k['maKyTuyenSinh']) echo 'selected'; ?>>
                            <?php echo esc($k['tenKyTuyenSinh']); ?>
                        </option>
                    <?php } ?>
                </select>
            </label>
            <label>Môn thi
                <select name="mon">
                    <option value="">Tất cả môn thi</option>
                    <?php $ms = $p->getMonThi(); ?>
                    <?php while ($m = $ms->fetch_assoc()) { ?>
                        <option value="<?php echo esc($m['maMonThi']); ?>" <?php if ($mon === $m['maMonThi']) echo 'selected'; ?>>
                            <?php echo esc($m['tenMonThi']); ?>
                        </option>
                    <?php } ?>
                </select>
            </label>
            <label>Trạng thái
                <select name="tt">
                    <option value="">Tất cả trạng thái</option>
                    <?php foreach ($dsTrangThai as $t) { ?>
                        <option value="<?php echo esc($t); ?>" <?php if ($tt === $t) echo 'selected'; ?>>
                            <?php echo esc(trangThaiPK($t)); ?>
                        </option>
                    <?php } ?>
                </select>
            </label>
            <button type="submit">Tra cứu</button>
            <a class="btn secondary" href="?page=phuckhao&amp;ky=<?php echo urlencode($ky); ?>">Đặt lại</a>
        </form>
        <?php $kq = $p->getAllPK($ns, $ky, $mon, $tt); ?>
        <p>Số yêu cầu hiển thị: <b><?php echo $kq->num_rows; ?></b></p>
        <div class="scroll">
            <table>
                <thead>
                    <tr>
                        <th>Mã yêu cầu</th>
                        <th>Môn thi</th>
                        <th>Mã phách</th>
                        <th>Điểm công bố</th>
                        <th>Ngày yêu cầu</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <?php if (!$kq->num_rows) { ?>
                        <tr>
                            <td colspan="7">Không có yêu cầu phúc khảo phù hợp.</td>
                        </tr>
                    <?php } ?>
                    <?php while ($d = $kq->fetch_assoc()) { ?>
                        <tr>
                            <td><?php echo esc($d['maYeuCau']); ?></td>
                            <td><?php echo esc($d['tenMonThi']); ?></td>
                            <td><?php echo esc($d['maPhach']); ?></td>
                            <td><?php echo esc($d['diemCongBo']); ?></td>
                            <td><?php echo esc(date('d/m/Y - H:i', strtotime($d['ngayYeuCau']))); ?></td>
                            <td><?php echo esc(trangThaiPK($d['trangThai'])); ?></td>
                            <td>
                                <a class="action-btn" href="<?php echo esc($ve . '&id=' . urlencode($d['maYeuCau'])); ?>">
                                    Xem chi tiết
                                </a>
                            </td>
                        </tr>
                    <?php } ?>
                </tbody>
            </table>
        </div>
    </section>
<?php } ?>
