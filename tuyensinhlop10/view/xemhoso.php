<?php
// UC03: tra cứu, nhập danh sách, cập nhật và hủy hồ sơ tuyển sinh.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
require_once __DIR__ . '/../controller/cHoSo.php';
$controllerHoSo = new clsCHS();
$danhSachKy = dsKy();
$coKyTuyenSinh = $danhSachKy->num_rows > 0;
$ky = chonKy($danhSachKy, false);
$tenKy = '';
$maHoSo = is_string($_GET['id'] ?? null) ? $_GET['id'] : '';
$cheDo = is_string($_GET['mode'] ?? null) ? $_GET['mode'] : 'view';
// Hỗ trợ đường dẫn hủy hồ sơ đã mở trước khi đổi tên chế độ.
if ($cheDo === 'delete') {
    $cheDo = 'cancel';
}
$tuKhoa = is_string($_GET['ten'] ?? null) ? $_GET['ten'] : '';
$maTruongLoc = is_string($_GET['truong'] ?? null) ? $_GET['truong'] : '';
$urlDanhSach = '?page=hoso&ky=' . urlencode($ky);
$urlNhapHoSo = $urlDanhSach . ($tuKhoa !== '' ? '&ten=' . urlencode($tuKhoa) : '') .
    ($maTruongLoc !== '' ? '&truong=' . urlencode($maTruongLoc) : '');
$thongBao = '';
$urlHoSoDaHuy = '';
$loi = '';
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
            $rows = $controllerHoSo->docTepHoSo($_FILES['excel'] ?? []);
            // Giữ dữ liệu theo kỳ để bước xác nhận dùng đúng danh sách đã xem trước.
            $_SESSION['importHS'] = [
                'ky' => $ky,
                'rows' => $rows,
                'file' => basename($_FILES['excel']['name']),
            ];
            $thongBao = 'Đã tải file. Vui lòng xem bảng kiểm tra dữ liệu.';
        } elseif (isset($_POST['confirm'])) {
            if ($ky === '' || ($_POST['kyImport'] ?? '') !== $ky) {
                throw new Exception('Chọn kỳ tuyển sinh và xem lại dữ liệu trước khi xác nhận tạo hồ sơ.');
            }
            $dotNhap = $_SESSION['importHS'] ?? null;
            if (!$dotNhap || $dotNhap['ky'] !== $ky) {
                throw new Exception('Chưa có danh sách xem trước.');
            }
            $ketQua = $controllerHoSo->taoHoSoTuDanhSach($ky, $dotNhap['rows'], $dotNhap['file']);
            $soHoSoDaTao = $ketQua[0];
            $loiTungDong = $ketQua[1];
            $thongBao = 'Đã tạo ' . $soHoSoDaTao . ' hồ sơ.';
            $loi = implode("; ", $loiTungDong);
            unset($_SESSION['importHS']);
        } elseif (isset($_POST['cancelimport'])) {
            unset($_SESSION['importHS']);
        } elseif (isset($_POST['save'])) {
            if ($ky === '' || $cheDo !== 'edit' || $maHoSo === '') {
                throw new Exception('Chọn hồ sơ cần sửa trong kỳ tuyển sinh.');
            }
            $controllerHoSo->capNhatHoSo($ky, $maHoSo, $_POST);
            $thongBao = 'Cập nhật hồ sơ thành công.';
            $maHoSo = '';
        } elseif (isset($_POST['huy'])) {
            if ($ky === '' || $cheDo !== 'cancel' || $maHoSo === '') {
                throw new Exception('Vui lòng chọn hồ sơ cần hủy.');
            }
            // Giữ lại lý do đã nhập nếu lưu thất bại.
            $lyDoChon = $_POST['lyDoHuy'] ?? '';
            $lyDoNhap = trim($_POST['lyDoKhac'] ?? '');
            $lyDo = $lyDoChon;
            if (!in_array($lyDo, clsCHS::LY_DO_HUY, true)) {
                throw new Exception('Vui lòng chọn lý do hủy.');
            }
            if ($lyDo == 'Khác') {
                $lyDo = $lyDoNhap;
                if ($lyDo == '') {
                    throw new Exception('Vui lòng nhập lý do hủy hồ sơ.');
                }
            }
            $controllerHoSo->huyHoSo($ky, $maHoSo, $lyDo);
            $thongBao = 'Hủy hồ sơ thành công.';
            $urlHoSoDaHuy = $urlDanhSach . '&id=' . urlencode($maHoSo);
            $maHoSo = '';
        }
    }
} catch (Throwable $e) {
    $loi = $e->getMessage();
    if ($cheDo === 'edit' && isset($_POST['save'])) {
        // Giữ lại các ô đã nhập để người dùng sửa tiếp khi lưu thất bại.
        $cacTruongDuocSua = [
            'hoTen', 'ngaySinh', 'gioiTinh', 'maTruong', 'soDienThoai', 'email', 'diaChi',
        ];
        foreach ($cacTruongDuocSua as $truong) {
            if (isset($_POST[$truong]) && is_string($_POST[$truong])) {
                $duLieuSua[$truong] = $_POST[$truong];
            }
        }
    }
    if ($e instanceof mysqli_sql_exception) {
        if ($cheDo === 'cancel' && isset($_POST['huy'])) {
            $loi = 'Hủy hồ sơ không thành công. Vui lòng thử lại.';
        } elseif ($cheDo === 'edit' && isset($_POST['save'])) {
            $loi = 'Cập nhật hồ sơ không thành công. Vui lòng thử lại.';
        } else {
            $loi = 'Không thể lưu dữ liệu. Vui lòng thử lại.';
        }
    }
}
?>


