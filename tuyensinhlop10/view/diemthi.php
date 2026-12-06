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
            throw new Exception('Bảng xem trước đã hết hiệu lực. Vui lòng tải lại file.');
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
?>
<button type="button" id="toggleDiemThiEntry" aria-expanded="<?php echo $entryMode !== '' ? 'true' : 'false'; ?>" aria-controls="diemThiEntryOptions">Thêm điểm thi</button>
<section class="panel" id="diemThiEntryOptions" <?php if ($entryMode === '') echo 'hidden'; ?>>
    <form method="POST" enctype="multipart/form-data">
        <?php token(); ?>
        <input type="hidden" name="entryMode" id="diemthiEntryMode" value="<?php echo esc($entryMode); ?>">
        <div class="tools">
            <button type="button" class="<?php echo $entryMode === 'single' ? '' : 'secondary'; ?>" data-entry-mode="single" aria-pressed="<?php echo $entryMode === 'single' ? 'true' : 'false'; ?>">Thêm 1 điểm thi</button>
            <button type="button" class="<?php echo $entryMode === 'multiple' ? '' : 'secondary'; ?>" data-entry-mode="multiple" aria-pressed="<?php echo $entryMode === 'multiple' ? 'true' : 'false'; ?>">Thêm nhiều điểm thi</button>
        </div>
        <fieldset id="singleEntryFields" <?php if ($entryMode !== 'single') echo 'hidden disabled'; ?>>
            <legend>Thông tin điểm thi</legend>
            <input type="hidden" name="act" value="save">
            <label>Mã điểm thi
                <input type="text" name="id" required>
            </label>
            <label>Trường THPT
                <select name="school" required>
                    <option value="" selected disabled>Chọn trường THPT</option>
                    <?php
                    $dsChon = $p->getTruongTHPT();
                    while ($chon = mysqli_fetch_assoc($dsChon)) {
                    ?>
                        <option value="<?php echo esc($chon['maTruong']); ?>">
                            <?php echo esc($chon['tenTruong']); ?> (<?php echo esc($chon['maTruong']); ?>)
                        </option>
                    <?php } ?>
                </select>
            </label>
            <label>Số phòng cần tạo
                <input type="number" name="rooms" value="1" min="1" max="20" step="1" required>
            </label>
            <button type="submit" name="save" value="1">Thêm điểm thi</button>
        </fieldset>
        <fieldset id="multipleEntryFields" <?php if ($entryMode !== 'multiple') echo 'hidden disabled'; ?>>
            <legend>Nhập nhiều điểm thi từ file CSV</legend>
            <p><a href="mau/diemthi_mau.csv" download>Tải file mẫu CSV</a></p>
            <div class="upload">
                <input type="file" name="file" accept=".csv,text/csv" required <?php if ($ky === '') echo 'disabled'; ?>>
                <button type="submit" name="previewImportDiemThi" value="1" <?php if ($ky === '') echo 'disabled'; ?>>Tải file lên</button>
            </div>
        </fieldset>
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
</section>
<?php if ($importMessage !== '' && $entryMode === '') tb($importMessage); ?>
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
    window.location.replace(<?php echo json_encode('?page=diemthi&ky=' . urlencode($ky)); ?>);
    <?php } ?>
    (function () {
        var toggle = document.getElementById('toggleDiemThiEntry');
        var options = document.getElementById('diemThiEntryOptions');
        var mode = document.getElementById('diemthiEntryMode');
        var single = document.getElementById('singleEntryFields');
        var multiple = document.getElementById('multipleEntryFields');
        var choices = document.querySelectorAll('[data-entry-mode]');
        var hasKy = <?php echo $ky !== '' ? 'true' : 'false'; ?>;
        if (!toggle || !options || !mode || !single || !multiple) return;
        toggle.addEventListener('click', function () {
            options.hidden = !options.hidden;
            toggle.setAttribute('aria-expanded', options.hidden ? 'false' : 'true');
        });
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
                options.hidden = false;
                toggle.setAttribute('aria-expanded', 'true');
                updateEntryMode();
            });
        }
        updateEntryMode();
    })();
</script>

<?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
