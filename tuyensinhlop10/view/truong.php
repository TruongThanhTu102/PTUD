<?php
// UC11 – Quản lý danh mục trường lọc theo kỳ tuyển sinh. Khả năng tiếp nhận được lưu theo kỳ.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once 'controller/cTruong.php';
$p = new clsCTruong();
$dsKy = dsKy();
$ky = chonKy($dsKy, !isset($_GET['ky']), uuTienDangDienRa: true);
$coKy = $dsKy->num_rows > 0;
$type = ($_GET['type'] ?? 'THPT') === 'THCS' ? 'THCS' : 'THPT';
$keyword = is_string($_GET['keyword'] ?? null) ? trim($_GET['keyword']) : '';
$mode = !$coKy ? 'list' : ($_GET['mode'] ?? (isset($_GET['edit']) ? 'edit' : 'list'));
$id = $_GET['id'] ?? ($_GET['edit'] ?? '');
$baseUrl = '?page=truong&ky=' . urlencode($ky);
$msg = '';
$error = '';
$submitted = [];

if (isset($_POST['save'])) {
    try {
        kiemTraPost();
        $act = $p->save($page, $_POST, $ky);
        $msg = [
            'create' => 'Đã thêm trường vào danh mục.',
            'update' => 'Cập nhật trường thành công.',
            'delete' => 'Xóa trường thành công.',
        ][$act];
        $type = trim($_POST['type']);
        $mode = 'list';
    } catch (Throwable $e) {
        $submitted = array_filter($_POST, 'is_string');
        error_log($e->getMessage());
        $error = $e instanceof mysqli_sql_exception ? 'Không thể lưu thay đổi. Kiểm tra dữ liệu và thử lại.' : $e->getMessage();
    }
}

$searchQuery = $keyword === '' ? '' : '&keyword=' . urlencode($keyword);
$tabUrl = $baseUrl . '&type=' . urlencode($type);
$url = $tabUrl . $searchQuery;
$record = null;
if (in_array($mode, ['view', 'edit', 'delete'], true)) {
    $record = $p->getID(is_string($id) ? $id : '', $type, $ky)->fetch_assoc();
    if (!$record) {
        $error = 'Không tìm thấy trường trong danh mục đã chọn.';
        $mode = 'list';
    }
}

