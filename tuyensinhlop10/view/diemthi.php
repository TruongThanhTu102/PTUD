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
$importKey = 'import_diemthi';
$importMessage = '';
$importResult = null;
$importRows = null;
try {
    if (isset($_POST['previewImportDiemThi'])) {
        kiemTraPost();
        if ($ky === '' || ($_GET['ky'] ?? '') !== $ky) throw new Exception('Chọn kỳ tuyển sinh trước khi nhập file.');
        unset($_SESSION[$importKey]);
        $file = $_FILES['file'] ?? [];
        $_SESSION[$importKey] = [
            'ky' => $ky,
            'rows' => $p->readCSV($file),
            'name' => basename($file['name']),
            'version' => bin2hex(random_bytes(16)),
        ];
        $importMessage = 'Đã đọc file. Kiểm tra dữ liệu trước khi xác nhận lưu.';
    } elseif (isset($_POST['confirmImportDiemThi']) || isset($_POST['cancelImportDiemThi'])) {
        kiemTraPost();
        $draft = $_SESSION[$importKey] ?? null;
        if (!$draft || ($draft['ky'] ?? null) !== $ky ||
            !is_string($draft['version'] ?? null) ||
            !is_string($_POST['importVersion'] ?? null) ||
            !hash_equals($draft['version'], $_POST['importVersion'])) {
            throw new Exception('Bảng xem trước đã hết hiệu lực. Vui lòng tải lại file.');
        }
        if (isset($_POST['cancelImportDiemThi'])) {
            unset($_SESSION[$importKey]);
            $importMessage = 'Đã hủy nhập CSV.';
        } else {
            $importResult = $p->processCSV($ky, $draft['rows'], false);
            unset($_SESSION[$importKey]);
            $importRows = $draft['rows'];
            $importMessage = 'Đã lưu ' . $importResult[0] . ' điểm thi. ' .
                (count($importRows) - $importResult[0]) . ' dòng cần chỉnh sửa.';
        }
    }
} catch (Throwable $e) {
    error_log($e->getMessage());
    $importMessage = $e instanceof mysqli_sql_exception
        ? 'Không thể xử lý file. Vui lòng kiểm tra dữ liệu và thử lại.'
        : $e->getMessage();
}
$importDraft = $_SESSION[$importKey] ?? null;
if (!is_array($importDraft) || ($importDraft['ky'] ?? null) !== $ky) {
    $importDraft = null;
}
$entryMode = '';
if (is_string($_POST['entryMode'] ?? null) && in_array($_POST['entryMode'], ['single', 'multiple'], true)) {
    $entryMode = $_POST['entryMode'];
} elseif ($importDraft) {
    $entryMode = 'multiple';
}
$idDiemThi = is_string($_GET['diem'] ?? null) ? $_GET['diem'] : '';
$keyword = is_string($_GET['q'] ?? null) ? trim($_GET['q']) : '';
$urlDiemThi = '?page=diemthi&ky=' . urlencode($ky) . ($keyword !== '' ? '&q=' . urlencode($keyword) : '');
$cacDiemThi = $p->getAllDiemThi($ky)->fetch_all(MYSQLI_ASSOC);
$diemThiChiTiet = array_column($cacDiemThi, null, 'maDiemThi')[$idDiemThi] ?? null;
$suaDiem = $diemThiChiTiet && ($_GET['mode'] ?? '') === 'edit';
if ($suaDiem) $entryMode = 'single';
if ($soSaveSucceeded && ($_POST['entryMode'] ?? '') === 'single') {
    $entryMode = '';
    $suaDiem = false;
}
$posted = !$soSaveSucceeded && isset($_POST['entryMode']) ? array_filter($_POST, 'is_string') : [];
$maDiem = $diemThiChiTiet['maDiemThi'] ?? ($posted['id'] ?? '');
$maTruong = $posted['school'] ?? ($diemThiChiTiet['maTruong'] ?? '');
$soPhong = $posted['rooms'] ?? ($diemThiChiTiet['soPhongThi'] ?? 1);
?>
<?php moHopThoai('diemThiEntryOptions', $suaDiem ? 'Cập nhật điểm thi' : 'Quản lý điểm thi', $urlDiemThi, $entryMode !== '', true); ?>
    <?php if ($entryMode === 'single' && $soSaveError !== '') tb($soSaveError); ?>
    <form method="POST" enctype="multipart/form-data" action="<?php echo esc($suaDiem ? $urlDiemThi . '&diem=' . urlencode($idDiemThi) . '&mode=edit' : $urlDiemThi); ?>">
        <?php token(); ?>
        <input type="hidden" name="entryMode" id="diemthiEntryMode" value="<?php echo esc($entryMode); ?>">
        <div class="tools" <?php if ($suaDiem) echo 'hidden'; ?>>
            <button type="button" class="<?php echo $entryMode === 'single' ? '' : 'secondary'; ?>" data-entry-mode="single" aria-pressed="<?php echo $entryMode === 'single' ? 'true' : 'false'; ?>">Thêm một điểm thi</button>
            <button type="button" class="<?php echo $entryMode === 'multiple' ? '' : 'secondary'; ?>" data-entry-mode="multiple" aria-pressed="<?php echo $entryMode === 'multiple' ? 'true' : 'false'; ?>">Thêm nhiều điểm thi</button>
        </div>
        <fieldset id="singleEntryFields" <?php if ($entryMode !== 'single') echo 'hidden disabled'; ?>>
            <legend>Thông tin điểm thi</legend>
            <input type="hidden" name="act" value="<?php echo $suaDiem ? 'update' : 'create'; ?>">
            <label>Mã điểm thi
                <input type="text" name="id" value="<?php echo esc($maDiem); ?>" maxlength="20" required<?php if ($suaDiem) echo ' readonly'; ?>>
            </label>
            <label>Trường THPT
                <select name="school" id="school-for-exam" required>
                    <option value="">Chọn trường THPT</option>
                    <?php
                    $dsChon = $p->getTruongTHPT();
                    while ($chon = mysqli_fetch_assoc($dsChon)) {
                    ?>
                        <option value="<?php echo esc($chon['maTruong']); ?>" data-address="<?php echo esc($chon['diaChi']); ?>"<?php if ($maTruong === $chon['maTruong']) echo ' selected'; ?>>
                            <?php echo esc($chon['tenTruong']); ?> (<?php echo esc($chon['maTruong']); ?>)
                        </option>
                    <?php } ?>
                </select>
            </label>
            <p id="exam-school-address" class="muted"></p>
            <label>Số phòng cần tạo
                <input type="number" name="rooms" value="<?php echo esc($soPhong); ?>" min="1" max="20" step="1" required>
            </label>
            <button type="submit" name="save" value="1"><?php echo $suaDiem ? 'Lưu thay đổi' : 'Thêm điểm thi'; ?></button>
            <?php if ($suaDiem) { ?><a class="btn secondary" href="<?php echo esc($urlDiemThi); ?>">Quay lại</a><?php } ?>
        </fieldset>
        <fieldset id="multipleEntryFields" <?php if ($entryMode !== 'multiple') echo 'hidden disabled'; ?>>
            <legend>Nhập nhanh từ file CSV</legend>
            <p><a href="mau/diemthi_mau.csv" download>Tải mẫu CSV</a></p>
            <div class="upload">
                <input type="file" name="file" accept=".csv,text/csv" required <?php if ($ky === '') echo 'disabled'; ?>>
                <button type="submit" name="previewImportDiemThi" value="1" <?php if ($ky === '') echo 'disabled'; ?>>Tải lên và kiểm tra</button>
            </div>
        </fieldset>
    </form>
    <?php if ($importMessage !== '') tb($importMessage); ?>
    <?php if (($importDraft || $importRows) && $entryMode === 'multiple') {
        $importRows = $importRows ?? $importDraft['rows'];
        [$soHopLe, $importChecks] = $importResult ?? $p->processCSV($ky, $importRows, true);
        ?>
        <h3><?php echo $importDraft ? 'Xem trước dữ liệu' : 'Kết quả nhập'; ?></h3>
        <div class="tablewrap">
            <table>
                <thead><tr><th>Dòng</th><th>Mã điểm thi</th><th>Mã trường THPT</th><th>Số phòng</th><th>Kiểm tra</th></tr></thead>
                <tbody>
                    <?php foreach ($importRows as $index => $row) { ?>
                        <tr>
                            <td><?php echo $index + 2; ?></td>
                            <?php foreach ($row as $value) { ?><td><?php echo esc($value); ?></td><?php } ?>
                            <td><?php echo esc($importChecks[$index] ?? 'Không hợp lệ'); ?></td>
                        </tr>
                    <?php } ?>
                </tbody>
            </table>
        </div>
        <?php if ($importDraft) { ?><form class="tools" method="POST">
            <?php token(); ?>
            <input type="hidden" name="entryMode" value="multiple">
            <input type="hidden" name="importVersion" value="<?php echo esc($importDraft['version']); ?>">
            <button type="submit" name="confirmImportDiemThi" value="1" <?php if (!$soHopLe) echo 'disabled'; ?>>Lưu các dòng hợp lệ</button>
            <button type="submit" name="cancelImportDiemThi" value="1" class="secondary">Hủy</button>
        </form><?php } ?>
    <?php } ?>
