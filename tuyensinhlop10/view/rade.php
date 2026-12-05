<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cHoiDong.php");
$p = new clsCHoiDong();
include("view/so_chung.php");
// UC15, UC20, UC21, UC24
$loai = array('rade' => 'Ra đề', 'coithi' => 'Coi thi', 'chamthi' => 'Chấm thi', 'hdpk' => 'Phúc khảo');
$loai = $loai[$page];

// Chỉ bật tính năng lọc và xem chi tiết cho Ra đề và Chấm thi
$isAdvancedPage = in_array($page, ['rade', 'chamthi'], true);
$hasSiteRoom = in_array($page, ['chamthi', 'coithi'], true);
$hasRoomColumn = $page !== 'rade';
$assignmentColumnCount = 1 + ($isAdvancedPage ? 2 : 0) + 2
    + ($hasSiteRoom ? 1 : 0) + ($hasRoomColumn ? 1 : 0) + 3;

$monLoc = $isAdvancedPage && isset($_GET['subject']) && is_string($_GET['subject'])
    ? trim($_GET['subject'])
    : '';
$maNhanSuChiTiet = $isAdvancedPage && isset($_GET['member']) && is_string($_GET['member'])
    ? trim($_GET['member'])
    : '';

$monOptions = array();
$dsMon = $p->getMonThi($ky);
while ($mon = mysqli_fetch_assoc($dsMon)) {
    $monOptions[] = $mon;
}

