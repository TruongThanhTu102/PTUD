<?php
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cNhanSu.php");
$p = new clsCNhanSu();
// Chọn kỳ để quản lý danh sách cán bộ; chưa chọn kỳ chỉ xem quản trị viên.
$dsKyNhanSu = dsKy();
$coKy = $dsKyNhanSu->num_rows > 0;
$ky = chonKy($dsKyNhanSu, false);
$urlDanhSach = '?page=nhansu' . ($ky === '' ? '' : '&ky=' . urlencode($ky));
$thongBao = '';
$loi = '';

// Giữ nguyên Controller và các tham số lưu của source hiện tại.
if (isset($_POST['save'])) {
    try {
        kiemTraPost();
        $p->save($page, $_POST, $ky);
        $thongBao = ($_POST['act'] ?? '') === 'delete' ? 'Đã xóa nhân sự.' : 'Đã lưu nhân sự trong kỳ tuyển sinh.';
    } catch (Throwable $e) {
        error_log($e->getMessage());
        $loi = $e instanceof mysqli_sql_exception
            ? 'Không thể lưu: kiểm tra dữ liệu trùng, ràng buộc hoặc thông tin đang được sử dụng.'
            : $e->getMessage();
    }
}

// Lấy tên đơn vị, chức vụ và chuyên môn để hiển thị thay cho mã.
$donVi = array();
$chuyenMon = array();
$chucVu = array();
$ds = $p->getDonVi();
while ($x = $ds->fetch_assoc()) {
    $donVi[$x['maDonVi']] = $x['tenDonVi'];
}
$ds = $p->getChuyenMon();
while ($x = $ds->fetch_assoc()) {
    $chuyenMon[$x['maChuyenMon']] = $x['tenChuyenMon'];
}
$ds = $p->getChucVu();
while ($x = $ds->fetch_assoc()) {
    $chucVu[$x['maChucVu']] = $x['tenChucVu'];
}

$mode = $ky === '' ? 'list' : ($_GET['mode'] ?? (isset($_GET['edit']) ? 'edit' : 'list'));
$id = $_GET['edit'] ?? '';
if ($thongBao !== '') $mode = 'list';

// Xử lý nhập CSV trước khi truy vấn danh sách, nhưng hiển thị khối nhập ở dưới.
$khoiNhap = '';
if (in_array($mode, ['list', 'import'], true) && $ky !== '') {
    ob_start();
    include 'view/nhapdanhmuc.php';
    $khoiNhap = ob_get_clean();
}
$r = array();
if ($mode === 'view' || $mode === 'edit') {
    $r = $p->getID($id, $ky)->fetch_assoc();
    if (!$r) {
        echo '<p class="notice">Không tìm thấy nhân sự trong kỳ đã chọn.</p>';

        return;
    }
}
?>
<div class="uc22">
    <?php if ($thongBao !== '') { ?>
        <div class="alert success"><?php echo esc($thongBao); ?></div>
    <?php } ?>
    <?php if ($loi !== '') { ?>
        <div class="alert error"><?php echo esc($loi); ?></div>
    <?php } ?>