</dialog>
<?php if ($idDiemThi !== '' && !$suaDiem) { ?>
    <section class="panel" id="chi-tiet-diem-thi">
        <h2>Chi tiết điểm thi</h2>
        <?php if ($diemThiChiTiet) { ?>
            <ul class="workflow-meta">
                <li><strong><?php echo esc($diemThiChiTiet['tenDiemThi']); ?></strong></li>
                <li><?php echo esc($diemThiChiTiet['diaChi']); ?></li>
                <li><?php echo esc($diemThiChiTiet['soPhongThi']); ?> phòng</li>
                <li><?php echo esc($diemThiChiTiet['trangThai']); ?></li>
            </ul>
        <?php } else { tb('Không tìm thấy điểm thi trong kỳ đã chọn.'); } ?>
    </section>
<?php } ?>
<div class="panel tablewrap">
    <div class="list-head">
        <h2>Danh sách điểm thi</h2>
        <div class="grading-header-actions">
        <button type="button" class="secondary" data-open-dialog="diemThiEntryOptions" data-mode="multiple" aria-haspopup="dialog"<?php if ($ky === '') echo ' disabled'; ?>>Nhập nhanh</button>
        <button type="button" data-open-dialog="diemThiEntryOptions" data-mode="single" aria-haspopup="dialog"<?php if ($ky === '') echo ' disabled'; ?>>Thêm điểm thi</button>
        </div>
    </div>
    <form class="filter" method="get">
        <input type="hidden" name="page" value="diemthi"><input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
        <label>Tìm điểm thi <input name="q" value="<?php echo esc($keyword); ?>" placeholder="Mã, tên hoặc trường THPT"></label>
        <button>Tìm kiếm</button>
        <a class="btn secondary" href="<?php echo esc('?page=diemthi&ky=' . urlencode($ky)); ?>">Đặt lại</a>
    </form>
    <?php $kqBang = array_filter($cacDiemThi, static function ($d) use ($keyword) {
        if ($keyword === '') return true;
        $text = $d['maDiemThi'] . ' ' . $d['maTruong'] . ' ' . $d['tenDiemThi'];
        return (function_exists('mb_stripos') ? mb_stripos($text, $keyword, 0, 'UTF-8') : stripos($text, $keyword)) !== false;
    }); ?>
    <table>
        <tr>
            <th>Mã điểm</th>
            <th>Tên</th>
            <th>Địa chỉ</th>
            <th>Số phòng</th>
            <th>Thao tác</th>
        </tr>
        <?php if (!$kqBang) { ?>
            <tr>
<td colspan="5" class="muted">Không tìm thấy điểm thi.</td>
</tr>
        <?php } foreach ($kqBang as $dong) {
            $urlDiem = $urlDiemThi . '&diem=' . urlencode($dong['maDiemThi']); ?>
            <tr>
                <td><?php echo esc($dong['maDiemThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenDiemThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['diaChi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['soPhongThi'] ?? "—"); ?></td>
                <td><div class="record-actions"><a class="action-btn" href="<?php echo esc($urlDiem . '#chi-tiet-diem-thi'); ?>">Xem</a>
                    <a class="action-btn" href="<?php echo esc($urlDiem . '&mode=edit'); ?>" aria-haspopup="dialog">Sửa</a></div></td>
            </tr>
        <?php } ?>
    </table>
</div>

<div class="panel tablewrap">
    <h2>Phòng thi tự tạo theo điểm thi</h2>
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
                <td>
                    <form method="POST" class="inline">
                        <?php token(); ?>
                        <input type="hidden" name="act" value="capacity">
                        <input type="hidden" name="id" value="<?php echo esc($dong['maPhongThi']); ?>">
                        <input type="number" name="capacity" value="<?php echo esc($dong['sucChua']); ?>" min="1" max="24" step="1" required aria-label="Sức chứa phòng <?php echo esc($dong['tenPhongThi']); ?>">
                        <button type="submit" name="save" value="1">Lưu</button>
                    </form>
                </td>
            </tr>
        <?php } ?>
    </table>
