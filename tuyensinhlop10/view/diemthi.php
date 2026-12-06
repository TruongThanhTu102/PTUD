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
$importKey = 'import_diemthi_draft';
$importMessageKey = 'import_diemthi_message';
$importMessage = $_SESSION[$importMessageKey] ?? '';
unset($_SESSION[$importMessageKey]);
$importResult = null;
$importRows = null;
$importSaved = false;
try {
    if (isset($_POST['previewImportDiemThi'])) {
        kiemTraPost();
        if ($ky === '' || ($_GET['ky'] ?? '') !== $ky) throw new Exception('Chọn kỳ tuyển sinh trước khi nhập file.');
        $file = $_FILES['file'] ?? [];
        unset($_SESSION[$importKey]);
        $_SESSION[$importKey] = [
            'ky' => $ky,
            'rows' => $p->readCSV($file),
            'version' => bin2hex(random_bytes(16)),
        ];
        $importMessage = 'Đã tải file. Kiểm tra dữ liệu trước khi lưu.';
    } elseif (isset($_POST['confirmImportDiemThi']) || isset($_POST['cancelImportDiemThi'])) {
        kiemTraPost();
        $draft = $_SESSION[$importKey] ?? null;
        if (!$draft || ($draft['ky'] ?? null) !== $ky ||
            !is_string($draft['version'] ?? null) ||
            !is_string($_POST['importVersion'] ?? null) ||
            !hash_equals($draft['version'], $_POST['importVersion'])) {
            throw new Exception('Bảng kiểm tra đã hết hiệu lực. Vui lòng tải lại file.');
        }
        if (isset($_POST['cancelImportDiemThi'])) {
            unset($_SESSION[$importKey]);
            $importMessage = 'Đã hủy nhập file.';
        } else {
            $importRows = $draft['rows'];
            $importResult = $p->processCSV($ky, $importRows, false);
            unset($_SESSION[$importKey]);
            $failedCount = count($importRows) - $importResult[0];
            $importMessage = 'Đã lưu ' . $importResult[0] . ' điểm thi' .
                ($failedCount ? '; ' . $failedCount . ' dòng không thể lưu.' : '.');
            $_SESSION[$importMessageKey] = $importMessage;
            $importSaved = true;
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
if ($importSaved || isset($_POST['cancelImportDiemThi'])) {
    $entryMode = '';
} elseif (is_string($_POST['entryMode'] ?? null) && in_array($_POST['entryMode'], ['single', 'multiple'], true)) {
    $entryMode = $_POST['entryMode'];
} elseif ($importDraft) {
    $entryMode = 'multiple';
}
$idDiemThi = is_string($_GET['diem'] ?? null) ? $_GET['diem'] : '';
$keyword = is_string($_GET['q'] ?? null) ? trim($_GET['q']) : '';
$urlDiemThi = '?page=diemthi&ky=' . urlencode($ky) . ($keyword !== '' ? '&q=' . urlencode($keyword) : '');
$cacDiemThi = $p->getAllDiemThi($ky)->fetch_all(MYSQLI_ASSOC);
$cacPhongThi = $p->getPhongThi($ky)->fetch_all(MYSQLI_ASSOC);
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
        <?php if (!$suaDiem) { ?>
        <div class="tools">
            <button type="button" class="<?php echo $entryMode === 'single' ? '' : 'secondary'; ?>" data-entry-mode="single" aria-pressed="<?php echo $entryMode === 'single' ? 'true' : 'false'; ?>">Thêm 1 điểm thi</button>
            <button type="button" class="<?php echo $entryMode === 'multiple' ? '' : 'secondary'; ?>" data-entry-mode="multiple" aria-pressed="<?php echo $entryMode === 'multiple' ? 'true' : 'false'; ?>">Thêm nhiều điểm thi</button>
        </div>
        <?php } ?>
        <fieldset id="singleEntryFields" <?php if ($entryMode !== 'single' && !$suaDiem) echo 'hidden disabled'; ?>>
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
        <?php if (!$suaDiem) { ?>
        <fieldset id="multipleEntryFields" <?php if ($entryMode !== 'multiple') echo 'hidden disabled'; ?>>
            <legend>Nhập nhiều điểm thi từ file CSV</legend>
            <p><a href="mau/diemthi_mau.csv" download>Tải file mẫu CSV</a></p>
            <div class="upload">
                <input type="file" name="file" accept=".csv,text/csv" required <?php if ($ky === '') echo 'disabled'; ?>>
                <button type="submit" name="previewImportDiemThi" value="1" <?php if ($ky === '') echo 'disabled'; ?>>Tải file lên</button>
            </div>
        </fieldset>
        <?php } ?>
    </form>
    <?php if ($importMessage !== '' && !$importSaved) tb($importMessage); ?>
    <?php if ($importDraft && $entryMode === 'multiple') {
        $importRows = $importDraft['rows'];
        ?>
        <h3>Dữ liệu đã tải lên</h3>
        <div class="tablewrap">
            <table>
                <thead><tr><th>Dòng</th><th>Mã điểm thi</th><th>Mã trường THPT</th><th>Số phòng</th></tr></thead>
                <tbody>
                    <?php foreach ($importRows as $index => $row) { ?>
                        <tr>
                            <td><?php echo $index + 2; ?></td>
                            <?php foreach ($row as $value) { ?><td><?php echo esc($value); ?></td><?php } ?>
                        </tr>
                    <?php } ?>
                </tbody>
            </table>
        </div>
        <form class="tools" method="POST">
            <?php token(); ?>
            <input type="hidden" name="entryMode" value="multiple">
            <input type="hidden" name="importVersion" value="<?php echo esc($importDraft['version']); ?>">
            <button type="submit" name="confirmImportDiemThi" value="1">Lưu dữ liệu</button>
            <button type="submit" name="cancelImportDiemThi" value="1" class="secondary">Hủy</button>
        </form>
    <?php } ?>
</dialog>
<?php if ($importMessage !== '' && $entryMode === '') tb($importMessage); ?>
<?php foreach ($cacDiemThi as $dongChiTiet) {
    $dialogId = 'chi-tiet-' . $dongChiTiet['maDiemThi'];
    moHopThoai($dialogId, 'Chi tiết điểm thi', $urlDiemThi, false, true);
    $cacPhongCuaDiem = array_values(array_filter($cacPhongThi, static function ($phong) use ($dongChiTiet) {
        return ($phong['maDiemThi'] ?? '') === ($dongChiTiet['maDiemThi'] ?? '');
    }));
?>
    <div class="tablewrap">
        <table>
            <tbody>
                <tr><th>Mã điểm thi</th><td><?php echo esc($dongChiTiet['maDiemThi'] ?? '—'); ?></td></tr>
                <tr><th>Tên điểm thi</th><td><?php echo esc($dongChiTiet['tenDiemThi'] ?? '—'); ?></td></tr>
                <tr><th>Mã trường THPT</th><td><?php echo esc($dongChiTiet['maTruong'] ?? '—'); ?></td></tr>
                <tr><th>Địa chỉ</th><td><?php echo esc($dongChiTiet['diaChi'] ?: '—'); ?></td></tr>
                <tr><th>Số phòng thi</th><td><?php echo esc($dongChiTiet['soPhongThi'] ?? '—'); ?></td></tr>
                <tr><th>Trạng thái</th><td><?php echo esc($dongChiTiet['trangThai'] ?? '—'); ?></td></tr>
            </tbody>
        </table>
    </div>
    <h3>Danh sách phòng thi</h3>
    <div class="tablewrap">
        <table>
            <thead>
                <tr>
                    <th>Mã phòng</th>
                    <th>Tên phòng</th>
                    <th>Sức chứa</th>
                    <th>Số thí sinh đã xếp</th>
                </tr>
            </thead>
            <tbody>
                <?php if (!$cacPhongCuaDiem) { ?>
                    <tr><td colspan="4" class="muted">Điểm thi chưa có phòng thi.</td></tr>
                <?php } else {
                    foreach ($cacPhongCuaDiem as $phong) { ?>
                        <tr>
                            <td><?php echo esc($phong['maPhongThi'] ?? '—'); ?></td>
                            <td><?php echo esc($phong['tenPhongThi'] ?? '—'); ?></td>
                            <td>24 thí sinh</td>
                            <td><?php echo esc($phong['soLuongThiSinh'] ?? 0); ?></td>
                        </tr>
                    <?php }
                } ?>
            </tbody>
        </table>
    </div>
</dialog>
<?php } ?>
<div class="panel tablewrap">
    <div class="list-head">
        <h2>Danh sách điểm thi</h2>
        <div class="grading-header-actions">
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
                <td><div class="record-actions"><a class="action-btn" href="<?php echo esc($urlDiemThi); ?>" data-open-dialog="<?php echo esc('chi-tiet-' . $dong['maDiemThi']); ?>" aria-haspopup="dialog">Xem</a>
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
                <td>24 thí sinh</td>
            </tr>
        <?php } ?>
    </table>
</div>

<script>
    <?php if ($importSaved) { ?>
    window.location.replace(<?php echo json_encode($urlDiemThi); ?>);
    <?php } ?>
    (function () {
        var openers = document.querySelectorAll('[data-open-dialog="diemThiEntryOptions"]');
        var mode = document.getElementById('diemthiEntryMode');
        var single = document.getElementById('singleEntryFields');
        var multiple = document.getElementById('multipleEntryFields');
        var choices = document.querySelectorAll('[data-entry-mode]');
        var school = document.getElementById('school-for-exam');
        var address = document.getElementById('exam-school-address');
        var hasKy = <?php echo $ky !== '' ? 'true' : 'false'; ?>;
        if (!mode || !single) return;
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
            if (multiple) {
                multiple.hidden = !isMultiple;
                multiple.disabled = !isMultiple || !hasKy;
            }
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