<div class="uc03">
    <?php if ($thongBao != '') { ?>
        <div class="alert success">
            <?php echo esc($thongBao); ?>
            <?php if ($urlHoSoDaHuy !== '') { ?>
                <a href="<?php echo esc($urlHoSoDaHuy); ?>">Xem thông tin hủy</a>
            <?php } ?>
        </div>
    <?php } ?>
    <?php if ($loi != '') { ?>
        <div class="alert error"><?php echo esc($loi); ?></div>
    <?php } ?>
    <?php
    // Tải hồ sơ một lần rồi chuyển dữ liệu cho màn hình chi tiết hoặc hủy.
    if ($ky !== '' && $maHoSo != '') {
        $ketQua = $controllerHoSo->layHoSoTheoMa($ky, $maHoSo);
        $hoSo = mysqli_fetch_assoc($ketQua);
        $urlHoSo = $urlDanhSach . '&id=' . urlencode($maHoSo);
        if ($cheDo === 'cancel') {
            require_once __DIR__ . '/hoso_huy.php';
            hienThiHuyHoSo($hoSo, $urlDanhSach, $loi, $lyDoChon, $lyDoNhap, clsCHS::LY_DO_HUY);
        } else {
            require_once __DIR__ . '/hoso_chitiet.php';
            $choPhepSua = $cheDo === 'edit' && $hoSo && $hoSo['trangThai'] !== 'Đã hủy';
            $danhSachTruong = null;
            if ($choPhepSua) {
                $danhSachTruong = $controllerHoSo->layDanhMucTHCS();
            }
            hienThiChiTietHoSo($hoSo, $urlHoSo, $urlDanhSach, $choPhepSua, $duLieuSua, $danhSachTruong);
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
            <div class="list-head">
                <h2>Danh sách hồ sơ</h2>
                <?php if ($ky !== '') { ?>
                    <a class="btn secondary" href="<?php echo esc($urlNhapHoSo . '&mode=import'); ?>" data-open-dialog="nhap-hoc-sinh" aria-haspopup="dialog">Nhập nhanh</a>
                <?php } else { ?>
                    <button class="secondary" type="button" disabled>Nhập nhanh</button>
                <?php } ?>
            </div>
            <form class="filter" method="get">
                <input type="hidden" name="page" value="hoso">
                <label>Kỳ tuyển sinh
                    <select name="ky" onchange="this.form.requestSubmit()" <?php if (!$coKyTuyenSinh) echo 'disabled'; ?>>
                        <option value=""><?php echo $coKyTuyenSinh ? 'Chọn kỳ tuyển sinh' : 'Chưa có kỳ tuyển sinh'; ?></option>
                        <?php
                        $cacKyHoSo = array_column($danhSachKy->fetch_all(MYSQLI_ASSOC), null, 'maKyTuyenSinh');
                        if (isset($cacKyHoSo[$ky])) $tenKy = nhanNamHoc($cacKyHoSo[$ky]);
                        luaChonKy($cacKyHoSo, $ky);
                        ?>
                    </select>
                </label>
                <label>Tìm kiếm hồ sơ
                    <input name="ten" value="<?php echo esc($tuKhoa); ?>" placeholder="Mã hồ sơ, mã học sinh hoặc họ tên">
                </label>
                <label>Trường THCS
                    <select name="truong">
                        <option value="">Tất cả trường THCS</option>
                        <?php
                        $danhSachTruong = $controllerHoSo->layDanhMucTHCS();
                        while ($r = $danhSachTruong->fetch_assoc()) {
                            ?>
                            <option value="<?php echo esc($r['maTruong']); ?>" <?php if ($maTruongLoc == $r['maTruong']) echo 'selected'; ?>><?php echo esc($r['tenTruong']); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <button type="submit" <?php if (!$coKyTuyenSinh) echo 'disabled'; ?>>Tìm kiếm</button>
                <a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Đặt lại</a>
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
                        $danhSachHoSo = $ky === '' ? null : $controllerHoSo->layDanhSachHoSo($ky, $tuKhoa, $maTruongLoc);
                        while ($danhSachHoSo && ($r = $danhSachHoSo->fetch_assoc())) {
                            ?>
                            <tr>
                                <td><?php echo esc(maHoSoHienThi($r['soHoSo'])); ?></td>
                                <td><?php echo esc(maThiSinhHienThi($r['soThiSinh'])); ?></td>
                                <td><?php echo esc($r['hoTen']); ?></td>
                                <td><?php echo esc($r['tenTruong']); ?></td>
                                <td><?php echo esc($r['trangThai']); ?></td>
                                <td>
                                    <div class="record-actions">
                                        <a class="action-btn" href="<?php echo esc($urlDanhSach . '&id=' . urlencode($r['maHoSo'])); ?>">Xem</a>
                                        <?php if ($r['trangThai'] != 'Đã hủy') { ?>
                                            <a class="action-btn action-edit" href="<?php echo esc($urlDanhSach . '&id=' . urlencode($r['maHoSo']) . '&mode=edit'); ?>">Sửa</a>
                                            <a class="action-btn action-delete" href="<?php echo esc($urlDanhSach . '&id=' . urlencode($r['maHoSo']) . '&mode=cancel'); ?>">Hủy hồ sơ</a>
                                        <?php } ?>
                                    </div>
                                </td>
                            </tr>
                        <?php } if (!$danhSachHoSo || $danhSachHoSo->num_rows === 0) { ?>
                            <tr>
                                <td colspan="6"><?php
                                    if (!$coKyTuyenSinh) {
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
        <?php if ($ky !== '') {
            $moNhap = $cheDo === 'import' || isset($_POST['preview'], $_FILES['excel']) || isset($_POST['confirm']) || isset($_POST['cancelimport']);
            moHopThoai('nhap-hoc-sinh', 'Nhập nhanh hồ sơ học sinh', $urlNhapHoSo, $moNhap, true);
            if ($moNhap && $thongBao !== '') tb($thongBao);
            if ($moNhap && $loi !== '') tb($loi);
        ?>
            <p class="muted">Kỳ tuyển sinh nhận hồ sơ <strong><?php echo esc($tenKy); ?></strong></p>
            <a href="mau/mau_hoso.xlsx" download>Tải file mẫu Excel</a> · <a href="mau/mau_hoso.csv" download>CSV</a>
            <form method="post" action="<?php echo esc($urlNhapHoSo . '&mode=import'); ?>" enctype="multipart/form-data" class="upload">
                <?php token(); ?>
                <input type="file" name="excel" accept=".xlsx,.csv" required <?php if ($ky === '') echo 'disabled'; ?>>
                <button name="preview" <?php if ($ky === '') echo 'disabled'; ?>>Tải lên và kiểm tra</button>
            </form>
            <?php
            $dotNhap = $_SESSION['importHS'] ?? null;
            if ($ky !== '' && $dotNhap && $dotNhap['ky'] === $ky) {
                $ketQuaKiemTra = $controllerHoSo->kiemTraDanhSachNhap($ky, $dotNhap['rows']);
                ?>
                <h3>Bảng xem trước dữ liệu</h3>
                <p><?php echo esc($dotNhap['file']); ?></p>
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
                            <?php foreach ($dotNhap['rows'] as $j=>$r) { ?>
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
                                    $status = $ketQuaKiemTra[$j];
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
                <form method="post" action="<?php echo esc($urlNhapHoSo . '&mode=import'); ?>">
                    <?php token(); ?>
                    <input type="hidden" name="kyImport" value="<?php echo esc($ky); ?>">
                    <button name="confirm" onclick="return confirm('Tạo hồ sơ cho tất cả dòng hợp lệ trong kỳ đang chọn?')">Xác nhận tạo hồ sơ hợp lệ</button>
                    <button class="secondary" name="cancelimport">Hủy</button>
                </form>
            <?php } ?>
        </dialog>
        <?php } ?>
    <?php } ?>
</div>