$hoiDongOptions = array();
$nhanSuOptions = array();
$phongThiOptions = array();
$dsHoiDong = $p->getAllHD($ky, $loai);
while ($hoiDong = mysqli_fetch_assoc($dsHoiDong)) {
    $hoiDongOptions[] = $hoiDong;
}
$dsNhanSu = $p->getNhanSu();
while ($nhanSu = mysqli_fetch_assoc($dsNhanSu)) {
    $nhanSuOptions[] = $nhanSu;
}
$dsPhongThi = $p->getPhongThi($ky);
while ($phongThi = mysqli_fetch_assoc($dsPhongThi)) {
    $phongThiOptions[] = $phongThi;
}
?>
<?php if ($isAdvancedPage) { ?>
<form class="panel tools" method="get">
    <input type="hidden" name="page" value="<?php echo esc($page); ?>">
    <input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
    <label><?php echo $page === 'chamthi' ? 'Môn chấm' : 'Môn thi'; ?>
        <select name="subject">
            <option value="">Tất cả</option>
            <?php foreach ($monOptions as $mon) { ?>
                <option value="<?php echo esc($mon['maMonThi']); ?>"
                    <?php echo $monLoc === $mon['maMonThi'] ? 'selected' : ''; ?>>
                    <?php echo esc($mon['tenMonThi']); ?> (<?php echo esc($mon['maMonThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
    <button type="submit">Tra cứu</button>
</form>
<?php
    if ($maNhanSuChiTiet !== '') {
        $chiTietPhanCong = $page === 'rade'
            ? $p->getPhanCongRaDeNhanSu($ky, $maNhanSuChiTiet)
            : $p->getPhanCongChamThiNhanSu($ky, $maNhanSuChiTiet);
        $dongDau = mysqli_fetch_assoc($chiTietPhanCong);
?>
<section class="panel" id="member-details">
    <h2><?php echo $page === 'rade' ? 'Thông tin thành viên hội đồng' : 'Thông tin giáo viên chấm thi'; ?></h2>
    <?php if (!$dongDau) { ?>
        <p class="muted">Không tìm thấy nhân sự được phân công trong kỳ tuyển sinh này.</p>
    <?php } else { ?>
        <p><strong><?php echo $page === 'chamthi' ? 'Mã giáo viên:' : 'Mã cán bộ:'; ?></strong> <?php echo esc($dongDau['maNhanSu']); ?></p>
        <p><strong><?php echo $page === 'chamthi' ? 'Giáo viên:' : 'Họ tên:'; ?></strong> <?php echo esc($dongDau['hoTen']); ?></p>
        <p><strong><?php echo $page === 'rade' ? 'Các môn được phân công ra đề:' : 'Môn chấm, điểm thi và phòng thi được phân công:'; ?></strong></p>
        <ul>
            <li>
                <?php echo esc($dongDau['tenMonThi']); ?> (<?php echo esc($dongDau['maMonThi']); ?>)
                <?php if ($page === 'chamthi') { ?>
                    — <?php echo esc($dongDau['tenDiemThi'] ?? ''); ?> (<?php echo esc($dongDau['maDiemThi'] ?? ''); ?>)
                    — Phòng: <?php echo esc($dongDau['tenPhongThi'] ?? ''); ?> (<?php echo esc($dongDau['maPhongThi'] ?? ''); ?>)
                <?php } ?>
            </li>
            <?php while ($mon = mysqli_fetch_assoc($chiTietPhanCong)) { ?>
                <li>
                    <?php echo esc($mon['tenMonThi']); ?> (<?php echo esc($mon['maMonThi']); ?>)
                    <?php if ($page === 'chamthi') { ?>
                        — <?php echo esc($mon['tenDiemThi'] ?? ''); ?> (<?php echo esc($mon['maDiemThi'] ?? ''); ?>)
                        — Phòng: <?php echo esc($mon['tenPhongThi'] ?? ''); ?> (<?php echo esc($mon['maPhongThi'] ?? ''); ?>)
                    <?php } ?>
                </li>
            <?php } ?>
        </ul>
    <?php } ?>
</section>
<?php
    }
}
?>
<div class="panel tablewrap">
    <h2>Danh sách hội đồng</h2>
    <?php $kqBang = $p->getAllHD($ky, $loai); ?>
    <table>
        <tr>
            <th>Mã hội đồng</th>
            <th>Tên</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="3" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maHoiDong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenHoiDong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST">
    <h2>Tạo hội đồng</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="council">

    <label>Tên hội đồng
        <input type="text" name="name" value="" required>
    </label>

    <button type="submit" name="save" value="1">Tạo hội đồng</button>
</form>

<div class="panel tablewrap">
    <h2><?php
        if ($page === 'rade') {
            echo 'Danh sách thành viên được phân công ra đề';
        } elseif ($page === 'chamthi') {
            echo 'Danh sách giáo viên, môn, điểm thi và phòng được phân công chấm thi';
        } elseif ($page === 'coithi') {
            echo 'Danh sách nhân sự, môn, điểm thi và phòng được phân công coi thi';
        } else {
            echo 'Danh sách phân công';
        }
    ?></h2>
    <?php $kqBang = $p->getPhanCong($ky, $loai, $monLoc, $isAdvancedPage); ?>
    <table>
        <tr>
            <th>Mã phân công</th>
            <?php if ($isAdvancedPage) { ?><th>Mã cán bộ</th><?php } ?>
            <?php if ($isAdvancedPage) { ?><th>Hội đồng</th><?php } ?>
            <th><?php echo $page === 'chamthi' ? 'Giáo viên' : 'Nhân sự'; ?></th>
            <th><?php echo $page === 'chamthi' ? 'Môn chấm' : 'Môn'; ?></th>
            <?php if ($hasSiteRoom) { ?><th>Điểm thi</th><?php } ?>
            <?php if ($hasRoomColumn) { ?><th>Phòng</th><?php } ?>
            <th>Vai trò</th>
            <th>Trạng thái</th>
            <th>Thao tác</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="<?php echo $assignmentColumnCount; ?>" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maPhanCong'] ?? "—"); ?></td>
                <?php if ($isAdvancedPage) { ?><td><?php echo esc($dong['maNhanSu'] ?? "—"); ?></td><?php } ?>
                <?php if ($isAdvancedPage) { ?><td><?php echo esc(($dong['tenHoiDong'] ?? "—") . ' (' . ($dong['maHoiDong'] ?? '—') . ')'); ?></td><?php } ?>
                <td><?php echo esc($dong['hoTen'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenMonThi'] ?? "—"); ?></td>
                <?php if ($hasSiteRoom) { ?>
                <td><?php echo esc(($dong['tenDiemThi'] ?? '') !== '' ? $dong['tenDiemThi'] . ' (' . $dong['maDiemThi'] . ')' : ($dong['maDiemThi'] ?? "—")); ?></td>
                <?php } ?>
                <?php if ($hasRoomColumn) { ?>
                <td><?php echo esc(($dong['tenPhongThi'] ?? '') !== '' ? $dong['tenPhongThi'] . ' (' . $dong['maPhongThi'] . ')' : ($dong['maPhongThi'] ?? "—")); ?></td>
                <?php } ?>
                <td><?php echo esc($dong['vaiTro'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
                
                <!-- CỘT THAO TÁC -->
                <td style="white-space: nowrap;">
                    <?php if ($isAdvancedPage) {
                        $urlChiTiet = '?page=' . urlencode($page) . '&ky=' . urlencode($ky);
                        if ($monLoc !== '') {
                            $urlChiTiet .= '&subject=' . urlencode($monLoc);
                        }
                        $urlChiTiet .= '&member=' . urlencode($dong['maNhanSu']) . '#member-details';
                    ?>
                        <a href="<?php echo esc($urlChiTiet); ?>" style="margin-right: 8px;">Xem</a>
                    <?php } ?>
                    
                    <?php if ($dong['trangThai'] !== 'Đã hủy') { ?>
                    <!-- Nút Cập nhật -->
                    <a href="#" class="action-btn" style="color: #19579b; margin-right: 8px;" onclick="showEditForm('<?php echo esc($dong['maPhanCong']); ?>', this); return false;">Cập nhật</a>
                    
                    <!-- Nút Hủy/Xóa (Dùng Form ẩn + confirm) -->
                    <form method="post" style="display:inline;" onsubmit="return confirm('<?php echo $page === 'coithi' || $page === 'hdpk' ? 'Bạn có chắc chắn muốn HỦY phân công này?' : 'Bạn có chắc chắn muốn XÓA phân công này?'; ?>');">
                        <?php token(); ?>
                        <input type="hidden" name="save" value="1">
                        <input type="hidden" name="act" value="cancel">
                        <input type="hidden" name="id" value="<?php echo esc($dong['maPhanCong']); ?>">
                        <button type="submit" class="action-btn action-delete" style="color: #a52b2b;"><?php echo $page === 'coithi' || $page === 'hdpk' ? 'Hủy' : 'Xóa'; ?></button>
                    </form>
                    <?php } else { ?>
                        <span class="muted" style="font-size: 12px;">(Đã hủy)</span>
                    <?php } ?>
                </td>
            </tr>
        <?php } ?>
    </table>
</div>

<!-- FORM PHÂN CÔNG (Luôn hiện) -->
<form class="panel so-form" method="POST" <?php if ($isAdvancedPage) { ?>
    data-specialty-assignment="1"
    data-teacher-label="<?php echo $page === 'chamthi' ? 'giáo viên chấm' : 'nhân sự ra đề'; ?>"
    data-subject-label="<?php echo $page === 'chamthi' ? 'môn chấm' : 'môn ra đề'; ?>"
<?php } ?>>
    <h2><?php echo $page === 'chamthi' ? 'Phân công giáo viên chấm thi' : 'Phân công nhân sự'; ?></h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="assign">

    <label>Hội đồng
        <select name="council">
            <?php
        $dsChon = $p->getAllHD($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maHoiDong']); ?>">
                    <?php echo esc($chon['tenHoiDong']); ?> (<?php echo esc($chon['maHoiDong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label><?php echo $page === 'chamthi' ? 'Tên giáo viên chấm' : 'Nhân sự'; ?>
        <select name="staff" required>
            <?php
        $dsChon = $p->getNhanSu();
        if (in_array($page, ['rade', 'chamthi'], true)) {
            $teacherLabel = $page === 'chamthi' ? 'giáo viên chấm' : 'nhân sự ra đề';
            echo '<option value="" selected>Chọn ' . esc($teacherLabel) . '</option>';
        }
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maNhanSu']); ?>" data-major="<?php echo esc($chon['maChuyenMon'] ?? ''); ?>" data-major-name="<?php echo esc($chon['tenChuyenMon'] ?? ''); ?>">
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maNhanSu']); ?>)
                    <?php if (!empty($chon['tenChuyenMon'])) { ?> — <?php echo esc($chon['tenChuyenMon']); ?><?php } ?>
                </option>
            <?php } ?>
        </select>
    </label>

    <label><?php echo $page === 'chamthi' ? 'Môn chấm (theo chuyên môn)' : 'Môn thi'; ?>
        <select name="subject" required>
            <?php if (in_array($page, ['rade', 'chamthi'], true)) { ?>
                <option value=""><?php echo $page === 'chamthi' ? 'Chọn môn chấm' : 'Chọn môn ra đề'; ?></option>
            <?php } ?>
            <?php
        $dsChon = $p->getMonThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maMonThi']); ?>" data-major="<?php echo esc($chon['maChuyenMon'] ?? ''); ?>">
                    <?php echo esc($chon['tenMonThi']); ?> (<?php echo esc($chon['maMonThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php if ($page === 'chamthi') { ?>
    <label>Điểm thi | Phòng thi
        <select name="room" required>
            <option value="">Chọn điểm thi và phòng thi</option>
            <?php foreach ($phongThiOptions as $phongThi) { ?>
                <option value="<?php echo esc($phongThi['maPhongThi']); ?>">
                    <?php echo esc($phongThi['tenDiemThi']); ?> (<?php echo esc($phongThi['maDiemThi']); ?>) |
                    <?php echo esc($phongThi['tenPhongThi']); ?> (<?php echo esc($phongThi['maPhongThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php } elseif ($page === 'coithi') { ?>
    <label>Điểm thi | Phòng thi
        <select name="room" required>
            <option value="">Chọn điểm thi và phòng thi</option>
            <?php foreach ($phongThiOptions as $phongThi) { ?>
                <option value="<?php echo esc($phongThi['maPhongThi']); ?>">
                    <?php echo esc($phongThi['tenDiemThi']); ?> (<?php echo esc($phongThi['maDiemThi']); ?>) |
                    <?php echo esc($phongThi['tenPhongThi']); ?> (<?php echo esc($phongThi['maPhongThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php } ?>
    <label>Vai trò trong hội đồng
        <input type="text" name="role" value="" required>
    </label>

    <button type="submit" name="save" value="1">Lưu phân công</button>
</form>

<!-- FORM CẬP NHẬT (Mặc định ẩn) -->
<div id="form-cap-nhat" class="panel so-form" style="display: none; border: 2px solid #19579b;">
    <h2>Cập nhật phân công</h2>
    <form method="POST" <?php if ($page === 'chamthi') { ?>data-specialty-assignment="1" data-teacher-label="giáo viên chấm" data-subject-label="môn chấm"<?php } ?>>
        <?php token(); ?>
        <input type="hidden" name="act" value="update">
        <input type="hidden" name="save" value="1">

        <label>Phân công cần sửa
            <select name="id" id="edit-id" required>
                <?php
                $dsChon = $p->getPhanCong($ky, $loai);
                while ($chon = mysqli_fetch_assoc($dsChon)) {
                ?>
                    <option value="<?php echo esc($chon['maPhanCong']); ?>"
                        data-council="<?php echo esc($chon['maHoiDong'] ?? ''); ?>"
                        data-staff="<?php echo esc($chon['maNhanSu'] ?? ''); ?>"
                        data-subject="<?php echo esc($chon['maMonThi'] ?? ''); ?>"
                        data-room="<?php echo esc($chon['maPhongThi'] ?? ''); ?>"
                        data-role="<?php echo esc($chon['vaiTro'] ?? ''); ?>">
                        <?php
                        echo esc($chon['hoTen'] . ' (' . $chon['maPhanCong'] . ')');
                        if ($hasSiteRoom) {
                            echo esc(' — ' . ($chon['tenDiemThi'] ?? 'Chưa có điểm thi') . ' / ' . ($chon['tenPhongThi'] ?? 'Chưa có phòng'));
                        }
                        ?>
                    </option>
                <?php } ?>
            </select>
        </label>
        
        <div id="edit-fields">
            <?php if ($page === 'rade') { ?>
                <input type="hidden" name="council" value="">
                <input type="hidden" name="staff" value="">
                <input type="hidden" name="role" value="">
                <label>Môn ra đề
                    <select name="subject">
                        <option value="">Chọn môn ra đề</option>
                        <?php foreach ($monOptions as $mon) { ?>
                            <option value="<?php echo esc($mon['maMonThi']); ?>"><?php echo esc($mon['tenMonThi']); ?></option>
                        <?php } ?>
                    </select>
                </label>
            <?php } else { ?>
                <label>Hội đồng
                    <select name="council">
                        <?php foreach ($hoiDongOptions as $hoiDong) { ?>
                            <option value="<?php echo esc($hoiDong['maHoiDong']); ?>"><?php echo esc($hoiDong['tenHoiDong'] . ' (' . $hoiDong['maHoiDong'] . ')'); ?></option>
                        <?php } ?>
                    </select>
                </label>
                <label>Nhân sự / Giáo viên
                    <select name="staff">
                        <?php foreach ($nhanSuOptions as $nhanSu) { ?>
                            <option value="<?php echo esc($nhanSu['maNhanSu']); ?>"
                                data-major="<?php echo esc($nhanSu['maChuyenMon'] ?? ''); ?>"
                                data-major-name="<?php echo esc($nhanSu['tenChuyenMon'] ?? ''); ?>">
                                <?php echo esc($nhanSu['hoTen'] . ' (' . $nhanSu['maNhanSu'] . ')'); ?>
                                <?php if (!empty($nhanSu['tenChuyenMon'])) { ?> — <?php echo esc($nhanSu['tenChuyenMon']); ?><?php } ?>
                            </option>
                        <?php } ?>
                    </select>
                </label>
                <label><?php echo $page === 'chamthi' ? 'Môn chấm (theo chuyên môn)' : 'Môn thi'; ?>
                    <select name="subject">
                        <?php foreach ($monOptions as $mon) { ?>
                            <option value="<?php echo esc($mon['maMonThi']); ?>"
                                data-major="<?php echo esc($mon['maChuyenMon'] ?? ''); ?>">
                                <?php echo esc($mon['tenMonThi'] . ' (' . $mon['maMonThi'] . ')'); ?>
                            </option>
                        <?php } ?>
                    </select>
                </label>
                <label><?php echo $hasSiteRoom ? 'Điểm thi | Phòng thi' : 'Phòng thi'; ?>
                    <select name="room" <?php if ($hasSiteRoom) { ?>required<?php } ?>>
                        <?php if ($hasSiteRoom) { ?>
                            <option value="">Chọn điểm thi và phòng thi</option>
                        <?php } ?>
                        <?php foreach ($phongThiOptions as $phongThi) { ?>
                            <option value="<?php echo esc($phongThi['maPhongThi']); ?>">
                                <?php if ($hasSiteRoom) { ?>
                                    <?php echo esc($phongThi['tenDiemThi'] . ' (' . $phongThi['maDiemThi'] . ') | '); ?>
                                <?php } ?>
                                <?php echo esc($phongThi['tenPhongThi'] . ' (' . $phongThi['maPhongThi'] . ')'); ?>
                            </option>
                        <?php } ?>
                    </select>
                </label>
                <label>Vai trò
                    <input type="text" name="role" value="">
                </label>
            <?php } ?>
        </div>

        <div style="margin-top: 15px;">
            <button type="submit">Lưu thay đổi</button>
            <button type="button" class="secondary" onclick="document.getElementById('form-cap-nhat').style.display='none';">Hủy bỏ</button>
        </div>
    </form>
</div>

<?php if ($page === 'hdpk') { ?>
<div class="panel tablewrap">
    <?php $kqBang = $p->getPhanCongPK($ky); ?>
    <table>
        <tr>
            <th>Đơn</th>
            <th>Số phách</th>
            <th>Môn</th>
            <th>Người chấm</th>
            <th>Vị trí</th>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="5" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maYeuCau'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maPhach'] ?? "—"); ?></td>
                <td><?php echo esc($dong['maMonThi'] ?? "—"); ?></td>
                <td><?php echo esc($dong['hoTen'] ?? "—"); ?></td>
                <td><?php echo esc($dong['viTri'] ?? "—"); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<p class="notice">Phân công hai người chấm cho từng yêu cầu được thực hiện tại Quản lý danh sách phúc khảo (UC23).</p>
<?php
        }
?>
<?php if (isset($soImportHtml)) echo $soImportHtml; ?>

<script>
// Hàm hiển thị form cập nhật và tự động chọn đúng người
function showEditForm(maPhanCong, element) {
    const formContainer = document.getElementById('form-cap-nhat');
    const assignmentSelect = document.getElementById('edit-id');
    formContainer.style.display = 'block';
    assignmentSelect.value = maPhanCong;

    const assignment = assignmentSelect.options[assignmentSelect.selectedIndex];
    const editForm = formContainer.querySelector('form');
    if (assignment) {
        ['council', 'staff', 'room', 'role'].forEach((name) => {
            const field = editForm.querySelector(`[name="${name}"]`);
            if (field) field.value = assignment.dataset[name] || '';
        });
        const staff = editForm.querySelector('select[name="staff"]');
        if (staff) staff.dispatchEvent(new Event('change'));
        const subject = editForm.querySelector('select[name="subject"]');
        if (subject) subject.value = assignment.dataset.subject || '';
    }

    formContainer.scrollIntoView({ behavior: 'smooth' });
}
</script>

<?php if (in_array($page, ['rade', 'chamthi'], true)) { ?>
<script>
(() => {
    document.querySelectorAll('form[data-specialty-assignment="1"]').forEach((form) => {
        const teacher = form.querySelector('select[name="staff"]');
        const fixedTeacher = form.querySelector('input[name="staff"]');
        const subject = form.querySelector('select[name="subject"]');
        if ((!teacher && !fixedTeacher) || !subject) return;

        const syncSubjects = () => {
            const selectedTeacher = teacher ? teacher.options[teacher.selectedIndex] : null;
            const specialty = selectedTeacher
                ? (selectedTeacher.dataset.major || '')
                : (fixedTeacher.dataset.major || '');
            const specialtyName = selectedTeacher
                ? (selectedTeacher.dataset.majorName || '')
                : (fixedTeacher.dataset.majorName || '');
            const previousSubject = subject.value;
            const placeholder = subject.querySelector('option[value=""]');
            let keepsPrevious = false;
            let hasAvailableSubject = false;

            Array.from(subject.options).forEach((option) => {
                if (!option.value) {
                    option.hidden = false;
                    option.disabled = false;
                    return;
                }
                const matchesSpecialty = specialty !== '' && option.dataset.major === specialty;
                option.hidden = !matchesSpecialty;
                option.disabled = !matchesSpecialty;
                hasAvailableSubject = hasAvailableSubject || matchesSpecialty;
                keepsPrevious = keepsPrevious || (matchesSpecialty && option.value === previousSubject);
            });

            if (placeholder) {
                const teacherLabel = form.dataset.teacherLabel || 'nhân sự';
                const subjectLabel = form.dataset.subjectLabel || 'môn';
                placeholder.textContent = specialty === ''
                    ? `Chọn ${teacherLabel} trước`
                    : (hasAvailableSubject
                        ? `${subjectLabel.charAt(0).toUpperCase()}${subjectLabel.slice(1)} phù hợp: ${specialtyName || specialty}`
                        : `${teacherLabel.charAt(0).toUpperCase()}${teacherLabel.slice(1)} chưa có ${subjectLabel} phù hợp trong kỳ`);
            }

            if (!keepsPrevious) {
                const firstAvailable = Array.from(subject.options).find((option) => option.value !== '' && !option.disabled);
                subject.value = firstAvailable ? firstAvailable.value : '';
            }
        };

        if (teacher) teacher.addEventListener('change', syncSubjects);
        syncSubjects();
        window.addEventListener('pageshow', syncSubjects);
    });
})();
</script>
<?php } ?>
</div>