$importHtml = '';
if ($mode === 'import') {
    ob_start();
    try {
        include __DIR__ . '/nhaptruong.php';
        $importHtml = ob_get_clean();
    } catch (Throwable $e) {
        ob_end_clean();
        throw $e;
    }
}
?>
<div class="so-ui uc11">
    <h1>Quản lý danh mục trường</h1>
    <form method="get" class="tools">
        <input type="hidden" name="page" value="truong">
        <input type="hidden" name="type" value="<?php echo esc($type); ?>">
        <?php if ($keyword !== '') { ?><input type="hidden" name="keyword" value="<?php echo esc($keyword); ?>"><?php } ?>
        <label>Kỳ tuyển sinh
            <select name="ky" onchange="this.form.requestSubmit()" <?php if (!$coKy) echo 'disabled'; ?>>
                <?php if (!$coKy) { ?><option value="">Chưa có kỳ tuyển sinh</option><?php } ?>
                <?php luaChonKy($dsKy, $ky); ?>
            </select>
        </label>
        <button type="submit" <?php if (!$coKy) echo 'disabled'; ?>>Xem</button>
    </form>
    <nav class="school-tabs" aria-label="Loại trường">
        <?php foreach (clsMTruong::LOAI as $loai) { ?>
            <a href="<?php echo esc($baseUrl . '&type=' . $loai . $searchQuery); ?>" <?php if ($type === $loai) echo 'aria-current="page"'; ?>>Trường <?php echo esc($loai); ?></a>
        <?php } ?>
    </nav>

    <?php if ($msg !== '') { ?><div class="alert success" role="status"><?php echo esc($msg); ?></div><?php } ?>
    <?php if ($error !== '') { ?><div class="alert error" role="alert"><?php echo esc($error); ?></div><?php } ?>

    <?php if ($mode === 'import') { ?>
        <?php echo $importHtml; ?>
    <?php } elseif ($mode === 'view' || $mode === 'delete') { ?>
        <section class="panel">
            <h2><?php echo $mode === 'delete' ? 'Xác nhận xóa trường' : 'Chi tiết trường'; ?></h2>
            <div class="fields">
                <?php foreach ([
                    'Mã trường' => $record['maTruong'],
                    'Tên trường' => $record['tenTruong'],
                    'Loại trường' => $type,
                    'Địa chỉ' => $record['diaChi'],
                    'Điện thoại' => $record['soDienThoai'],
                    'Email' => $record['email'],
                    'Trạng thái' => $record['trangThai'],
                ] as $label => $value) { ?>
                    <label><?php echo esc($label); ?><input disabled value="<?php echo esc($value); ?>"></label>
                <?php } ?>
                <?php if ($type === 'THPT' && $ky !== '' && $mode === 'view') { ?>
                    <label>Khả năng tiếp nhận theo kỳ
                        <input disabled value="<?php echo esc($record['sucChua'] ?? 'Chưa thiết lập'); ?>">
                    </label>
                <?php } ?>
            </div>
            <?php if ($mode === 'delete') { ?>
                <form method="post" class="tools">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="delete">
                    <input type="hidden" name="type" value="<?php echo esc($type); ?>">
                    <input type="hidden" name="id" value="<?php echo esc($record['maTruong']); ?>">
                    <button type="submit" name="save" value="1">Xác nhận xóa</button>
                    <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                </form>
            <?php } else { ?>
                <div class="tools">
                    <a class="btn" href="<?php echo esc($url . '&mode=edit&id=' . urlencode($record['maTruong'])); ?>">Sửa</a>
                    <a class="btn secondary" href="<?php echo esc($url); ?>">Quay lại</a>
                </div>
            <?php } ?>
        </section>
    <?php } elseif ($mode === 'edit' || $mode === 'add') {
        $edit = $mode === 'edit';
        $fields = $submitted + [
            'type' => $type, 'id' => $record['maTruong'] ?? '', 'name' => $record['tenTruong'] ?? '',
            'address' => $record['diaChi'] ?? '', 'phone' => $record['soDienThoai'] ?? '',
            'email' => $record['email'] ?? '', 'status' => $record['trangThai'] ?? 'Hoạt động',
            'capacity' => $record['sucChua'] ?? '',
        ];
        $hienSucChua = $fields['type'] === 'THPT' && $fields['status'] === 'Hoạt động';
        ?>
        <?php moHopThoai('thao-tac-truong', $edit ? 'Cập nhật trường' : 'Thêm trường', $url); ?>
        <?php if ($error !== '') tb($error); ?>
        <form method="post" data-school-form>
            <?php token(); ?>
            <input type="hidden" name="act" value="<?php echo $edit ? 'update' : 'create'; ?>">
            <?php if ($edit) { ?>
                <input type="hidden" name="original_type" value="<?php echo esc($type); ?>">
                <input type="hidden" name="id" value="<?php echo esc($record['maTruong']); ?>">
            <?php } ?>
            <div class="fields">
                <label>Loại trường
                    <select name="type" required>
                        <?php foreach (clsMTruong::LOAI as $loai) { ?>
                            <option value="<?php echo esc($loai); ?>" <?php if ($fields['type'] === $loai) echo 'selected'; ?>><?php echo esc($loai); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <label>Mã trường
                    <?php if ($edit) { ?>
                        <input disabled value="<?php echo esc($record['maTruong']); ?>">
                    <?php } else { ?>
                        <input name="id" value="<?php echo esc($fields['id']); ?>" maxlength="20" required>
                    <?php } ?>
                </label>
                <label>Tên trường
                    <input name="name" value="<?php echo esc($fields['name']); ?>" maxlength="200" required>
                </label>
                <label>Địa chỉ
                    <input name="address" value="<?php echo esc($fields['address']); ?>" maxlength="255" required>
                </label>
                <label>Điện thoại
                    <input type="tel" name="phone" value="<?php echo esc($fields['phone']); ?>" maxlength="15">
                </label>
                <label>Email
                    <input type="email" name="email" value="<?php echo esc($fields['email']); ?>" maxlength="254">
                </label>
                <label>Trạng thái
                    <select name="status" required>
                        <?php foreach (clsMTruong::TRANG_THAI as $status) { ?>
                            <option value="<?php echo esc($status); ?>" <?php if ($fields['status'] === $status) echo 'selected'; ?>><?php echo esc($status); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <?php if ($ky !== '') { ?>
                    <label data-school-capacity <?php if (!$hienSucChua) echo 'hidden'; ?>>Khả năng tiếp nhận theo kỳ
                        <input type="number" name="capacity" min="1" max="2147483647" step="1"
                            value="<?php echo esc($fields['capacity']); ?>" <?php if (!$hienSucChua) echo 'disabled'; ?>>
                    </label>
                <?php } ?>
            </div>
            <div class="tools">
                <button type="submit" name="save" value="1"><?php echo $edit ? 'Lưu thay đổi' : 'Thêm trường'; ?></button>
                <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
            </div>
        </form>
        </dialog>
    <?php } ?>
    <?php if (!in_array($mode, ['view', 'delete'], true)) { ?>
        <section class="panel">
            <div class="list-head">
                <h2>Danh sách trường <?php echo esc($type); ?></h2>
                <div class="school-list-buttons">
                    <?php if ($coKy) { ?>
                        <a class="btn secondary" href="<?php echo esc($url . '&mode=add'); ?>" aria-haspopup="dialog">Thêm trường</a>
                        <a class="btn" href="<?php echo esc($url . '&mode=import'); ?>" aria-haspopup="dialog">Nhập nhanh</a>
                    <?php } else { ?>
                        <button type="button" class="secondary" disabled>Thêm trường</button>
                        <button type="button" disabled>Nhập nhanh</button>
                    <?php } ?>
                </div>
            </div>
            <form class="filter" method="get">
                <input type="hidden" name="page" value="truong">
                <input type="hidden" name="type" value="<?php echo esc($type); ?>">
                <input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
                <label>Tìm kiếm trường
                    <input name="keyword" value="<?php echo esc($keyword); ?>" placeholder="Mã trường hoặc tên trường">
                </label>
                <button type="submit">Tìm kiếm</button>
                <a class="btn secondary" href="<?php echo esc($tabUrl); ?>">Đặt lại</a>
            </form>
            <div class="tablewrap">
                <table>
                    <thead><tr><th>Mã trường</th><th>Tên trường</th><th>Trạng thái</th><th>Thao tác</th></tr></thead>
                    <tbody>
                    <?php $rows = $p->getAllTruong($type, $keyword, $ky);
                    while ($school = $rows->fetch_assoc()) {
                        $schoolUrl = $url . '&id=' . urlencode($school['maTruong']);
                        ?>
                        <tr>
                            <td><?php echo esc($school['maTruong']); ?></td>
                            <td><a href="<?php echo esc($schoolUrl . '&mode=view'); ?>"><?php echo esc($school['tenTruong']); ?></a></td>
                            <td><?php echo esc($school['trangThai']); ?></td>
                            <td>
                                <div class="record-actions">
                                    <a class="action-btn" href="<?php echo esc($schoolUrl . '&mode=edit'); ?>" aria-haspopup="dialog">Sửa</a>
                                    <a class="action-btn action-delete" href="<?php echo esc($schoolUrl . '&mode=delete'); ?>">Xóa</a>
                                </div>
                            </td>
                        </tr>
                    <?php } if ($rows->num_rows === 0) { ?>
                        <tr><td colspan="4"><?php echo $coKy ? 'Không tìm thấy trường phù hợp trong kỳ tuyển sinh đã chọn.' : 'Chưa có kỳ tuyển sinh.'; ?></td></tr>
                    <?php } ?>
                    </tbody>
                </table>
            </div>
        </section>
    <?php } ?>
</div>
