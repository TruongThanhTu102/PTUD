<?php
// esc() hiển thị dữ liệu an toàn; ?? lấy giá trị mặc định nếu chưa có.
// UC03: danh sách, xem trước, sửa và xóa hồ sơ.
if (!defined('APP_ENTRY')) {
    exit;
}
include_once 'controller/cHoSo.php';
$p = new clsCHS();
$ds = dsKy();
$coKy = $ds->num_rows > 0;
$ky = chonKy($ds, false);
$tenKy = '';
$id = $_GET['id'] ?? '';
$mode = $_GET['mode'] ?? 'view';
if ($mode === 'cancel') $mode = 'delete';
$ten = $_GET['ten'] ?? '';
$tr = $_GET['truong'] ?? '';
$url = '?page=hoso&ky=' . urlencode($ky);
$msg = '';
$error = '';
$lyDoChon = '';
$lyDoNhap = '';
$duLieuSua = [];
// Xử lý biểu mẫu trước khi hiển thị.
try {
    if ($_SERVER['REQUEST_METHOD'] == 'POST') {
        kiemTraPost();
        if (isset($_POST['preview'])) {
            if ($ky === '') {
                throw new Exception('Chọn kỳ tuyển sinh trước khi tải file hồ sơ.');
            }
            unset($_SESSION['importHS']);
            $rows = $p->docCSV($_FILES['excel'] ?? []);
            $_SESSION['importHS'] = array('ky'=>$ky, 'rows'=>$rows, 'file'=>basename($_FILES['excel']['name']));
            $msg = 'Đã tải file. Vui lòng xem bảng kiểm tra dữ liệu.';
        } elseif (isset($_POST['confirm'])) {
            if ($ky === '' || ($_POST['kyImport'] ?? '') !== $ky) {
                throw new Exception('Chọn kỳ tuyển sinh và xem lại dữ liệu trước khi xác nhận tạo hồ sơ.');
            }
            $imp = $_SESSION['importHS'] ?? null;
            if (!$imp || $imp['ky'] !== $ky) {
                throw new Exception('Chưa có danh sách xem trước.');
            }
            $ketQua = $p->insert($ky, $imp['rows'], $imp['file']);
            $msg = 'Đã tạo ' . $ketQua[0] . ' hồ sơ.';
            $error = implode("; ", $ketQua[1]);
            unset($_SESSION['importHS']);
        } elseif (isset($_POST['cancelimport'])) {
            unset($_SESSION['importHS']);
        } elseif (isset($_POST['save'])) {
            if ($ky === '' || $mode != 'edit') {
                throw new Exception('Chọn hồ sơ cần sửa trong kỳ tuyển sinh.');
            }
            $p->update($ky, $id, $_POST);
            $msg = 'Cập nhật hồ sơ thành công.';
            $id = '';
        } elseif (isset($_POST['huy'])) {
            if ($ky === '' || $mode !== 'delete' || $id === '') {
                throw new Exception('Vui lòng chọn hồ sơ cần xóa.');
            }
            // Giữ lại lý do đã nhập nếu lưu thất bại.
            $lyDoChon = $_POST['lyDoHuy'] ?? '';
            $lyDoNhap = trim($_POST['lyDoKhac'] ?? '');
            $lyDo = $lyDoChon;
            $dsLyDo = array('Chuyển địa phương','Không còn nhu cầu dự tuyển','Không đủ điều kiện dự tuyển','Lập hồ sơ nhầm','Khác');
            if (!in_array($lyDo, $dsLyDo, true)) {
                throw new Exception('Vui lòng chọn lý do hủy.');
            }
            if ($lyDo == 'Khác') {
                $lyDo = $lyDoNhap;
                if ($lyDo == '') {
                    throw new Exception('Vui lòng nhập lý do xóa hồ sơ.');
                }
            }
            $p->update($ky, $id, array('lyDoHuy' => $lyDo), true);
            $msg = 'Xóa hồ sơ thành công.';
            $id = '';
        }
    }
} catch (Throwable $e) {
    $error = $e->getMessage();
    if ($mode === 'edit' && isset($_POST['save'])) {
        $duLieuSua = array_intersect_key(array_filter($_POST, 'is_string'), array_flip([
            'hoTen', 'ngaySinh', 'gioiTinh', 'maTruong', 'soDienThoai', 'email', 'diaChi',
        ]));
    }
    if ($e instanceof mysqli_sql_exception) {
        $error = 'Không thể lưu dữ liệu. Vui lòng thử lại.';
    }
}
?>