<?php if ($mode !== 'view') { ?>
    <div class="page-title">
        <div>
            <h1>Quản lý nhân sự</h1>
            <p>Quản lý thông tin nhân sự phục vụ công tác tổ chức tuyển sinh</p>
        </div>
    </div>
    <section class="panel">
        <div class="list-head">
            <h2 style="margin:0">Danh sách nhân sự</h2>
            <?php if ($ky === '') { ?>
                <button type="button" disabled>Thêm nhân sự</button>
            <?php } else { ?>
                <div class="grading-header-actions">
                    <a class="btn secondary" href="<?php echo esc($urlDanhSach . '&mode=import'); ?>" data-open-dialog="nhap-nhan-su" aria-haspopup="dialog">Nhập nhanh</a>
                    <a class="btn" href="<?php echo esc($urlDanhSach . '&mode=add'); ?>" aria-haspopup="dialog">Thêm nhân sự</a>
                </div>
            <?php } ?>
        </div>
        <?php if ($ky === '') { ?>
            <p class="muted"><?php echo $coKy ? 'Chọn kỳ tuyển sinh để thêm, nhập hoặc chỉnh sửa nhân sự.' : 'Sở cần thiết lập kỳ tuyển sinh trước khi quản lý danh sách cán bộ.'; ?></p>
        <?php } ?>
        <form class="filter" method="GET">
            <input type="hidden" name="page" value="nhansu">
            <label>Tìm kiếm nhân sự
                <input name="keyword" placeholder="Mã hoặc họ tên nhân sự" value="<?php echo esc($_GET['keyword'] ?? ''); ?>">
            </label>
            <label>Kỳ tuyển sinh
                <select name="ky" onchange="this.form.requestSubmit()" <?php if (!$coKy) echo 'disabled'; ?>>
                    <option value=""><?php echo $coKy ? 'Chọn kỳ tuyển sinh' : 'Chưa có kỳ tuyển sinh'; ?></option>
                    <?php luaChonKy($dsKyNhanSu, $ky); ?>
                </select>
            </label>
            <label>Đơn vị công tác
                <select name="donvi">
                    <option value="">Tất cả</option>
                    <?php foreach ($donVi as $ma => $ten) { ?>
                        <option value="<?php echo esc($ma); ?>" <?php if (($_GET['donvi'] ?? '') === $ma) echo 'selected'; ?>><?php echo esc($ten); ?></option>
                    <?php } ?>
                </select>
            </label>
            <label>Trạng thái
                <select name="status">
                    <option value="">Tất cả</option>
                    <?php foreach (array('Đang hoạt động', 'Ngừng hoạt động') as $status) { ?>
                        <option <?php if (($_GET['status'] ?? '') === $status) echo 'selected'; ?>><?php echo esc($status); ?></option>
                    <?php } ?>
                </select>
            </label>
            <button type="submit">Tìm kiếm</button>
            <a class="btn secondary" href="?page=nhansu">Đặt lại</a>
        </form>
        <div class="scroll">
            <table class="ns-list">
                <thead>
                    <tr>
                        <th>STT</th>
                        <th>Mã nhân sự</th>
                        <th>Họ và tên</th>
                        <th>Đơn vị công tác</th>
                        <th>Chuyên môn</th>
                        <th>Chức vụ</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                </thead>
                <tbody>
                    <?php
                    $rows = $p->getAllNS($ky);
                    $keyword = trim($_GET['keyword'] ?? '');
                    $status = $_GET['status'] ?? '';
                    $stt = 0;
                    while ($x = $rows->fetch_assoc()) {
                        $chuoi = $x['maNhanSu'] . ' ' . $x['hoTen'];
                        if ($keyword !== '' && (function_exists('mb_stripos') ? mb_stripos($chuoi, $keyword, 0, 'UTF-8') : stripos($chuoi, $keyword)) === false) continue;
                        if ($status !== '' && $x['trangThaiHoatDong'] !== $status) continue;
                        if (!empty($_GET['donvi']) && $x['maDonVi'] !== $_GET['donvi']) continue;
                        $stt++;
                    ?>
                        <tr>
                            <td><?php echo $stt; ?></td>
                            <td style="white-space:nowrap"><?php echo esc($x['maNhanSu']); ?></td>
                            <td><?php echo esc($x['hoTen']); ?></td>
                            <td><?php echo esc($donVi[$x['maDonVi']] ?? ''); ?></td>
                            <td><?php echo esc($chuyenMon[$x['maChuyenMon']] ?? ''); ?></td>
                            <td><?php echo esc($chucVu[$x['maChucVu']] ?? ''); ?></td>
                            <td><?php echo esc($x['trangThaiHoatDong']); ?></td>
                            <td>
                                <div class="record-actions">
                                    <?php if ($ky !== '') { ?>
                                        <a class="action-btn" href="<?php echo esc($urlDanhSach . '&mode=edit&edit=' . urlencode($x['maNhanSu'])); ?>">Sửa</a>
                                        <form method="post" action="<?php echo esc($urlDanhSach); ?>" onsubmit="return confirm('Xóa nhân sự này?')">
                                            <?php token(); ?>
                                            <input type="hidden" name="act" value="delete">
                                            <input type="hidden" name="id" value="<?php echo esc($x['maNhanSu']); ?>">
                                            <button class="action-btn action-delete" type="submit" name="save" value="1">Xóa</button>
                                        </form>
                                    <?php } else { ?>
                                        <button type="button" class="action-btn" disabled>Sửa</button>
                                        <button type="button" class="action-btn" disabled>Xóa</button>
                                    <?php } ?>
                                </div>
                            </td>
                        </tr>
                    <?php } ?>
                    <?php if ($stt === 0) { ?>
                        <tr>
                            <td colspan="8"><?php echo $ky === '' ? 'Không tìm thấy quản trị viên phù hợp.' : 'Không tìm thấy cán bộ phù hợp trong kỳ đã chọn.'; ?></td>
                        </tr>
                    <?php } ?>
                </tbody>
            </table>
        </div>
        <p class="muted">Số nhân sự hiển thị: <?php echo $stt; ?></p>
    </section>
    <?php echo $khoiNhap; ?>
<?php } ?>
<?php if ($mode === 'view') { ?>
    <div class="page-title">
        <h1>Thông tin nhân sự</h1>
    </div>
    <section class="panel">
        <div class="fields">
            <?php
            $thongTin = array(
                'Mã nhân sự' => $r['maNhanSu'],
                'Họ và tên' => $r['hoTen'],
                'CCCD' => $r['CCCD'],
                'Điện thoại' => $r['soDienThoai'],
                'Email' => $r['email'],
                'Đơn vị công tác' => $donVi[$r['maDonVi']] ?? '',
                'Chuyên môn' => $chuyenMon[$r['maChuyenMon']] ?? '',
                'Chức vụ' => $chucVu[$r['maChucVu']] ?? '',
                'Trạng thái' => $r['trangThaiHoatDong']
            );
            foreach ($thongTin as $ten => $giaTri) { ?>
                <label><?php echo esc($ten); ?>
                    <input disabled value="<?php echo esc($giaTri ?? ''); ?>">
                </label>
            <?php } ?>
        </div>
        <div class="tools">
            <a class="btn" href="<?php echo esc($urlDanhSach . '&mode=edit&edit=' . urlencode($r['maNhanSu'])); ?>">Sửa</a>
            <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Quay lại</a>
        </div>
        <form method="POST" action="<?php echo esc($urlDanhSach); ?>" onsubmit="return confirm('Bạn có chắc chắn muốn xóa nhân sự này?')">
            <?php token(); ?>
            <input type="hidden" name="act" value="delete">
            <input type="hidden" name="id" value="<?php echo esc($r['maNhanSu']); ?>">
            <button class="secondary" type="submit" name="save" value="1">Xóa</button>
        </form>
    </section>
<?php } elseif ($mode === 'edit' || $mode === 'add') { ?>
    <?php moHopThoai('thao-tac-nhan-su', $mode === 'edit' ? 'Cập nhật nhân sự' : 'Thêm nhân sự', $urlDanhSach); ?>
    <?php if ($loi !== '') tb($loi); ?>
    <form method="POST">
        <?php token(); ?>
        <input type="hidden" name="act" value="<?php echo $mode === 'edit' ? 'update' : 'save'; ?>">

        <div class="fields">
            <label>Mã nhân sự
                <input type="text" name="id" value="<?php echo esc($r['maNhanSu'] ?? ''); ?>" <?php if ($mode === 'edit') echo 'readonly'; ?> required>
            </label>

            <label>Họ tên
                <input type="text" name="name" value="<?php echo esc($r['hoTen'] ?? ''); ?>" required>
            </label>

            <label>CCCD
                <input type="text" name="cccd" value="<?php echo esc($r['CCCD'] ?? ''); ?>">
            </label>

            <label>Điện thoại
                <input type="text" name="phone" value="<?php echo esc($r['soDienThoai'] ?? ''); ?>">
            </label>

            <label>Email
                <input type="email" name="email" value="<?php echo esc($r['email'] ?? ''); ?>">
            </label>

            <label>Đơn vị công tác
                <select name="unit">
                    <?php
                    $dsChon = $p->getDonVi();
                    while ($chon = mysqli_fetch_assoc($dsChon)) {
                    ?>
                        <option value="<?php echo esc($chon['maDonVi']); ?>"
                            <?php if ($chon['maDonVi'] == ($r['maDonVi'] ?? '')) echo "selected"; ?>>
                            <?php echo esc($chon['tenDonVi']); ?> (<?php echo esc($chon['maDonVi']); ?>)
                        </option>
                    <?php } ?>
                </select>
            </label>

            <label>Chuyên môn
                <select name="major">
                    <?php
                    $dsChon = $p->getChuyenMon();
                    while ($chon = mysqli_fetch_assoc($dsChon)) {
                    ?>
                        <option value="<?php echo esc($chon['maChuyenMon']); ?>"
                            <?php if ($chon['maChuyenMon'] == ($r['maChuyenMon'] ?? '')) echo "selected"; ?>>
                            <?php echo esc($chon['tenChuyenMon']); ?> (<?php echo esc($chon['maChuyenMon']); ?>)
                        </option>
                    <?php } ?>
                </select>
            </label>

            <label>Chức vụ
                <select name="job">
                    <?php
                    $dsChon = $p->getChucVu();
                    while ($chon = mysqli_fetch_assoc($dsChon)) {
                    ?>
                        <option value="<?php echo esc($chon['maChucVu']); ?>"
                            <?php if ($chon['maChucVu'] == ($r['maChucVu'] ?? '')) echo "selected"; ?>>
                            <?php echo esc($chon['tenChucVu']); ?> (<?php echo esc($chon['maChucVu']); ?>)
                        </option>
                    <?php } ?>
                </select>
            </label>

            <label>Trạng thái
                <select name="status">
                    <?php foreach (['Đang hoạt động', 'Ngừng hoạt động'] as $chon) { ?>
                        <option value="<?php echo esc($chon); ?>" <?php if ($chon == ($r['trangThaiHoatDong'] ?? '')) echo "selected"; ?>>
                            <?php echo esc($chon); ?>
                        </option>
                    <?php } ?>
                </select>
            </label>

        </div>
        <div class="tools">
            <button type="submit" name="save" value="1">Lưu thông tin</button>
            <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Hủy</a>
        </div>
    </form>
    </dialog>

<?php } ?>
</div>
