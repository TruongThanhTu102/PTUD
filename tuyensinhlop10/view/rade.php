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
        $isAssignmentManagementPage = in_array($page, ['rade', 'chamthi'], true);
        $monLoc = $isAssignmentManagementPage && isset($_GET['subject']) && is_string($_GET['subject'])
            ? trim($_GET['subject'])
            : '';
        $maNhanSuChiTiet = $isAssignmentManagementPage && isset($_GET['member']) && is_string($_GET['member'])
            ? trim($_GET['member'])
            : '';
        $monOptions = array();
        if ($isAssignmentManagementPage) {
            $dsMon = $p->getMonThi($ky);
            while ($mon = mysqli_fetch_assoc($dsMon)) {
                $monOptions[] = $mon;
            }
        }
        $hoiDongOptions = array();
        $nhanSuOptions = array();
        $phongThiOptions = array();
        if ($page === 'chamthi') {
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
        }
?>
<?php if ($isAssignmentManagementPage) { ?>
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
        <p><strong><?php echo $page === 'rade' ? 'Các môn được phân công ra đề:' : 'Môn chấm và phòng thi được phân công:'; ?></strong></p>
        <ul>
            <li>
                <?php echo esc($dongDau['tenMonThi']); ?> (<?php echo esc($dongDau['maMonThi']); ?>)
                <?php if ($page === 'chamthi') { ?>
                    — <?php echo esc($dongDau['tenPhongThi'] ?? ''); ?> (<?php echo esc($dongDau['maPhongThi'] ?? ''); ?>)
                <?php } ?>
            </li>
            <?php while ($mon = mysqli_fetch_assoc($chiTietPhanCong)) { ?>
                <li>
                    <?php echo esc($mon['tenMonThi']); ?> (<?php echo esc($mon['maMonThi']); ?>)
                    <?php if ($page === 'chamthi') { ?>
                        — <?php echo esc($mon['tenPhongThi'] ?? ''); ?> (<?php echo esc($mon['maPhongThi'] ?? ''); ?>)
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
            echo 'Danh sách giáo viên, môn và phòng được phân công chấm thi';
        } else {
            echo 'Danh sách phân công';
        }
    ?></h2>
    <?php $kqBang = $p->getPhanCong($ky, $loai, $monLoc, $isAssignmentManagementPage); ?>
    <table>
        <tr>
            <th>Mã phân công</th>
            <?php if ($isAssignmentManagementPage) { ?><th>Mã cán bộ</th><?php } ?>
            <?php if ($isAssignmentManagementPage) { ?><th>Hội đồng</th><?php } ?>
            <th><?php echo $page === 'chamthi' ? 'Giáo viên' : 'Nhân sự'; ?></th>
            <th><?php echo $page === 'chamthi' ? 'Môn chấm' : 'Môn'; ?></th>
            <th>Phòng</th>
            <th>Vai trò</th>
            <th>Trạng thái</th>
            <?php if ($isAssignmentManagementPage) { ?><th>Thao tác</th><?php } ?>
        </tr>
        <?php if (mysqli_num_rows($kqBang) == 0) { ?>
            <tr>
<td colspan="<?php echo $isAssignmentManagementPage ? '9' : '6'; ?>" class="muted">Chưa có dữ liệu.</td>
</tr>
        <?php } while ($dong = mysqli_fetch_assoc($kqBang)) { ?>
            <tr>
                <td><?php echo esc($dong['maPhanCong'] ?? "—"); ?></td>
                <?php if ($isAssignmentManagementPage) { ?><td><?php echo esc($dong['maNhanSu'] ?? "—"); ?></td><?php } ?>
                <?php if ($isAssignmentManagementPage) { ?><td><?php echo esc(($dong['tenHoiDong'] ?? "—") . ' (' . ($dong['maHoiDong'] ?? '—') . ')'); ?></td><?php } ?>
                <td><?php echo esc($dong['hoTen'] ?? "—"); ?></td>
                <td><?php echo esc($dong['tenMonThi'] ?? "—"); ?></td>
                <td><?php echo esc(($dong['tenPhongThi'] ?? '') !== '' ? $dong['tenPhongThi'] . ' (' . $dong['maPhongThi'] . ')' : ($dong['maPhongThi'] ?? "—")); ?></td>
                <td><?php echo esc($dong['vaiTro'] ?? "—"); ?></td>
                <td><?php echo esc($dong['trangThai'] ?? "—"); ?></td>
                <?php if ($isAssignmentManagementPage) {
                    $urlChiTiet = '?page=' . urlencode($page) . '&ky=' . urlencode($ky);
                    if ($monLoc !== '') {
                        $urlChiTiet .= '&subject=' . urlencode($monLoc);
                    }
                    $urlChiTiet .= '&member=' . urlencode($dong['maNhanSu']) . '#member-details';
                ?>
                <td>
                    <a href="<?php echo esc($urlChiTiet); ?>">Xem chi tiết</a>
                    <?php if ($dong['trangThai'] !== 'Đã hủy') { ?>
                    <details>
                        <summary>Cập nhật</summary>
                        <form method="post" <?php if (in_array($page, ['rade', 'chamthi'], true)) { ?>
                            data-specialty-assignment="1"
                            data-teacher-label="<?php echo $page === 'chamthi' ? 'giáo viên chấm' : 'nhân sự ra đề'; ?>"
                            data-subject-label="<?php echo $page === 'chamthi' ? 'môn chấm' : 'môn ra đề'; ?>"
                        <?php } ?>>
                            <?php token(); ?>
                            <input type="hidden" name="save" value="1">
                            <input type="hidden" name="act" value="update">
                            <input type="hidden" name="id" value="<?php echo esc($dong['maPhanCong']); ?>">
                            <?php if ($page === 'rade') { ?>
                            <input type="hidden" name="council" value="<?php echo esc($dong['maHoiDong']); ?>">
                            <input type="hidden" name="staff" value="<?php echo esc($dong['maNhanSu']); ?>"
                                data-major="<?php echo esc($dong['maChuyenMon'] ?? ''); ?>">
                            <input type="hidden" name="role" value="<?php echo esc($dong['vaiTro']); ?>">
                            <label>Môn ra đề
                                <select name="subject" required>
                                    <option value="">Chọn môn ra đề</option>
                                    <?php foreach ($monOptions as $mon) { ?>
                                        <option value="<?php echo esc($mon['maMonThi']); ?>"
                                            data-major="<?php echo esc($mon['maChuyenMon'] ?? ''); ?>"
                                            <?php echo $dong['maMonThi'] === $mon['maMonThi'] ? 'selected' : ''; ?>>
                                            <?php echo esc($mon['tenMonThi']); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                            <?php } else { ?>
                            <label>Hội đồng
                                <select name="council" required>
                                    <?php foreach ($hoiDongOptions as $hoiDong) { ?>
                                        <option value="<?php echo esc($hoiDong['maHoiDong']); ?>"
                                            <?php echo $dong['maHoiDong'] === $hoiDong['maHoiDong'] ? 'selected' : ''; ?>>
                                            <?php echo esc($hoiDong['tenHoiDong'] . ' (' . $hoiDong['maHoiDong'] . ')'); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                            <label>Tên giáo viên chấm
                                <select name="staff" required>
                                    <?php foreach ($nhanSuOptions as $nhanSu) { ?>
                                        <option value="<?php echo esc($nhanSu['maNhanSu']); ?>"
                                            data-major="<?php echo esc($nhanSu['maChuyenMon'] ?? ''); ?>"
                                            <?php echo $dong['maNhanSu'] === $nhanSu['maNhanSu'] ? 'selected' : ''; ?>>
                                            <?php echo esc($nhanSu['hoTen'] . ' (' . $nhanSu['maNhanSu'] . ')'); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                            <label>Môn chấm
                                <select name="subject" required>
                                    <option value="">Chọn môn chấm</option>
                                    <?php foreach ($monOptions as $mon) { ?>
                                        <option value="<?php echo esc($mon['maMonThi']); ?>"
                                            data-major="<?php echo esc($mon['maChuyenMon'] ?? ''); ?>"
                                            <?php echo $dong['maMonThi'] === $mon['maMonThi'] ? 'selected' : ''; ?>>
                                            <?php echo esc($mon['tenMonThi'] . ' (' . $mon['maMonThi'] . ')'); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                            <label>Phòng thi
                                <select name="room" required>
                                    <?php if (empty($dong['maPhongThi'])) { ?>
                                        <option value="" selected>Chọn phòng thi</option>
                                    <?php } ?>
                                    <?php foreach ($phongThiOptions as $phongThi) { ?>
                                        <option value="<?php echo esc($phongThi['maPhongThi']); ?>"
                                            <?php echo $dong['maPhongThi'] === $phongThi['maPhongThi'] ? 'selected' : ''; ?>>
                                            <?php echo esc($phongThi['tenPhongThi'] . ' (' . $phongThi['maPhongThi'] . ')'); ?>
                                        </option>
                                    <?php } ?>
                                </select>
                            </label>
                            <label>Vai trò
                                <input type="text" name="role" value="<?php echo esc($dong['vaiTro']); ?>" required>
                            </label>
                            <?php } ?>
                            <button type="submit">Lưu thay đổi</button>
                        </form>
                    </details>
                    <form method="post" onsubmit="return confirm('<?php echo $page === 'rade' ? 'Xác nhận loại thành viên khỏi hội đồng ra đề này?' : 'Xác nhận xóa phân công chấm thi này?'; ?>')">
                        <?php token(); ?>
                        <input type="hidden" name="save" value="1">
                        <input type="hidden" name="act" value="cancel">
                        <input type="hidden" name="id" value="<?php echo esc($dong['maPhanCong']); ?>">
                        <button type="submit" class="secondary"><?php echo $page === 'rade' ? 'Xóa' : 'Xóa phân công'; ?></button>
                    </form>
                    <?php } ?>
                </td>
                <?php } ?>
            </tr>
        <?php } ?>
    </table>
</div>

<form class="panel so-form" method="POST" <?php if (in_array($page, ['rade', 'chamthi'], true)) { ?>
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
                <option value="<?php echo esc($chon['maHoiDong']); ?>"
                    <?php if ($chon['maHoiDong'] == ('')) echo "selected"; ?>>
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
                <option value="<?php echo esc($chon['maNhanSu']); ?>"
                    data-major="<?php echo esc($chon['maChuyenMon'] ?? ''); ?>"
                    <?php if ($chon['maNhanSu'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maNhanSu']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label><?php echo $page === 'chamthi' ? 'Môn chấm' : 'Môn thi'; ?>
        <select name="subject" required>
            <?php if (in_array($page, ['rade', 'chamthi'], true)) { ?>
                <option value=""><?php echo $page === 'chamthi' ? 'Chọn môn chấm' : 'Chọn môn ra đề'; ?></option>
            <?php } ?>
            <?php
        $dsChon = $p->getMonThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maMonThi']); ?>"
                    data-major="<?php echo esc($chon['maChuyenMon'] ?? ''); ?>"
                    <?php if ($chon['maMonThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenMonThi']); ?> (<?php echo esc($chon['maMonThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php if (in_array($page, ['coithi', 'chamthi'])) { ?>
    <label>Phòng thi
        <select name="room" required>
            <?php
            $dsChon = $p->getPhongThi($ky);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhongThi']); ?>"
                    <?php if ($chon['maPhongThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenPhongThi']); ?> (<?php echo esc($chon['maPhongThi']); ?>)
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

<?php if (!in_array($page, ['rade', 'chamthi'], true)) { ?>
<form class="panel so-form" method="POST">
    <h2>Cập nhật phân công</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="update">

    <label>Phân công cần sửa
        <select name="id">
            <?php
        $dsChon = $p->getPhanCong($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhanCong']); ?>"
                    <?php if ($chon['maPhanCong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maPhanCong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Hội đồng
        <select name="council">
            <?php
        $dsChon = $p->getAllHD($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maHoiDong']); ?>"
                    <?php if ($chon['maHoiDong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenHoiDong']); ?> (<?php echo esc($chon['maHoiDong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Nhân sự
        <select name="staff">
            <?php
        $dsChon = $p->getNhanSu();
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maNhanSu']); ?>"
                    <?php if ($chon['maNhanSu'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maNhanSu']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Môn thi
        <select name="subject">
            <?php
        $dsChon = $p->getMonThi($ky);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maMonThi']); ?>"
                    <?php if ($chon['maMonThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenMonThi']); ?> (<?php echo esc($chon['maMonThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php if (in_array($page, ['coithi', 'chamthi'])) { ?>
    <label>Phòng thi
        <select name="room">
            <?php
            $dsChon = $p->getPhongThi($ky);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhongThi']); ?>"
                    <?php if ($chon['maPhongThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['tenPhongThi']); ?> (<?php echo esc($chon['maPhongThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>
<?php } ?>
    <label>Vai trò
        <input type="text" name="role" value="" required>
    </label>

    <button type="submit" name="save" value="1">Cập nhật phân công</button>
</form>

<form class="panel so-form" method="POST" onsubmit="return confirm('Bạn có chắc chắn muốn thực hiện thao tác này?')">
    <h2>Hủy phân công</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="cancel">

    <label>Phân công cần hủy
        <select name="id">
            <?php
        $dsChon = $p->getPhanCong($ky, $loai);
        while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhanCong']); ?>"
                    <?php if ($chon['maPhanCong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maPhanCong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Hủy phân công</button>
</form>
<?php } ?>
<?php if ($page === 'chamthi') { ?>
<form class="panel so-form" method="POST">
    <h2>Phân công phạm vi chấm</h2>
    <?php token(); ?>
    <input type="hidden" name="act" value="scope">

    <label>Phân công
        <select name="id">
            <?php
            $dsChon = $p->getPhanCong($ky, $loai, '', true);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maPhanCong']); ?>"
                    <?php if ($chon['maPhanCong'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['hoTen']); ?> (<?php echo esc($chon['maPhanCong']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <label>Bài thi
        <select name="paper">
            <?php
            $dsChon = $p->getBaiThi($ky);
            while ($chon = mysqli_fetch_assoc($dsChon)) {
?>
                <option value="<?php echo esc($chon['maBaiThi']); ?>"
                    <?php if ($chon['maBaiThi'] == ('')) echo "selected"; ?>>
                    <?php echo esc($chon['ten']); ?> (<?php echo esc($chon['maBaiThi']); ?>)
                </option>
            <?php } ?>
        </select>
    </label>

    <button type="submit" name="save" value="1">Gán phạm vi chấm</button>
</form>
<?php } if ($page === 'hdpk') { ?>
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
                        ? `Chọn ${subjectLabel}`
                        : `${teacherLabel.charAt(0).toUpperCase()}${teacherLabel.slice(1)} chưa có ${subjectLabel} phù hợp trong kỳ`);
            }

            if (!keepsPrevious) {
                const firstAvailable = Array.from(subject.options).find((option) => option.value !== '' && !option.disabled);
                subject.value = firstAvailable ? firstAvailable.value : '';
            }
        };

        if (teacher) teacher.addEventListener('change', syncSubjects);
        syncSubjects();
    });
})();
</script>
<?php } ?>
</div>