<div class="uc03">
    <?php if ($msg != '') { ?>
        <div class="alert success"><?php echo esc($msg); ?></div>
    <?php } ?>
    <?php if ($error != '') { ?>
        <div class="alert error"><?php echo esc($error); ?></div>
    <?php } ?>
    <?php
    // Có mã hồ sơ thì mở trang chi tiết, không hiện danh sách bên dưới.
    if ($ky !== '' && $id != '') {
        if ($mode === 'delete') {
            include __DIR__ . '/hoso_huy.php';
        } else {
            include __DIR__ . '/hoso_chitiet.php';
        }
    } else {
        ?>
        <div class="page-title">
            <div>
                <h1>Quản lý hồ sơ tuyển sinh</h1>
                <p>Quản lý danh sách học sinh và hồ sơ theo kỳ tuyển sinh</p>
            </div>
        </div>
        <section class="panel">
            <h2>Danh sách hồ sơ</h2>
            <form class="filter" method="get">
                <input type="hidden" name="page" value="hoso">
                <label>Kỳ tuyển sinh
                    <select name="ky" onchange="this.form.requestSubmit()" <?php if (!$coKy) echo 'disabled'; ?>>
                        <option value=""><?php echo $coKy ? 'Chọn kỳ tuyển sinh' : 'Chưa có kỳ tuyển sinh'; ?></option>
                        <?php while ($k = $ds->fetch_assoc()) {
                            if ($ky === $k['maKyTuyenSinh']) $tenKy = $k['tenKyTuyenSinh'];
                            ?>
                            <option value="<?php echo esc($k['maKyTuyenSinh']); ?>" <?php if ($ky == $k['maKyTuyenSinh']) echo 'selected'; ?>><?php echo esc($k['tenKyTuyenSinh']); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <label>Tìm kiếm hồ sơ
                    <input name="ten" value="<?php echo esc($ten); ?>" placeholder="Mã hồ sơ, mã học sinh hoặc họ tên">
                </label>
                <label>Trường THCS
                    <select name="truong">
                        <option value="">Tất cả trường THCS</option>
                        <?php
                        $schools = $p->getTruongTHCS();
                        while ($r = $schools->fetch_assoc()) {
                            ?>
                            <option value="<?php echo esc($r['maTruong']); ?>" <?php if ($tr == $r['maTruong']) echo 'selected'; ?>><?php echo esc($r['tenTruong']); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <button type="submit" <?php if (!$coKy) echo 'disabled'; ?>>Tìm kiếm</button>
                <a class="btn secondary" href="<?php echo esc($url); ?>">Đặt lại</a>
            </form>
            <div class="scroll">
                <table>
                    <thead>
                        <tr>
                            <th>Mã hồ sơ</th>
                            <th>Mã học sinh</th>
                            <th>Họ và tên</th>
                            <th>Trường THCS</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php
                        $list = $ky === '' ? null : $p->getAllHS($ky, $ten, $tr);
                        while ($list && ($r = $list->fetch_assoc())) {
                            ?>
                            <tr>
                                <td><?php echo esc(maHoSoHienThi($r['soHoSo'])); ?></td>
                                <td><?php echo esc(maThiSinhHienThi($r['soThiSinh'])); ?></td>
                                <td><?php echo esc($r['hoTen']); ?></td>
                                <td><?php echo esc($r['tenTruong']); ?></td>
                                <td><?php echo esc($r['trangThai']); ?></td>
                                <td>
                                    <div class="record-actions">
                                        <?php if ($r['trangThai'] != 'Đã hủy') { ?>
                                            <a class="action-btn action-edit" href="<?php echo esc($url . '&id=' . urlencode($r['maHoSo']) . '&mode=edit'); ?>">Sửa</a>
                                            <a class="action-btn action-delete" href="<?php echo esc($url . '&id=' . urlencode($r['maHoSo']) . '&mode=delete'); ?>">Xóa</a>
                                        <?php } ?>
                                    </div>
                                </td>
                            </tr>
                        <?php } if (!$list || $list->num_rows === 0) { ?>
                            <tr>
                                <td colspan="6"><?php
                                    if (!$coKy) {
                                        echo 'Chưa có kỳ tuyển sinh.';
                                    } elseif ($ky === '') {
                                        echo 'Chọn kỳ tuyển sinh để xem danh sách hồ sơ.';
                                    } else {
                                        echo 'Chưa có hồ sơ phù hợp.';
                                    }
                                ?></td>
                            </tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
        </section>
        <section class="panel" id="nhap-hoc-sinh">
            <h2>Nhập danh sách học sinh</h2>
            <?php if ($ky === '') { ?>
                <p class="muted"><?php echo $coKy ? 'Chọn kỳ tuyển sinh trước khi tải file.' : 'Sở cần thiết lập kỳ tuyển sinh để bạn có thể tải file hồ sơ.'; ?></p>
            <?php } ?>
            <a href="mau/mau_hoso.xlsx" download>Tải file mẫu Excel</a> · <a href="mau/mau_hoso.csv" download>CSV</a>
            <form method="post" action="<?php echo esc($url); ?>" enctype="multipart/form-data" class="upload">
                <?php token(); ?>
                <input type="file" name="excel" accept=".xlsx,.csv" required <?php if ($ky === '') echo 'disabled'; ?>>
                <button name="preview" <?php if ($ky === '') echo 'disabled'; ?>>Tải lên và kiểm tra</button>
            </form>
            <?php
            $imp = $_SESSION['importHS'] ?? null;
            if ($ky !== '' && $imp && $imp['ky'] === $ky) {
                $st = $p->preview($ky, $imp['rows']);
                ?>
                <h3>Bảng xem trước dữ liệu</h3>
                <p><?php echo esc($imp['file']); ?></p>
                <p>Kỳ tuyển sinh nhận hồ sơ <strong><?php echo esc($tenKy); ?></strong></p>
                <div class="scroll">
                    <table>
                        <thead>
                            <tr>
                                <th>Dòng</th>
                                <th>Họ và tên</th>
                                <th>CCCD</th>
                                <th>Ngày sinh</th>
                                <th>Giới tính</th>
                                <th>Trường THCS</th>
                                <th>Đủ điều kiện</th>
                                <th>Trạng thái</th>
                                <th>Lý do</th>
                            </tr>
                        </thead>
                        <tbody>
                            <?php foreach ($imp['rows'] as $j=>$r) { ?>
                                <tr>
                                    <td><?php echo $j+2; ?></td>
                                    <td><?php echo esc($r[0] ?? ''); ?></td>
                                    <td style="white-space:nowrap"><?php echo esc($r[1] ?? ''); ?></td>
                                    <td style="white-space:nowrap"><?php echo esc($r[2] ?? ''); ?></td>
                                    <td>
                                        <?php
                                        $gt = $r[3] ?? '';
                                        if ($gt === '0') {
                                            echo 'Nữ';
                                        } elseif ($gt === '1') {
                                            echo 'Nam';
                                        } elseif ($gt === '2') {
                                            echo 'Khác';
                                        } else {
                                            echo esc($gt);
                                        }
                                        ?>
                                    </td>
                                    <td><?php echo esc($r[4] ?? ''); ?></td>
                                    <td><?php echo esc($r[5] ?? ''); ?></td>
                                    <?php
                                    $status = $st[$j];
                                    $lyDo = '';
                                    if ($status != 'Hợp lệ' && $status != 'Đã có hồ sơ') {
                                        $lyDo = $status;
                                        $status = 'Không hợp lệ';
                                    }
                                    ?>
                                    <td>
                                        <?php echo esc($status); ?>
                                    </td>
                                    <td><?php echo esc($lyDo); ?></td>
                                </tr>
                            <?php } ?>
                        </tbody>
                    </table>
                </div>
                <form method="post" action="<?php echo esc($url . '#nhap-hoc-sinh'); ?>">
                    <?php token(); ?>
                    <input type="hidden" name="kyImport" value="<?php echo esc($ky); ?>">
                    <button name="confirm" onclick="return confirm('Tạo hồ sơ cho tất cả dòng hợp lệ trong kỳ đang chọn?')">Xác nhận tạo hồ sơ hợp lệ</button>
                    <button class="secondary" name="cancelimport">Hủy</button>
                </form>
            <?php } ?>
        </section>
    <?php } ?>
</div>
