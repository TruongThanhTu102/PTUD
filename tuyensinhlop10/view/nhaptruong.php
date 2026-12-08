<?php
if (!defined('APP_ENTRY')) exit;
include_once 'controller/cNhapDanhMuc.php';
$import = new clsCNDM();
$key = 'import_truong';
$importUrl = $url . '&mode=import';
$editRow = null;
$previewResult = null;
$columns = [
    'type' => 'Loại trường', 'id' => 'Mã trường', 'name' => 'Tên trường', 'address' => 'Địa chỉ',
    'phone' => 'Điện thoại', 'email' => 'Email', 'status' => 'Trạng thái', 'act' => 'Thao tác',
    'capacity' => 'Khả năng tiếp nhận theo kỳ',
];
$actions = ['create' => 'Thêm mới', 'update' => 'Cập nhật', 'delete' => 'Xóa'];
$choices = [
    'type' => clsMTruong::LOAI,
    'status' => clsMTruong::TRANG_THAI,
    'act' => array_values($actions),
];

try {
    if (isset($_POST['previewImport'])) {
        kiemTraPost();
        unset($_SESSION[$key]);
        $file = $_FILES['file'] ?? [];
        $_SESSION[$key] = [
            'rows' => $import->read('truong', $file),
            'ky' => $ky,
            'name' => basename($file['name']),
            'version' => bin2hex(random_bytes(16)),
        ];
        $msg = 'Đã kiểm tra file Excel. Xem lại các dòng trước khi xác nhận lưu.';
    } elseif (isset($_POST['editImportRow']) || isset($_POST['saveImportRow']) ||
        isset($_POST['confirmImport']) || isset($_POST['cancelImport'])) {
        kiemTraPost();
        $draft = $_SESSION[$key] ?? null;
        if (!$draft || !isset($draft['version']) || ($_POST['importVersion'] ?? null) !== $draft['version']) {
            throw new Exception('Bảng xem trước đã thay đổi hoặc hết hiệu lực. Mở lại bảng trước khi thao tác.');
        }
        if (isset($_POST['cancelImport'])) {
            unset($_SESSION[$key]);
            $mode = 'list';
            return;
        }
        if (($draft['ky'] ?? null) !== $ky) {
            throw new Exception('Kỳ tuyển sinh đã thay đổi. Hãy tải lại file cho kỳ đang chọn.');
        }
        if (isset($_POST['confirmImport'])) {
            $previewResult = $import->process('truong', $ky, $draft['rows'], false);
            if ($previewResult[0] !== count($draft['rows'])) {
                throw new Exception('Sửa các dòng lỗi trong bảng xem trước rồi xác nhận lưu lại.');
            }
            unset($_SESSION[$key]);
            $msg = 'Cập nhật danh mục trường thành công. Đã lưu ' . $previewResult[0] . ' dòng.';
            $mode = 'list';
            return;
        }

        $line = $_POST['editImportRow'] ?? $_POST['saveImportRow'];
        if (!is_string($line) || !ctype_digit($line) || !isset($draft['rows'][(int)$line])) {
            throw new Exception('Không tìm thấy dòng cần sửa.');
        }
        $line = (int)$line;
        if (isset($_POST['saveImportRow'])) {
            $row = $_POST['row'] ?? null;
            if (!is_array($row) || count($row) !== count($columns) || count(array_filter($row, 'is_string')) !== count($columns)) {
                throw new Exception('Dữ liệu dòng chỉnh sửa không hợp lệ.');
            }
            $draft['rows'][$line] = array_map('trim', array_values($row));
            $draft['version'] = bin2hex(random_bytes(16));
            $_SESSION[$key] = $draft;
        } else {
            $editRow = $line;
        }
    }
} catch (Throwable $e) {
    error_log($e->getMessage());
    $error = $e instanceof mysqli_sql_exception ? 'Không thể xử lý file. Vui lòng thử lại.' : $e->getMessage();
}

$draft = $_SESSION[$key] ?? null;
if (!isset($draft['version']) || ($draft['ky'] ?? null) !== $ky) $draft = null;
?>
<?php moHopThoai('nhap-danh-muc-truong', 'Nhập nhanh danh mục trường', $url, true, true); ?>
<?php if ($msg !== '') tb($msg); ?>
<?php if ($error !== '') tb($error); ?>
    <p><a href="mau/truong.xlsx" download>Tải file mẫu Excel</a></p>
    <p class="muted">Cột <strong>capacity</strong> là sức chứa của trường THPT đang hoạt động trong kỳ đang chọn. Có thể để trống.</p>
    <form method="post" action="<?php echo esc($importUrl); ?>" enctype="multipart/form-data" class="upload">
        <?php token(); ?>
        <input type="file" name="file" accept=".xlsx" aria-label="File Excel danh mục trường" required>
        <button type="submit" name="previewImport" value="1">Tải lên</button>
    </form>

