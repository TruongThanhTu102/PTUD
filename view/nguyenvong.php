<?php
// UC05 – Nguyện vọng tạm nằm trong phiên cho đến khi thí sinh xác nhận.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once 'controller/cNguyenVong.php';
$p = new clsCNguyenVong();
$maThiSinh = ($_SESSION['maThiSinh'] ?? '');
$dsKy = dsKy($maThiSinh);
$ky = chonKy($dsKy);
$hoso = $ky === '' ? null : $p->getHoSo($maThiSinh, $ky)->fetch_assoc();
$url = '?page=nguyenvong&ky=' . urlencode($ky);
$urlSua = $url . '&mode=edit&nv=';
?>
<div class="uc05">
    <h1>Đăng ký nguyện vọng</h1>
    <?php if ($dsKy->num_rows) kyChon('nguyenvong', $ky, $dsKy); ?>
    <?php if (!$hoso) { ?>
        <section class="panel"><p>Chưa có hồ sơ tuyển sinh hợp lệ để đăng ký nguyện vọng.</p></section>
    <?php } else {
        $maHoSo = $hoso['maHoSo'];
        $toiDa = clsMNguyenVong::TOI_DA_NGUYEN_VONG;
        $daLuu = $p->getAllNV($maHoSo)->fetch_all(MYSQLI_ASSOC);
        $maDaLuu = array_column($daLuu, 'maTruong', 'thuTuNguyenVong');
        $trangThai = $hoso['trangThaiDuThi'];
        $boSung = $trangThai === 'Dự thi';
        $daGhiNhan = $trangThai !== 'Chưa đăng ký' || $daLuu;
        $dangMo = (bool)$hoso['dangMoDangKy'];
        $daChot = in_array('Đã chốt', array_column($daLuu, 'trangThai'), true);
        $duocThem = $dangMo && !$daChot && (!$daGhiNhan || ($boSung && count($daLuu) < $toiDa));
        $duocSua = $dangMo && !$daChot && $boSung && $daLuu;
        $maDangSua = $_GET['nv'] ?? '';
        $dangSua = $duocSua && ($_GET['mode'] ?? '') === 'edit'
            && in_array($maDangSua, array_column($daLuu, 'maNguyenVong'), true);
        $giaTriSua = null;
        $truong = array_column($p->getTruong($ky)->fetch_all(MYSQLI_ASSOC), null, 'maTruong');
        $duThao = $_SESSION['duThaoNguyenVong'][$maHoSo] ?? ['luaChon' => '', 'danhSach' => []];
        if ($boSung) $duThao['luaChon'] = 'Dự thi';
        $msg = '';
        $error = '';
        $truongChon = '';
        $thuTuChon = '';
        $act = $_POST['nvAction'] ?? '';

        if ($act !== '') {
            try {
                kiemTraPost();
                if (($_GET['ky'] ?? '') !== $ky || !$dangMo) {
                    throw new Exception('Không trong thời gian đăng ký nguyện vọng.');
                }
                $duocThaoTac = match ($act) {
                    'saveEdit' => $dangSua,
                    'deleteSaved' => $duocSua,
                    default => $duocThem,
                };
                if (!$duocThaoTac) {
                    if ($daChot) throw new Exception('Nguyện vọng đã chốt.');
                    if ($act === 'saveEdit') throw new Exception('Không có nguyện vọng được phép sửa.');
                    if ($act === 'deleteSaved') throw new Exception('Không có nguyện vọng được phép xóa.');
                    if (count($daLuu) >= $toiDa) throw new Exception('Bạn đã đăng ký đủ 3 nguyện vọng.');
                    throw new Exception('Lựa chọn dự thi đã được ghi nhận.');
                }
                switch ($act) {
                    case 'saveEdit':
                        $giaTriSua = is_string($_POST['school'] ?? null) ? trim($_POST['school']) : '';
                        if (in_array(strtoupper($giaTriSua), array_map('strtoupper', $duThao['danhSach']), true)) {
                            throw new Exception('Trường đã có trong nguyện vọng chờ xác nhận. Vui lòng chọn trường khác hoặc bỏ nguyện vọng đang chờ.');
                        }
                        $p->save('nguyenvong', ['act' => 'edit', 'id' => $maDangSua, 'school' => $giaTriSua], $ky);
                        $msg = 'Cập nhật nguyện vọng thành công.';
                        $dangSua = false;
                        break;
                    case 'deleteSaved':
                        $p->save('nguyenvong', ['act' => 'delete', 'id' => $_POST['id'] ?? ''], $ky);
                        $msg = 'Đã xóa nguyện vọng.';
                        $dangSua = false;
                        break;
                    case 'chooseExam':
                    case 'chooseNoExam':
                        if ($daGhiNhan) throw new Exception('Lựa chọn dự thi đã được ghi nhận.');
                        $duThao['luaChon'] = $act === 'chooseExam' ? 'Dự thi' : 'Không dự thi';
                        break;
                    case 'add':
                        if ($duThao['luaChon'] !== 'Dự thi') throw new Exception('Chọn Dự thi để thêm nguyện vọng.');
                        $truongChon = is_string($_POST['school'] ?? null) ? $_POST['school'] : '';
                        $thuTuChon = is_string($_POST['priority'] ?? null) ? $_POST['priority'] : '';
                        if (!isset($truong[$truongChon])) throw new Exception('Chọn trường THPT đang nhận nguyện vọng.');
                        $danhSach = clsMNguyenVong::themNguyenVong($maDaLuu + $duThao['danhSach'], $truongChon, $thuTuChon);
                        $duThao['danhSach'] = array_diff_key($danhSach, $maDaLuu);
                        $truongChon = $thuTuChon = '';
                        break;
                    case 'remove':
                        $thuTu = filter_var($_POST['priority'] ?? null, FILTER_VALIDATE_INT);
                        if ($duThao['luaChon'] !== 'Dự thi' || !isset($duThao['danhSach'][$thuTu])) {
                            throw new Exception('Không tìm thấy nguyện vọng cần bỏ.');
                        }
                        unset($duThao['danhSach'][$thuTu]);
                        break;
                    case 'confirm':
                    case 'confirmNoExam':
                        $luaChon = $act === 'confirm' ? 'Dự thi' : 'Không dự thi';
                        if ($duThao['luaChon'] !== $luaChon) throw new Exception('Xác nhận đúng lựa chọn dự thi.');
                        $p->save('nguyenvong', ['choice' => $luaChon, 'nguyenVong' => $duThao['danhSach']], $ky);
                        $msg = $boSung ? 'Bổ sung nguyện vọng thành công.' :
                            ($act === 'confirm' ? 'Đăng ký nguyện vọng thành công.' : 'Đã ghi nhận lựa chọn Không dự thi.');
                        $trangThai = $luaChon;
                        break;
                    default:
                        throw new Exception('Thao tác không hợp lệ.');
                }
                if ($act !== 'saveEdit' && $act !== 'deleteSaved') {
                    if ($msg !== '') {
                        unset($_SESSION['duThaoNguyenVong'][$maHoSo]);
                        $duThao = ['luaChon' => $trangThai, 'danhSach' => []];
                    } else {
                        $_SESSION['duThaoNguyenVong'][$maHoSo] = $duThao;
                    }
                }
            } catch (Throwable $e) {
                if ($e instanceof mysqli_sql_exception || !($e instanceof Exception)) {
                    error_log($e->getMessage());
                    $error = 'Đăng ký nguyện vọng không thành công. Vui lòng thử lại.';
                } else {
                    $error = $e->getMessage();
                }
            }
        }

        if ($msg !== '') {
            $daLuu = $p->getAllNV($maHoSo)->fetch_all(MYSQLI_ASSOC);
            if ($act === 'deleteSaved') {
                $hoso = $p->getHoSo($maThiSinh, $ky)->fetch_assoc();
                $trangThai = $hoso['trangThaiDuThi'];
                $duThaoConLai = [];
                $thuTu = count($daLuu) + 1;
                ksort($duThao['danhSach'], SORT_NUMERIC);
                $maTruongDaLuu = array_column($daLuu, 'maTruong');
                foreach ($duThao['danhSach'] as $maTruong) {
                    if ($thuTu <= $toiDa && !in_array($maTruong, $maTruongDaLuu, true)) {
                        $duThaoConLai[$thuTu++] = $maTruong;
                    }
                }
                $duThao = ['luaChon' => $daLuu || $duThaoConLai ? 'Dự thi' : '', 'danhSach' => $duThaoConLai];
                $_SESSION['duThaoNguyenVong'][$maHoSo] = $duThao;
            }
            $daGhiNhan = $trangThai !== 'Chưa đăng ký' || $daLuu;
            $boSung = $trangThai === 'Dự thi';
            $dangMo = (bool)$hoso['dangMoDangKy'];
            $daChot = in_array('Đã chốt', array_column($daLuu, 'trangThai'), true);
            $duocThem = $dangMo && !$daChot && (!$daGhiNhan || ($boSung && count($daLuu) < $toiDa));
            $duocSua = $dangMo && !$daChot && $boSung && $daLuu;
        }
        $nguyenVongTam = $duThao['luaChon'] === 'Dự thi' ? $duThao['danhSach'] : [];
        $bang = [];
        foreach ($daLuu as $nv) {
            $bang[] = ['thuTu' => (int)$nv['thuTuNguyenVong'], 'maTruong' => $nv['maTruong'], 'tenTruong' => $nv['tenTruong'],
                'maNguyenVong' => $nv['maNguyenVong'], 'trangThai' => $nv['trangThai'], 'tam' => false];
        }
        foreach ($nguyenVongTam as $thuTu => $ma) {
            $bang[] = ['thuTu' => $thuTu, 'maTruong' => $ma, 'tenTruong' => $truong[$ma]['tenTruong'] ?? $ma,
                'trangThai' => isset($truong[$ma]) ? 'Chờ xác nhận' : 'Hiện không nhận nguyện vọng', 'tam' => true];
        }
        usort($bang, fn($a, $b) => $a['thuTu'] <=> $b['thuTu']);
        $coNguyenVongTam = $duocThem && $nguyenVongTam;
        $coThaoTac = $duocSua || $coNguyenVongTam;
        $viTriTrong = array_diff(range(1, $toiDa), array_column($bang, 'thuTu'));
        $truongConLai = array_diff_key($truong, array_fill_keys(array_column($bang, 'maTruong'), true));
        $hienFormThem = $duocThem && $duThao['luaChon'] === 'Dự thi' && count($bang) < $toiDa && $viTriTrong;
        if ($boSung && $thuTuChon === '' && count($viTriTrong) === 1) $thuTuChon = (string)reset($viTriTrong);
        ?>
        <?php if ($msg !== '') { ?><div class="alert success" role="status"><?php echo esc($msg); ?></div><?php } ?>
        <?php if ($error !== '') { ?><div class="alert error" role="alert"><?php echo esc($error); ?></div><?php } ?>
        <section class="panel nv-registration">
            <div class="list-head">
                <h2><?php echo $daGhiNhan || $bang ? 'Nguyện vọng của bạn' : 'Lựa chọn dự thi'; ?></h2>
                <?php if ($boSung) { ?>
                    <span class="nv-count"><?php echo count($daLuu) . '/' . $toiDa; ?> đã đăng ký</span>
                <?php } ?>
            </div>
            <div class="nv-meta">
                <?php if ($daGhiNhan) { ?><span>Trạng thái <strong><?php echo esc($trangThai); ?></strong></span><?php } ?>
                <span>Thời gian đăng ký
                    <?php echo esc(date('H:i d/m/Y', strtotime($hoso['ngayBatDauDangKy']))); ?> đến
                    <?php echo esc(date('H:i d/m/Y', strtotime($hoso['ngayKetThucDangKy']))); ?>
                </span>
            </div>
            <?php if ($daChot) { ?>
                <p>Danh sách nguyện vọng đã chốt.</p>
            <?php } elseif (!$dangMo && (!$daGhiNhan || $boSung)) { ?>
                <p>Hiện không trong thời gian đăng ký nguyện vọng.</p>
            <?php } elseif ($duocThem && !$daGhiNhan) { ?>
                <form method="post" action="<?php echo esc($url); ?>" class="nv-buttons">
                    <?php token(); ?>
                    <button type="submit" class="<?php if ($duThao['luaChon'] !== 'Dự thi') echo 'secondary'; ?>" name="nvAction" value="chooseExam" aria-pressed="<?php echo $duThao['luaChon'] === 'Dự thi' ? 'true' : 'false'; ?>">Dự thi</button>
                    <button type="submit" class="<?php if ($duThao['luaChon'] !== 'Không dự thi') echo 'secondary'; ?>" name="nvAction" value="chooseNoExam" aria-pressed="<?php echo $duThao['luaChon'] === 'Không dự thi' ? 'true' : 'false'; ?>">Không dự thi</button>
                </form>
            <?php } ?>

            <?php if ($duocThem && !$daGhiNhan && $duThao['luaChon'] === 'Không dự thi') { ?>
                <div class="nv-section">
                    <h3>Xác nhận không dự thi</h3>
                    <p>Hệ thống sẽ ghi nhận lựa chọn Không dự thi cho kỳ này.</p>
                    <form method="post" action="<?php echo esc($url); ?>">
                        <?php token(); ?>
                        <button type="submit" name="nvAction" value="confirmNoExam">Xác nhận không dự thi</button>
                    </form>
                </div>
            <?php } ?>

            <?php if ($bang) { ?>
                <div class="tablewrap nv-wishes">
                    <table>
                        <thead><tr><th>Ưu tiên</th><th>Trường THPT</th><th>Trạng thái</th><?php if ($coThaoTac) { ?><th>Thao tác</th><?php } ?></tr></thead>
                        <tbody>
                        <?php foreach ($bang as $nv) {
                            $dangSuaDong = $dangSua && !$nv['tam'] && $nv['maNguyenVong'] === $maDangSua;
                            ?>
                            <tr>
                                <td><?php echo esc($nv['thuTu']); ?></td>
                                <td>
                                    <?php if ($dangSuaDong) {
                                        $daChon = $giaTriSua ?? $nv['maTruong'];
                                        ?>
                                        <select id="sua-nv-<?php echo esc($nv['maNguyenVong']); ?>" class="nv-edit-school" name="school" form="nv-edit-form"
                                            aria-label="<?php echo esc('Trường THPT cho nguyện vọng ' . $nv['thuTu']); ?>" <?php if ($giaTriSua === null) echo 'autofocus'; ?> required>
                                            <option value="<?php echo esc($nv['maTruong']); ?>" <?php if ($daChon === $nv['maTruong']) echo 'selected'; ?>>
                                                <?php echo esc($nv['tenTruong'] . ' (' . $nv['maTruong'] . ')'); ?>
                                            </option>
                                            <?php foreach ($truongConLai as $ma => $t) { ?>
                                                <option value="<?php echo esc($ma); ?>" <?php if ($daChon === $ma) echo 'selected'; ?>>
                                                    <?php echo esc($t['tenTruong'] . ' (' . $ma . ')'); ?>
                                                </option>
                                            <?php } ?>
                                        </select>
                                    <?php } else { ?>
                                        <?php echo esc($nv['tenTruong']); ?>
                                    <?php } ?>
                                </td>
                                <td>
                                    <span class="<?php echo $nv['tam'] ? 'nv-pending' : 'nv-saved'; ?>"><?php echo esc($nv['trangThai']); ?></span>
                                </td>
                                <?php if ($coThaoTac) { ?>
                                    <td>
                                        <?php if ($dangSuaDong) { ?>
                                            <form id="nv-edit-form" class="record-actions" method="post" action="<?php echo esc($urlSua . urlencode($maDangSua)); ?>">
                                                <?php token(); ?>
                                                <button class="action-btn" type="submit" name="nvAction" value="saveEdit">Lưu thay đổi</button>
                                                <a class="action-btn" href="<?php echo esc($url); ?>">Hủy</a>
                                            </form>
                                        <?php } elseif ($nv['tam'] && $coNguyenVongTam) { ?>
                                            <form method="post" action="<?php echo esc($url); ?>">
                                                <?php token(); ?>
                                                <input type="hidden" name="priority" value="<?php echo esc($nv['thuTu']); ?>">
                                                <button class="action-btn action-delete" type="submit" name="nvAction" value="remove"
                                                    aria-label="<?php echo esc('Xóa nguyện vọng tạm ' . $nv['thuTu']); ?>">Xóa</button>
                                            </form>
                                        <?php } elseif (!$nv['tam'] && $duocSua) { ?>
                                            <div class="record-actions">
                                                <a class="action-btn" href="<?php echo esc($urlSua . urlencode($nv['maNguyenVong']) . '#sua-nv-' . rawurlencode($nv['maNguyenVong'])); ?>"
                                                    aria-label="<?php echo esc('Sửa nguyện vọng ' . $nv['thuTu']); ?>">Sửa</a>
                                                <form method="post" action="<?php echo esc($url); ?>" onsubmit="return confirm('Xóa nguyện vọng này?')">
                                                    <?php token(); ?>
                                                    <input type="hidden" name="id" value="<?php echo esc($nv['maNguyenVong']); ?>">
                                                    <button class="action-btn action-delete" type="submit" name="nvAction" value="deleteSaved"
                                                        aria-label="<?php echo esc('Xóa nguyện vọng ' . $nv['thuTu']); ?>">Xóa</button>
                                                </form>
                                            </div>
                                        <?php } ?>
                                    </td>
                                <?php } ?>
                            </tr>
                        <?php } ?>
                        </tbody>
                    </table>
                </div>
            <?php } ?>

            <?php if (!$dangSua && $hienFormThem) { ?>
                <div class="nv-section">
                    <h3>Thêm nguyện vọng</h3>
                    <?php if (!$truongConLai) { ?>
                        <p class="muted"><?php echo $truong ? 'Không còn trường nào có thể thêm.' : 'Chưa có trường THPT nhận nguyện vọng trong kỳ này.'; ?></p>
                    <?php } else { ?>
                        <form method="post" action="<?php echo esc($url); ?>" class="nv-entry">
                            <?php token(); ?>
                            <label>Trường THPT
                                <select name="school" id="nv-truong" required>
                                    <option value="">Chọn trường THPT</option>
                                    <?php foreach ($truongConLai as $ma => $t) { ?>
                                        <option value="<?php echo esc($ma); ?>" data-name="<?php echo esc($t['tenTruong']); ?>"
                                            data-address="<?php echo esc($t['diaChi']); ?>" data-capacity="<?php echo esc($t['soLuongChiTieu']); ?>"
                                            <?php if ($truongChon === $ma) echo 'selected'; ?>>
                                            <?php echo esc($t['tenTruong'] . ' (' . $ma . ')'); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                            <label>Thứ tự ưu tiên
                                <select name="priority" required>
                                    <option value="">Chọn thứ tự</option>
                                    <?php foreach ($viTriTrong as $thuTu) { ?>
                                        <option value="<?php echo $thuTu; ?>" <?php if ($thuTuChon === (string)$thuTu) echo 'selected'; ?>><?php echo $thuTu; ?></option>
                                    <?php } ?>
                                </select>
                            </label>
                            <button type="submit" name="nvAction" value="add" class="<?php if ($coNguyenVongTam) echo 'secondary'; ?>">Thêm nguyện vọng</button>
                            <div id="nv-thong-tin-truong" class="nv-school-info" aria-live="polite" hidden>
                                <strong id="nv-ten-truong"></strong>
                                <span id="nv-dia-chi"></span>
                                <span>Chỉ tiêu <b id="nv-chi-tieu"></b></span>
                            </div>
                        </form>
                        <script>
                            (() => {
                                const truong = document.getElementById('nv-truong');
                                const thongTin = document.getElementById('nv-thong-tin-truong');
                                const hienThongTin = () => {
                                    const luaChon = truong.selectedOptions[0];
                                    thongTin.hidden = !luaChon?.value;
                                    if (!thongTin.hidden) {
                                        document.getElementById('nv-ten-truong').textContent = luaChon.dataset.name;
                                        document.getElementById('nv-dia-chi').textContent = luaChon.dataset.address;
                                        document.getElementById('nv-chi-tieu').textContent = luaChon.dataset.capacity;
                                    }
                                };
                                truong.addEventListener('change', hienThongTin);
                                hienThongTin();
                            })();
                        </script>
                    <?php } ?>
                </div>
            <?php } ?>

            <?php if (!$dangSua && $coNguyenVongTam) { ?>
                <form method="post" action="<?php echo esc($url); ?>" class="nv-confirm">
                    <?php token(); ?>
                    <button type="submit" name="nvAction" value="confirm"><?php echo $boSung ? 'Xác nhận bổ sung' : 'Xác nhận đăng ký'; ?></button>
                </form>
            <?php } ?>
        </section>
    <?php } ?>
</div>