</div>

<?php if ($ky !== '') {
    $hosoDuThi = $p->getHoSoDuThi($ky)->fetch_all(MYSQLI_ASSOC);
    $monThi = $p->getMonThi($ky)->fetch_all(MYSQLI_ASSOC);
    $phongThi = $p->getPhongThi($ky)->fetch_all(MYSQLI_ASSOC);
?>
<details class="panel portal-disclosure"<?php if (($_POST['act'] ?? '') === 'paper') echo ' open'; ?>>
    <summary>Lập bài thi và xếp phòng</summary>
    <?php if (!$hosoDuThi || !$monThi || !$phongThi) {
        tb('Cần có hồ sơ đăng ký dự thi, lịch thi và phòng thi để lập bài.');
    } else { ?>
        <form method="post" class="tools">
            <?php token(); ?><input type="hidden" name="act" value="paper">
            <label>Hồ sơ dự thi <select name="id" required>
                <option value="">Chọn hồ sơ</option>
                <?php foreach ($hosoDuThi as $h) { ?><option value="<?php echo esc($h['maHoSo']); ?>"><?php echo esc(maHoSoHienThi($h['soHoSo']) . ' · ' . $h['hoTen']); ?></option><?php } ?>
            </select></label>
            <label>Môn thi <select name="subject" required>
                <option value="">Chọn môn</option>
                <?php foreach ($monThi as $m) { ?><option value="<?php echo esc($m['maMonThi']); ?>"><?php echo esc($m['tenMonThi']); ?></option><?php } ?>
            </select></label>
            <label>Phòng thi <select name="room" required>
                <option value="">Chọn phòng</option>
                <?php foreach ($phongThi as $pThi) { ?><option value="<?php echo esc($pThi['maPhongThi']); ?>"><?php echo esc($pThi['tenPhongThi'] . ' · ' . $pThi['maDiemThi']); ?></option><?php } ?>
            </select></label>
            <button name="save" value="1">Lập bài thi</button>
        </form>
    <?php } ?>
</details>
<?php } ?>

