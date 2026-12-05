<?php
// UC02: quản lý tài khoản thí sinh và nhân sự.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cNguoiDung.php");
$p = new clsCNguoiDung();
$mode = $_GET['mode'] ?? '';
$id = $_GET['id'] ?? '';
$loai = $_GET['loai'] ?? 'nhansu';
if (!in_array($loai, ['nhansu', 'thisinh', 'tatca'], true)) $loai = 'nhansu';
$capThiSinh = $loai === 'thisinh';
$locTheoKy = $loai !== 'tatca';
$cacKy = ($locTheoKy || $mode === 'batch') ? dsKy()->fetch_all(MYSQLI_ASSOC) : [];
$kyYeuCau = $_GET['ky'] ?? '';
$kyLoc = '';
if ($locTheoKy && in_array($kyYeuCau, array_column($cacKy, 'maKyTuyenSinh'), true)) {
    $kyLoc = $kyYeuCau;
}
$capNhatChiTiet = $mode === 'view' && ($_POST['act'] ?? '') === 'update';
$duLieuSua = [];
if (isset($_POST['save'])) {
    try {
        kiemTraPost();
        if (($_POST['act'] ?? '') === 'save') {
            if ($capThiSinh !== (($_POST['role'] ?? '') === 'TS')) {
                throw new Exception('Chọn vai trò phù hợp với loại tài khoản đang cấp.');
            }
            if ($locTheoKy && $kyYeuCau !== '' && $kyLoc === '') {
                throw new Exception('Kỳ tuyển sinh đã chọn không hợp lệ.');
            }
        }
        $p->save($page, $_POST, $kyLoc);
        if (($_POST['act'] ?? '') === 'delete') {
            tb('Đã xóa tài khoản.');
        } else {
            tb($capNhatChiTiet ? 'Đã cập nhật tài khoản.' : 'Đã lưu thao tác thành công.');
        }
    } catch (Throwable $e) {
        error_log($e->getMessage());
        if ($capNhatChiTiet && ($_POST['id'] ?? '') === $id) {
            $duLieuSua = array_intersect_key(array_filter($_POST, 'is_string'), array_flip(['name', 'role', 'status', 'school']));
        }
        if ($e instanceof mysqli_sql_exception && $e->getCode() === 1062) {
            tb('Tên đăng nhập hoặc chủ tài khoản đã được sử dụng.');
        } else {
            tb($e instanceof mysqli_sql_exception ? 'Không thể lưu: kiểm tra dữ liệu trùng hoặc ràng buộc.' : $e->getMessage());
        }
    }
}
$tuKhoa = trim($_GET['keyword'] ?? '');
$trangThai = $_GET['trangthai'] ?? '';
$toanQuyen = array_diff(['UC03', 'UC22', 'UC02', 'UC01'], $quyen ?? []) === [];
$tenVaiTroUC02 = array();
$ds = $p->getVaiTro();
while ($r = $ds->fetch_assoc()) $tenVaiTroUC02[$r['maVaiTro']] = $r['tenVaiTro'];
$ds = $p->getAllTK($kyLoc, $loai);
$rows = array();
$selected = null;
while ($r = $ds->fetch_assoc()) {
    if ($r['maTaiKhoan'] == $id) $selected = $r;
    if ($loai == 'thisinh' && !$r['maThiSinh']) continue;
    if ($loai == 'nhansu' && !$r['maNhanSu']) continue;
    if ($trangThai != '' && $r['trangThai'] != $trangThai) continue;
    $chuoi = maTaiKhoanHienThi($r['soTaiKhoan']) . ' ' . $r['maTaiKhoan'] . ' ' . $r['tenDangNhap'] . ' ' . $r['tenDangNhapCu'] . ' ' . $r['hoTen'] . ' ' . $r['maThiSinh'] . ' ' . $r['maNhanSu'];
    if ($r['soThiSinh'] !== null) $chuoi .= ' ' . maThiSinhHienThi($r['soThiSinh']);
    if ($tuKhoa != '' && (function_exists('mb_stripos') ? mb_stripos($chuoi, $tuKhoa, 0, 'UTF-8') : stripos($chuoi, $tuKhoa)) === false) continue;
    $rows[] = $r;
}
$urlDanhSach = '?page=nguoidung&loai=' . urlencode($loai);
$thamSoKy = $kyLoc === '' ? '' : '&ky=' . urlencode($kyLoc);
$url = $urlDanhSach . $thamSoKy;
$coTheSua = $selected && $selected['maTaiKhoan'] != $_SESSION['maTaiKhoan'] && ($selected['maVaiTro'] != 'ADMIN' || $toanQuyen);
$laThiSinh = $selected !== null && $selected['maThiSinh'] !== null;
$vaiTroHopLe = [];
if ($selected) {
    foreach ($tenVaiTroUC02 as $maVaiTro => $tenVaiTro) {
        if (($maVaiTro === 'TS') === $laThiSinh && ($maVaiTro !== 'ADMIN' || $toanQuyen)) {
            $vaiTroHopLe[$maVaiTro] = $tenVaiTro;
        }
    }
    $vaiTroHopLe[$selected['maVaiTro']] = $selected['tenVaiTro'];
}
if (isset($_POST['save']) && !$capNhatChiTiet) $mode = '';
$quyenHienTai = array();
if ($mode === 'quyen' && $coTheSua && $toanQuyen && $selected['maVaiTro'] === 'ADMIN') {
    $db = new clsKetNoi();
    $con = $db->moketnoi();
    try {
        $maTK = q($con, $selected['maTaiKhoan']);
        $sql = "SELECT maQuyen FROM TaiKhoanQuyen WHERE maTaiKhoan=$maTK";
        $dsQuyen = $con->query($sql);
        while ($r = $dsQuyen->fetch_assoc()) $quyenHienTai[] = $r['maQuyen'];
    } finally {
        $db->dongketnoi($con);
    }
}
?>
<style>
    /* CSS riêng UC02: tab tài khoản và khoảng cách thao tác. */
    .uc02 .tabs { display: flex; gap: 16px; flex-wrap: wrap; border-bottom: 1px solid #dfe6ef; margin-bottom: 16px; }
    .uc02 .tabs a { padding: 9px 4px; border-bottom: 2px solid transparent; }
    .uc02 .tabs .active { font-weight: bold; border-color: #19579b; }
    .uc02 .actions a { margin-right: 9px; }
    .uc02 .form-box form { margin-bottom: 0; }
    .uc02 #truong-quan-ly[hidden] { display: none; }
    .uc02 input:disabled, .uc02 select:disabled { background-color: #f4f6f9; color: #475569; opacity: 1; cursor: default; }
</style>
<div class="uc02">
    <h1>Quản lý người dùng</h1>
    <?php if ($mode == 'batch' || $mode == 'create' || ($coTheSua && ($mode == 'status' || ($mode == 'quyen' && $toanQuyen && $selected['maVaiTro'] == 'ADMIN')))) { ?>
        <div class="form-box">
            <?php if ($mode == 'batch') { ?>
                <form class="panel" method="post">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="batch">
                    <h3>Cấp tài khoản thí sinh theo kỳ tuyển sinh</h3>
                    <label>Kỳ tuyển sinh
                        <select name="ky" required>
                            <?php foreach ($cacKy as $k) { ?>
                                <option value="<?php echo esc($k['maKyTuyenSinh']); ?>" <?php if ($k['maKyTuyenSinh'] === $kyLoc) echo 'selected'; ?>><?php echo esc($k['tenKyTuyenSinh']); ?></option>
                            <?php } ?>
                        </select>
                    </label>
                    <label>Mật khẩu ban đầu (ít nhất 8 ký tự)
                        <input type="password" name="pass" minlength="8" required>
                    </label>
                    <button name="save" value="1">Cấp tài khoản hàng loạt</button>
                    <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                </form>
            <?php } elseif ($mode == 'create') { ?>
                <form class="panel" method="POST">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="save">
                    <h3><?php echo $capThiSinh ? 'Cấp tài khoản thí sinh' : 'Cấp tài khoản nhân sự'; ?></h3>
                    <label>Tên đăng nhập
                        <input id="ten-dang-nhap-tu-dong" placeholder="Tự lấy theo mã chủ tài khoản" disabled>
                    </label>

                    <label>Mật khẩu
                        <input type="password" name="pass" minlength="8" autocomplete="new-password" required>
                    </label>

                    <label>Vai trò
                        <?php if ($capThiSinh) { ?>
                            <input type="hidden" name="role" value="TS">
                            <input disabled value="<?php echo esc($tenVaiTroUC02['TS'] ?? 'Thí sinh/Phụ huynh'); ?>">
                        <?php } else { ?>
                            <select name="role" required>
                                <?php foreach ($tenVaiTroUC02 as $maVaiTro => $tenVaiTro) {
                                    if ($maVaiTro === 'TS' || (!$toanQuyen && $maVaiTro === 'ADMIN')) continue;
                                    ?>
                                    <option value="<?php echo esc($maVaiTro); ?>">
                                        <?php echo esc($tenVaiTro . ' (' . $maVaiTro . ')'); ?>
                                    </option>
                                <?php } ?>
                            </select>
                        <?php } ?>
                    </label>

                    <label>Chủ tài khoản
                        <select id="chu-tai-khoan" name="owner" required>
                            <option value=""><?php echo $capThiSinh ? 'Chọn thí sinh' : 'Chọn nhân sự'; ?></option>
                            <?php
                            $dsChon = $p->getChuTaiKhoan($capThiSinh, $kyLoc);
                            while ($chon = mysqli_fetch_assoc($dsChon)) {
                                $ten = $capThiSinh ? maThiSinhHienThi($chon['soThiSinh']) : $chon['id'];
                            ?>
                                <option value="<?php echo esc($chon['id']); ?>" data-login="<?php echo esc($ten); ?>">
                                    <?php echo esc($chon['ten'] . ' (' . $ten . ')'); ?>
                                </option>
                            <?php } ?>
                        </select>
                    </label>

                    <?php if (!$capThiSinh) { ?>
                        <label>Trường quản lý (chỉ vai trò THPT)
                            <select name="school">
                                <option value="">— Chọn —</option>
                                <?php
                                $dsChon = $p->getTruongTHPT();
                                while ($chon = mysqli_fetch_assoc($dsChon)) {
                                ?>
                                    <option value="<?php echo esc($chon['maTruong']); ?>">
                                        <?php echo esc($chon['tenTruong'] . ' (' . $chon['maTruong'] . ')'); ?>
                                    </option>
                                <?php } ?>
                            </select>
                        </label>
                    <?php } ?>

                    <button type="submit" name="save" value="1">Tạo tài khoản</button>
                    <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                </form>
                <script>
                    (() => {
                        const owner = document.getElementById('chu-tai-khoan');
                        const login = document.getElementById('ten-dang-nhap-tu-dong');
                        const syncLogin = () => {
                            login.value = owner.selectedOptions[0]?.dataset.login ?? '';
                        };
                        owner.addEventListener('change', syncLogin);
                        syncLogin();
                    })();
                </script>

            <?php } elseif ($mode == 'status') { ?>
                <form class="panel" method="POST" onsubmit="return confirm('Bạn có chắc chắn muốn thực hiện thao tác này?')">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="status">

                    <label>Khóa / mở khóa tài khoản
                        <input type="hidden" name="id" value="<?php echo esc($selected['maTaiKhoan']); ?>">
                        <input value="<?php echo esc($selected['hoTen'] . ' (' . $selected['tenDangNhap'] . ')'); ?>" disabled>
                    </label>

                    <button type="submit" name="save" value="1">Đổi trạng thái</button>
                    <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                </form>

            <?php } elseif ($mode == 'quyen' && $toanQuyen && $selected['maVaiTro'] == 'ADMIN') { ?>
                <form class="panel" method="POST">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="quyen">
                    <h3>Cấp quyền quản trị viên</h3>
                    <label>Tài khoản ADMIN
                        <input type="hidden" name="id" value="<?php echo esc($selected['maTaiKhoan']); ?>">
                        <input value="<?php echo esc($selected['hoTen'] . ' (' . $selected['tenDangNhap'] . ')'); ?>" disabled>
                    </label>
                    <p>Chọn toàn bộ quyền muốn cấp lại. Quyền đăng nhập được giữ mặc định.</p>
                    <p><label><input type="checkbox" name="UC02" value="1" <?php if (in_array('UC02', $quyenHienTai)) echo 'checked'; ?>> Quản lý người dùng</label></p>
                    <p><label><input type="checkbox" name="UC03" value="1" <?php if (in_array('UC03', $quyenHienTai)) echo 'checked'; ?>> Quản lý hồ sơ tuyển sinh</label></p>
                    <p><label><input type="checkbox" name="UC22" value="1" <?php if (in_array('UC22', $quyenHienTai)) echo 'checked'; ?>> Quản lý nhân sự</label></p>
                    <button name="save" value="1">Lưu quyền</button>
                    <a class="btn secondary" href="<?php echo esc($url); ?>">Hủy</a>
                </form>
            <?php } ?>
        </div>
    <?php } elseif ($mode === 'view' && $selected) { ?>
        <?php
        $vaiTroChon = $duLieuSua['role'] ?? $selected['maVaiTro'];
        if (!isset($vaiTroHopLe[$vaiTroChon])) $vaiTroChon = $selected['maVaiTro'];
        $trangThaiChon = $duLieuSua['status'] ?? $selected['trangThai'];
        if (!in_array($trangThaiChon, clsMNguoiDung::TRANG_THAI, true)) $trangThaiChon = $selected['trangThai'];
        $truongChon = $duLieuSua['school'] ?? $selected['maTruong'];
        $chonTruongTHPT = $coTheSua && isset($vaiTroHopLe['THPT']);
        $truongTHPT = [];
        if ($chonTruongTHPT) {
            $dsTruong = $p->getTruongTHPT();
            while ($truong = $dsTruong->fetch_assoc()) $truongTHPT[$truong['maTruong']] = $truong['tenTruong'];
            if ($selected['maTruong'] && !isset($truongTHPT[$selected['maTruong']])) {
                $truongTHPT[$selected['maTruong']] = $selected['maTruong'];
            }
        }
        ?>
        <form class="panel" method="post">
            <?php if ($coTheSua) { ?>
                <?php token(); ?>
                <input type="hidden" name="act" value="update">
                <input type="hidden" name="id" value="<?php echo esc($selected['maTaiKhoan']); ?>">
            <?php } ?>
            <div class="list-head">
                <h2>Chi tiết tài khoản</h2>
            </div>
            <div class="fields">
                <label>Mã tài khoản
                    <input disabled value="<?php echo esc(maTaiKhoanHienThi($selected['soTaiKhoan'])); ?>">
                </label>
                <label>Tên đăng nhập
                    <input disabled value="<?php echo esc($selected['tenDangNhap']); ?>">
                </label>
                <label>Mật khẩu mới
                    <input type="password" name="pass" minlength="8" autocomplete="new-password" placeholder="Để trống để giữ mật khẩu hiện tại" <?php if (!$coTheSua) echo 'disabled'; ?>>
                </label>
                <label>Họ và tên
                    <input name="name" required maxlength="100" value="<?php echo esc($duLieuSua['name'] ?? $selected['hoTen']); ?>" <?php if (!$coTheSua) echo 'disabled'; ?>>
                </label>
                <label>Vai trò
                    <select id="vai-tro-tai-khoan" name="role" required <?php if (!$coTheSua) echo 'disabled'; ?>>
                        <?php foreach ($vaiTroHopLe as $maVaiTro => $tenVaiTro) { ?>
                            <option value="<?php echo esc($maVaiTro); ?>" <?php if ($maVaiTro === $vaiTroChon) echo 'selected'; ?>><?php echo esc($tenVaiTro); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <?php if ($laThiSinh) { ?>
                    <label>Mã thí sinh
                        <input disabled value="<?php echo esc(maThiSinhHienThi($selected['soThiSinh'])); ?>">
                    </label>
                    <label>Trường THCS
                        <input disabled value="<?php echo esc($p->getTruongTHCS($selected['maThiSinh'], $kyLoc)); ?>">
                    </label>
                <?php } else { ?>
                    <label>Mã nhân sự
                        <input disabled value="<?php echo esc($selected['maNhanSu']); ?>">
                    </label>
                    <?php if ($chonTruongTHPT) { ?>
                        <label id="truong-quan-ly">Trường quản lý (vai trò THPT)
                            <select name="school">
                                <option value="">— Chọn trường —</option>
                                <?php foreach ($truongTHPT as $maTruong => $tenTruong) { ?>
                                    <option value="<?php echo esc($maTruong); ?>" <?php if ($maTruong === $truongChon) echo 'selected'; ?>><?php echo esc($tenTruong); ?></option>
                                <?php } ?>
                            </select>
                        </label>
                    <?php } ?>
                <?php } ?>
                <label>Trạng thái
                    <select name="status" required <?php if (!$coTheSua) echo 'disabled'; ?>>
                        <?php foreach (clsMNguoiDung::TRANG_THAI as $tt) { ?>
                            <option value="<?php echo esc($tt); ?>" <?php if ($tt === $trangThaiChon) echo 'selected'; ?>><?php echo esc($tt); ?></option>
                        <?php } ?>
                    </select>
                </label>
            </div>
            <p>
                <?php if ($coTheSua) { ?><button type="submit" name="save" value="1">Cập nhật</button><?php } ?>
                <?php if ($coTheSua && $toanQuyen && $selected['maVaiTro'] === 'ADMIN') { ?>
                    <a class="btn secondary" href="<?php echo esc($url . '&id=' . urlencode($selected['maTaiKhoan']) . '&mode=quyen'); ?>">Cấp quyền</a>
                <?php } ?>
                <a class="btn secondary" href="<?php echo esc($url); ?>">Quay lại</a>
            </p>
        </form>
        <?php if ($chonTruongTHPT) { ?>
            <script>
                (() => {
                    const role = document.getElementById('vai-tro-tai-khoan');
                    const school = document.getElementById('truong-quan-ly');
                    const select = school.querySelector('select');
                    const syncSchool = () => {
                        const isSchoolRole = role.value === 'THPT';
                        school.hidden = !isSchoolRole;
                        select.disabled = !isSchoolRole;
                        select.required = isSchoolRole;
                    };
                    role.addEventListener('change', syncSchool);
                    syncSchool();
                })();
            </script>
        <?php } ?>
    <?php } else { ?>
        <section class="panel">
            <div class="list-head">
                <h2>Danh sách tài khoản</h2>
                <div><a class="btn" href="<?php echo esc($url . '&mode=create'); ?>">Cấp tài khoản</a> <?php if ($loai != 'nhansu') { ?><a class="btn secondary" href="<?php echo esc($url . '&mode=batch'); ?>">Cấp tài khoản hàng loạt</a><?php } ?></div>
            </div>
            <div class="tabs">
                <?php foreach (array('nhansu' => 'Tài khoản nhân sự', 'thisinh' => 'Tài khoản thí sinh', 'tatca' => 'Tất cả tài khoản') as $key => $label) {
                    $urlTab = '?page=nguoidung&loai=' . $key . ($key === 'tatca' ? '' : $thamSoKy);
                    ?>
                    <a class="<?php if ($loai == $key) echo 'active'; ?>" href="<?php echo esc($urlTab); ?>"><?php echo esc($label); ?></a>
                <?php } ?>
            </div>
            <form method="get" class="filter">
                <input type="hidden" name="page" value="nguoidung"><input type="hidden" name="loai" value="<?php echo esc($loai); ?>">
                <?php if ($locTheoKy) {
                    $nhanKyMacDinh = !$cacKy ? 'Chưa có kỳ tuyển sinh' : ($capThiSinh ? 'Tất cả kỳ tuyển sinh' : 'Quản trị viên (không theo kỳ)');
                    ?>
                    <label>Kỳ tuyển sinh
                        <select name="ky" onchange="this.form.requestSubmit()" <?php if (!$cacKy) echo 'disabled'; ?>>
                            <option value=""><?php echo esc($nhanKyMacDinh); ?></option>
                            <?php foreach ($cacKy as $k) { ?>
                                <option value="<?php echo esc($k['maKyTuyenSinh']); ?>" <?php if ($k['maKyTuyenSinh'] === $kyLoc) echo 'selected'; ?>><?php echo esc($k['tenKyTuyenSinh']); ?></option>
                            <?php } ?>
                        </select>
                    </label>
                <?php } ?>
                <label>Tìm kiếm<input name="keyword" placeholder="Mã, họ tên hoặc tên đăng nhập" value="<?php echo esc($tuKhoa); ?>"></label>
                <label>Trạng thái<select name="trangthai">
                        <option value="">Tất cả</option><?php foreach (clsMNguoiDung::TRANG_THAI as $tt) { ?><option <?php if ($trangThai == $tt) echo 'selected'; ?>><?php echo esc($tt); ?></option><?php } ?>
                    </select></label>
                <button type="submit"><?php echo $loai === 'thisinh' ? 'Lọc' : 'Tìm kiếm'; ?></button><a class="btn secondary" href="<?php echo esc($urlDanhSach); ?>">Đặt lại</a>
            </form>
            <div class="tablewrap">
                <table>
                    <thead>
                        <tr>
                            <th>STT</th>
                            <th>Mã tài khoản</th>
                            <th>Tên đăng nhập</th>
                            <th>Họ và tên</th>
                            <th>Vai trò</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <?php if (!$rows) { ?><tr>
                                <td colspan="7" class="muted">Không tìm thấy tài khoản.</td>
                            </tr><?php } ?>
                        <?php foreach ($rows as $i => $r) {
                            $link = $url . '&id=' . urlencode($r['maTaiKhoan']);
                            $suaDong = $r['maTaiKhoan'] !== $_SESSION['maTaiKhoan'] && ($r['maVaiTro'] !== 'ADMIN' || $toanQuyen);
                            ?>
                            <tr>
                                <td><?php echo $i + 1; ?></td>
                                <td><?php echo esc(maTaiKhoanHienThi($r['soTaiKhoan'])); ?></td>
                                <td><?php echo esc($r['tenDangNhap']); ?></td>
                                <td><?php echo esc($r['hoTen']); ?></td>
                                <td><?php echo esc($r['tenVaiTro']); ?></td>
                                <td><?php echo esc($r['trangThai']); ?></td>
                                <td>
                                    <div class="record-actions">
                                        <?php if ($suaDong) { ?>
                                            <a class="action-btn" href="<?php echo esc($link . '&mode=view'); ?>">Sửa</a>
                                            <form method="post" action="<?php echo esc($url); ?>" onsubmit="return confirm('Xóa tài khoản này?')">
                                                <?php token(); ?>
                                                <input type="hidden" name="act" value="delete">
                                                <input type="hidden" name="id" value="<?php echo esc($r['maTaiKhoan']); ?>">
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
                    </tbody>
                </table>
            </div>
            <p class="muted">Số tài khoản hiển thị: <?php echo count($rows); ?></p>
        </section>
    <?php } ?>
</div>