<?php if ($draft) {
    [, $checks, $effective] = $previewResult ?? $import->process('truong', $ky, $draft['rows'], true);
    $groups = ['create' => [], 'update' => [], 'delete' => [], 'invalid' => []];
    foreach ($draft['rows'] as $line => $row) {
        $group = $checks[$line] === 'Hợp lệ' ? $effective[$line] : 'invalid';
        $groups[$group][$line] = $row;
    }
    $groupLabels = $actions + ['invalid' => 'Dòng lỗi'];
    ?>
    <section class="panel">
        <h2>Bảng xem trước dữ liệu</h2>
        <p><?php echo esc($draft['name']); ?> · <?php echo count($draft['rows']) - count($groups['invalid']); ?>/<?php echo count($draft['rows']); ?> dòng hợp lệ</p>
        <form method="post" action="<?php echo esc($importUrl); ?>">
            <?php token(); ?>
            <input type="hidden" name="importVersion" value="<?php echo esc($draft['version']); ?>">
            <?php foreach ($groups as $group => $rows) {
                if (!$rows) continue;
                ?>
                <h3 class="school-import-group"><?php echo esc($groupLabels[$group]); ?> (<?php echo count($rows); ?>)</h3>
                <div class="tablewrap">
                    <table class="school-import-table">
                        <thead>
                        <tr>
                            <th scope="col">Dòng Excel</th>
                            <?php foreach ($columns as $label) { ?><th scope="col"><?php echo esc($label); ?></th><?php } ?>
                            <th scope="col">Kết quả kiểm tra</th>
                            <th scope="col">Chỉnh sửa</th>
                        </tr>
                        </thead>
                        <tbody>
                        <?php foreach ($rows as $line => $row) { ?>
                            <tr>
                                <td><?php echo (int)$line; ?></td>
                                <?php $index = 0;
                                foreach ($columns as $column => $label) {
                                    $value = $row[$index] ?? '';
                                    $index++;
                                    $inputLabel = $label . ' dòng ' . $line;
                                    ?>
                                    <td>
                                        <?php if ($editRow === $line && isset($choices[$column])) {
                                            $options = $choices[$column];
                                            if (!in_array($value, $options, true)) array_unshift($options, $value);
                                            ?>
                                            <select name="row[]" aria-label="<?php echo esc($inputLabel); ?>">
                                                <?php foreach ($options as $option) { ?>
                                                    <option value="<?php echo esc($option); ?>" <?php if ($option === $value) echo 'selected'; ?>><?php echo esc($option === '' ? 'Chọn' : $option); ?></option>
                                                <?php } ?>
                                            </select>
                                        <?php } elseif ($editRow === $line) { ?>
                                            <input name="row[]" aria-label="<?php echo esc($inputLabel); ?>" value="<?php echo esc($value); ?>">
                                        <?php } elseif ($column === 'act' && $group !== 'invalid') { ?>
                                            <?php echo esc($actions[$group]); ?>
                                        <?php } else { ?>
                                            <?php echo esc($value); ?>
                                        <?php } ?>
                                    </td>
                                <?php } ?>
                                <td class="<?php if ($group === 'invalid') echo 'school-import-error'; ?>">
                                    <?php echo esc($checks[$line]); ?>
                                    <?php if ($group === 'update' && $row[7] === 'Thêm mới') { ?>
                                        <small>Mã trường đã tồn tại.</small>
                                    <?php } ?>
                                </td>
                                <td>
                                    <?php if ($editRow === $line) { ?>
                                        <button class="action-btn" type="submit" name="saveImportRow" value="<?php echo (int)$line; ?>">Lưu dòng</button>
                                    <?php } else { ?>
                                        <button class="action-btn" type="submit" name="editImportRow" value="<?php echo (int)$line; ?>">Sửa dòng</button>
                                    <?php } ?>
                                </td>
                            </tr>
                        <?php } ?>
                        </tbody>
                    </table>
                </div>
            <?php } ?>
            <div class="tools">
                <button type="submit" name="confirmImport" value="1" <?php if ($groups['invalid'] || $editRow !== null) echo 'disabled'; ?>>Xác nhận lưu</button>
                <button class="secondary" type="submit" name="cancelImport" value="1">Hủy nhập</button>
            </div>
        </form>
    </section>
<?php } ?>
</dialog>