<script>
    (function () {
        var openers = document.querySelectorAll('[data-open-dialog="diemThiEntryOptions"]');
        var mode = document.getElementById('diemthiEntryMode');
        var single = document.getElementById('singleEntryFields');
        var multiple = document.getElementById('multipleEntryFields');
        var choices = document.querySelectorAll('[data-entry-mode]');
        var school = document.getElementById('school-for-exam');
        var address = document.getElementById('exam-school-address');
        var hasKy = <?php echo $ky !== '' ? 'true' : 'false'; ?>;
        if (!mode || !single || !multiple) return;
        for (const trigger of openers) {
            trigger.addEventListener('click', () => {
                mode.value = trigger.dataset.mode;
                updateEntryMode();
            });
        }
        function updateEntryMode() {
            var isMultiple = mode.value === 'multiple';
            var isSingle = mode.value === 'single';
            single.hidden = !isSingle;
            single.disabled = !isSingle || !hasKy;
            multiple.hidden = !isMultiple;
            multiple.disabled = !isMultiple || !hasKy;
            for (var i = 0; i < choices.length; i++) {
                var selected = choices[i].getAttribute('data-entry-mode') === mode.value;
                choices[i].setAttribute('aria-pressed', selected ? 'true' : 'false');
                choices[i].className = selected ? '' : 'secondary';
            }
        }
        for (var i = 0; i < choices.length; i++) {
            choices[i].addEventListener('click', function () {
                mode.value = this.getAttribute('data-entry-mode');
                updateEntryMode();
            });
        }
        updateEntryMode();
        if (school && address) {
            var showAddress = function () {
                var option = school.options[school.selectedIndex];
                address.textContent = option ? option.dataset.address || '' : '';
            };
            school.addEventListener('change', showAddress);
            showAddress();
        }
    })();
</script>

</div>
