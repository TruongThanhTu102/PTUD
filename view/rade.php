<?php
if (!defined('APP_ENTRY')) exit;

include_once 'controller/cHoiDong.php';
$p = new clsCHoiDong();
$get = static fn(string $key): string => is_string($_GET[$key] ?? null) ? trim($_GET[$key]) : '';
$councilTypes = [
    'rade' => ['Ra đề', 'Cán bộ', 'Môn ra đề', 'Cán bộ ra đề'],
    'coithi' => ['Coi thi', 'Cán bộ', 'Môn thi', 'Cán bộ coi thi'],
    'chamthi' => ['Chấm thi', 'Giáo viên', 'Môn chấm', 'Giáo viên chấm thi'],
    'hdpk' => ['Phúc khảo', 'Cán bộ', 'Môn phúc khảo', 'Cán bộ phúc khảo'],
];
$roleOptionsByPage = [
    'rade' => [
        'Trưởng tổ ra đề',
        'Phó trưởng tổ ra đề',
        'Thành viên tổ ra đề',
        'Thư ký tổ ra đề',
        'Phản biện đề thi',
        'Cán bộ ra đề',
    ],
    'coithi' => [
        'Giám thị 1',
        'Giám thị 2',
        'Giám thị hành lang',
        'Trưởng điểm thi',
        'Thư ký điểm thi',
        'Cán bộ coi thi',
    ],
    'chamthi' => [
        'Trưởng môn chấm thi',
        'Giáo viên chấm thi',
        'Cán bộ chấm thi',
        'Thư ký hội đồng chấm',
    ],
    'hdpk' => [
        'Trưởng nhóm phúc khảo',
        'Cán bộ chấm phúc khảo',
        'Cán bộ phúc khảo 1',
        'Cán bộ phúc khảo 2',
        'Điều phối phúc khảo',
        'Cán bộ phúc khảo',
    ],
];
[$loai, $staffLabel, $subjectLabel, $defaultRole] = $councilTypes[$page];
$isGrading = $page === 'chamthi';
$isInvigilation = $page === 'coithi';
$isAppeal = $page === 'hdpk';
$hasRooms = $isGrading || $isInvigilation;
$tabs = ['assignments' => 'Phân công'];
if ($isAppeal) $tabs['papers'] = 'Bài phúc khảo';
$requestedTab = $get('tab');
$legacyImport = $requestedTab === 'import';
$councilTab = isset($tabs[$requestedTab]) ? $requestedTab : 'assignments';
if ($legacyImport && $isAppeal && ($_POST['importPage'] ?? '') === 'hdpk_bai') {
    $councilTab = 'papers';
}
include __DIR__ . '/so_chung.php';

$mode = $requestedTab === 'councils' ? '' : $get('mode');
$subjects = $p->getMonThi($ky)->fetch_all(MYSQLI_ASSOC);
$subjectNames = array_column($subjects, 'tenMonThi', 'maMonThi');
$roomsForKy = $hasRooms ? $p->getPhongThi($ky)->fetch_all(MYSQLI_ASSOC) : [];
$sites = $isInvigilation ? array_column($roomsForKy, 'tenDiemThi', 'maDiemThi') : [];
$roomIds = array_column($roomsForKy, 'maPhongThi');
$invigilationFilters = [];
if ($isInvigilation) {
    $invigilationFilters = [
        'site' => isset($sites[$get('site')]) ? $get('site') : '',
        'room' => in_array($get('room'), $roomIds, true) ? $get('room') : '',
        'session' => in_array($get('session'), ['Sáng', 'Chiều'], true) ? $get('session') : '',
    ];
}
$keyword = $get('q');
$makeUrl = static fn(array $params = []): string => '?' . http_build_query(['page' => $page, 'ky' => $ky] + $params);
$filters = array_filter(['q' => $keyword] + $invigilationFilters, static fn($value) => $value !== '');
$listUrl = $makeUrl($filters);

if ($soSaveSucceeded && in_array($_POST['act'] ?? '', ['assign', 'update', 'scope'], true)) $mode = '';
$hasFilters = $filters !== [];
$importEnabled = $ky !== '';
if ($importEnabled) {
    $importOpen = $mode === 'import' || $legacyImport;
    $impPage = $councilTab === 'papers' ? 'hdpk_bai' : $page;
    $importParams = $councilTab === 'papers' ? ['tab' => 'papers'] : $filters;
    $importUrl = $makeUrl($importParams + ['mode' => 'import']);
    $importBackUrl = $makeUrl($importParams);
    ob_start();
    try {
        include __DIR__ . '/so_nhapdanhmuc.php';
        $importHtml = ob_get_clean();
    } catch (Throwable $e) {
        ob_end_clean();
        throw $e;
    }
}
?>
<?php if ($isAppeal) { ?>
<nav class="grading-tabs" aria-label="<?php echo esc($menu[$page][1]); ?>">
    <?php foreach ($tabs as $tabKey => $tabLabel) { ?>
        <a href="<?php echo esc($makeUrl(['tab' => $tabKey])); ?>"<?php if ($tabKey === $councilTab) echo ' aria-current="page"'; ?>>
            <?php echo esc($tabLabel); ?>
        </a>
    <?php } ?>
</nav>
<?php } ?>

<?php if ($councilTab !== 'assignments') { ?>
    <form class="tools grading-period" method="get">
        <input type="hidden" name="page" value="<?php echo esc($page); ?>">
        <input type="hidden" name="tab" value="<?php echo esc($councilTab); ?>">
        <label>Năm học
            <select name="ky"<?php if (!$ds->num_rows) echo ' disabled'; ?>>
                <?php if (!$ds->num_rows) { ?><option>Chưa có kỳ tuyển sinh</option><?php } ?>
                <?php if ($ds->num_rows) $ds->data_seek(0);
                luaChonKy($ds, $ky); ?>
            </select>
        </label>
        <button class="secondary"<?php if (!$ds->num_rows) echo ' disabled'; ?>>Xem</button>
    </form>
<?php } ?>

<?php if ($councilTab === 'papers') {
    $requests = [];
    foreach ($p->getPhanCongPK($ky) as $row) {
        $rid = $row['maYeuCau'];
        $requests[$rid]['phach'] = $row['maPhach'];
        $requests[$rid]['subject'] = $row['maMonThi'];
        $requests[$rid]['graders'][$row['viTri']] = $row['hoTen'];
    }
    ?>
    <section class="panel grading-panel">
        <div class="grading-list-head">
            <div><h2>Phân công theo số phách</h2><p><?php echo count($requests); ?> yêu cầu đã phân công</p></div>
            <?php if ($importEnabled) { ?>
                <a class="btn secondary" href="<?php echo esc($importUrl); ?>" data-open-dialog="nhap-excel" aria-haspopup="dialog">Nhập nhanh</a>
            <?php } ?>
        </div>
        <?php if ($importEnabled) echo $importHtml; ?>
        <?php if (!$requests) { ?>
            <p class="grading-empty">Chưa có bài phúc khảo được phân công trong kỳ này.</p>
        <?php } else { ?>
            <div class="tablewrap">
                <table>
                    <thead><tr><th scope="col">Mã yêu cầu</th><th scope="col">Số phách</th><th scope="col">Môn thi</th><th scope="col">Cán bộ thứ nhất</th><th scope="col">Cán bộ thứ hai</th></tr></thead>
                    <tbody>
                        <?php foreach ($requests as $rid => $request) { ?>
                            <tr>
                                <th scope="row"><?php echo esc($rid); ?></th>
                                <td><?php echo esc($request['phach']); ?></td>
                                <td><?php echo esc($subjectNames[$request['subject']] ?? $request['subject']); ?></td>
                                <td><?php echo esc($request['graders'][1] ?? '—'); ?></td>
                                <td><?php echo esc($request['graders'][2] ?? '—'); ?></td>
                            </tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
        <?php } ?>
    </section>
<?php } else {
    $assignments = $p->getPhanCong($ky, $loai, '', !$isInvigilation && !$isAppeal)->fetch_all(MYSQLI_ASSOC);
    $activeAssignments = array_filter($assignments, static fn($row) => $row['trangThai'] !== 'Đã hủy');
    $byId = array_column($activeAssignments, null, 'maPhanCong');
    $selected = $byId[$get('id')] ?? null;
    $isNew = $mode === 'new' && $ky !== '';
    $isEdit = $mode === 'edit' && $selected;
    $isScope = $isGrading && $mode === 'scope' && $selected;
    $member = $get('member');
    $memberRows = $member === '' ? [] : array_values(array_filter($assignments, static fn($row) => $row['maNhanSu'] === $member));
    $rows = array_filter($assignments, static function ($row) use ($keyword, $invigilationFilters) {
        foreach (['site' => 'maDiemThi', 'room' => 'maPhongThi', 'session' => 'buoiThi'] as $filter => $field) {
            if (($invigilationFilters[$filter] ?? '') !== '' && $row[$field] !== $invigilationFilters[$filter]) return false;
        }
        if ($keyword === '') return true;
        $fields = $row['hoTen'] . ' ' . $row['maNhanSu'] . ' ' . ($row['tenPhongThi'] ?? '') . ' ' . ($row['maPhongThi'] ?? '');
        $fields .= ' ' . $row['maPhanCong'] . ' ' . $row['tenMonThi'] . ' ' . $row['maMonThi'];
        return (function_exists('mb_stripos') ? mb_stripos($fields, $keyword, 0, 'UTF-8') : stripos($fields, $keyword)) !== false;
    });
    ?>

    <?php if ($isNew || $isEdit) {
        $teachers = $p->getNhanSu()->fetch_all(MYSQLI_ASSOC);
        usort($teachers, static fn($a, $b) => strnatcasecmp($a['hoTen'], $b['hoTen']));
        $rooms = array_filter($roomsForKy, static fn($room) => $room['trangThai'] === 'Hoạt động');
        $isPosted = !$soSaveSucceeded && in_array($_POST['act'] ?? '', ['assign', 'update'], true);
        $formValue = static function (string $key, ?string $default = '') use ($isPosted): string {
            return $isPosted && is_string($_POST[$key] ?? null) ? $_POST[$key] : ($default ?? '');
        };
        $teacherValue = $formValue('staff', $isEdit ? $selected['maNhanSu'] : '');
        $subjectValue = $formValue('subject', $isEdit ? $selected['maMonThi'] : '');
        $roomValue = $formValue('room', $isEdit ? $selected['maPhongThi'] : '');
        $roleValue = $formValue('role', $isEdit ? $selected['vaiTro'] : $defaultRole);
        $roleOptions = $roleOptionsByPage[$page];
        if ($roleValue !== '' && !in_array($roleValue, $roleOptions, true)) {
            array_unshift($roleOptions, $roleValue);
        }
        ?>
        <?php moHopThoai('phan-cong', $isEdit ? 'Sửa phân công' : 'Thêm phân công', $listUrl); ?>
            <?php if ($soSaveError !== '') tb($soSaveError); ?>
            <?php if (!$teachers || !$subjects || ($hasRooms && !$rooms)) { ?>
                <p class="muted">Kỳ tuyển sinh cần có nhân sự, môn thi<?php if ($hasRooms) echo ' và phòng thi đang hoạt động'; ?> để lập phân công.</p>
                <a class="btn secondary" href="<?php echo esc($listUrl); ?>">Quay lại</a>
            <?php } else { ?>
                <form method="post" class="grading-form"<?php if (!$isInvigilation) { ?>
                    data-grading-assignment data-staff-label="<?php echo esc($staffLabel); ?>" data-subject-label="<?php echo esc($subjectLabel); ?>"<?php } ?>>
                    <?php if ($isInvigilation) { ?><p class="muted">Ghi nhận phân công coi thi thực tế sau khi buổi thi kết thúc.</p><?php } ?>
                    <?php token(); ?>
                    <input type="hidden" name="act" value="<?php echo $isEdit ? 'update' : 'assign'; ?>">
                    <?php if ($isEdit) { ?><input type="hidden" name="id" value="<?php echo esc($selected['maPhanCong']); ?>"><?php } ?>
                    <div class="grading-fields">
                        <?php if ($isEdit) { ?>
                            <label>Mã phân công <input disabled value="<?php echo esc($selected['maPhanCong']); ?>"></label>
                        <?php } ?>
                        <label><?php echo esc($staffLabel); ?>
                            <select name="staff" required>
                                <option value="">Chọn <?php echo esc($isGrading ? 'giáo viên' : 'cán bộ'); ?></option>
                                <?php foreach ($teachers as $teacher) { ?>
                                    <option value="<?php echo esc($teacher['maNhanSu']); ?>" data-major="<?php echo esc($teacher['maChuyenMon'] ?? ''); ?>"<?php if ($teacherValue === $teacher['maNhanSu']) echo ' selected'; ?>>
                                        <?php echo esc($teacher['hoTen'] . ' (' . $teacher['maNhanSu'] . ')'); ?>
                                        <?php if (!$isInvigilation && $teacher['tenChuyenMon']) { ?> · <?php echo esc($teacher['tenChuyenMon']); ?><?php } ?>
                                    </option>
                                <?php } ?>
                            </select>
                        </label>
                        <label><?php echo esc($subjectLabel); ?>
                            <select name="subject" required>
                                <option value="">Chọn môn</option>
                                <?php foreach ($subjects as $mon) { ?>
                                    <option value="<?php echo esc($mon['maMonThi']); ?>" data-major="<?php echo esc($mon['maChuyenMon'] ?? ''); ?>"<?php if ($subjectValue === $mon['maMonThi']) echo ' selected'; ?>>
                                        <?php echo esc($mon['tenMonThi']); ?>
                                    </option>
                                <?php } ?>
                            </select>
                        </label>
                        <?php if ($hasRooms) { ?>
                        <label>Phòng thi
                            <select name="room" required>
                                <option value="">Chọn phòng thi</option>
                                <?php foreach ($rooms as $room) { ?>
                                    <option value="<?php echo esc($room['maPhongThi']); ?>"<?php if ($roomValue === $room['maPhongThi']) echo ' selected'; ?>>
                                        <?php echo esc($room['tenPhongThi'] . ' (' . $room['tenDiemThi'] . ')'); ?>
                                    </option>
                                <?php } ?>
                            </select>
                        </label>
                        <?php } ?>
                        <label>Vai trò
                            <select name="role" required>
                                <option value="">Chọn vai trò</option>
                                <?php foreach ($roleOptions as $roleOption) { ?>
                                    <option value="<?php echo esc($roleOption); ?>"<?php if ($roleValue === $roleOption) echo ' selected'; ?>><?php echo esc($roleOption); ?></option>
                                <?php } ?>
                            </select>
                        </label>
                    </div>
                    <div class="workflow-actions">
                        <button type="submit" name="save" value="1">Lưu phân công</button>
                        <a class="btn secondary" href="<?php echo esc($listUrl); ?>">Hủy</a>
                    </div>
                </form>
            <?php } ?>
        </dialog>
    <?php } elseif ($isScope) {
        $papers = $p->getBaiThi($ky, $selected['maPhanCong'])->fetch_all(MYSQLI_ASSOC);
    ?>
        <?php moHopThoai('pham-vi-cham', 'Bổ sung bài thi vào phạm vi chấm', $makeUrl($filters + ['member' => $selected['maNhanSu']])); ?>
            <?php if ($soSaveError !== '') tb($soSaveError); ?>
            <p class="muted"><?php echo esc($selected['hoTen'] . ' · ' . $selected['tenMonThi'] . ' · ' . ($selected['tenPhongThi'] ?? '')); ?></p>
            <?php if (!$papers) { ?>
                <p>Tất cả bài thi phù hợp đã được gán hoặc chưa có bài thi trong phòng.</p>
                <a class="btn secondary" href="<?php echo esc($makeUrl($filters + ['member' => $selected['maNhanSu']])); ?>">Quay lại</a>
            <?php } else { ?>
                <form class="tools" method="post">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="scope">
                    <input type="hidden" name="id" value="<?php echo esc($selected['maPhanCong']); ?>">
                    <label>Bài thi <select name="paper" required>
                        <option value="">Chọn bài thi</option>
                        <?php foreach ($papers as $paper) { ?>
                            <option value="<?php echo esc($paper['maBaiThi']); ?>"><?php echo esc($paper['ten'] . ' (' . $paper['maBaiThi'] . ')'); ?></option>
                        <?php } ?>
                    </select></label>
                    <button type="submit" name="save" value="1">Gán bài thi</button>
                    <a class="btn secondary" href="<?php echo esc($makeUrl($filters + ['member' => $selected['maNhanSu']])); ?>">Quay lại</a>
                </form>
            <?php } ?>
        </dialog>
    <?php } elseif (in_array($mode, ['edit', 'scope'], true)) {
        tb('Không tìm thấy phân công đang hoạt động trong kỳ này.');
    } ?>

    <?php if ($member !== '' && !$isScope && !$isEdit && !$isNew) { ?>
        <section class="panel grading-editor" id="giao-vien">
            <div class="grading-list-head">
                <h2><?php echo esc($memberRows[0]['hoTen'] ?? 'Thông tin ' . ($isGrading ? 'giáo viên' : 'cán bộ')); ?></h2>
                <a class="btn secondary" href="<?php echo esc($listUrl); ?>">Về danh sách</a>
            </div>
            <?php if (!$memberRows) { ?>
                <p class="muted">Không tìm thấy phân công trong kỳ này.</p>
            <?php } else { ?>
                <p class="muted">Mã nhân sự <?php echo esc($member); ?></p>
                <ul class="grading-member-list">
                    <?php foreach ($memberRows as $entry) { ?>
                        <li>
                            <span>
                                <?php echo esc($entry['tenMonThi']); ?>
                                <?php if ($hasRooms && $entry['tenDiemThi']) { ?> · <?php echo esc($entry['tenDiemThi']); ?><?php } ?>
                                <?php if ($hasRooms && $entry['tenPhongThi']) { ?> · <?php echo esc($entry['tenPhongThi']); ?><?php } ?>
                                <?php if ($isAppeal && $entry['soPhachDaPhanCong']) { ?><small>Số phách <?php echo esc($entry['soPhachDaPhanCong']); ?></small><?php } ?>
                                <small class="muted">Mã phân công <?php echo esc($entry['maPhanCong']); ?> · <?php echo esc($entry['trangThai']); ?></small>
                            </span>
                            <?php if ($isGrading && $entry['trangThai'] !== 'Đã hủy') { ?><a class="action-btn" href="<?php echo esc($makeUrl($filters + ['mode' => 'scope', 'id' => $entry['maPhanCong']])); ?>" aria-haspopup="dialog">Phạm vi chấm</a><?php } ?>
                        </li>
                    <?php } ?>
                </ul>
            <?php } ?>
        </section>
    <?php } ?>

    <section class="panel grading-panel">
        <div class="grading-list-head">
            <div><h2>Danh sách phân công</h2><p><?php echo count($rows); ?> phân công</p></div>
            <?php if ($ky !== '' && !$isNew && !$isEdit) { ?>
                <div class="grading-header-actions">
                    <a class="btn secondary" href="<?php echo esc($importUrl); ?>" data-open-dialog="nhap-excel" aria-haspopup="dialog">Nhập nhanh</a>
                    <a class="btn" href="<?php echo esc($makeUrl($filters + ['mode' => 'new'])); ?>" aria-haspopup="dialog">Thêm phân công</a>
                </div>
            <?php } ?>
        </div>
        <form class="filter grading-filters grading-filters-by-year" method="get">
            <input type="hidden" name="page" value="<?php echo esc($page); ?>">
            <label>Năm học
                <select name="ky"<?php if (!$ds->num_rows) echo ' disabled'; ?>>
                    <?php if (!$ds->num_rows) { ?><option>Chưa có kỳ tuyển sinh</option><?php } ?>
                    <?php if ($ds->num_rows) $ds->data_seek(0);
                    luaChonKy($ds, $ky); ?>
                </select>
            </label>
            <label>Tìm phân công
                <input type="search" name="q" maxlength="100" placeholder="<?php echo $hasRooms ? 'Mã phân công, họ tên, môn hoặc phòng' : 'Mã phân công, họ tên hoặc môn'; ?>" value="<?php echo esc($keyword); ?>">
            </label>
            <div class="grading-filter-actions">
                <button type="submit" class="secondary"<?php if (!$ds->num_rows) echo ' disabled'; ?>>Tìm kiếm</button>
                <?php if ($hasFilters) { ?><a class="action-btn" href="<?php echo esc($makeUrl()); ?>">Đặt lại</a><?php } ?>
            </div>
            <?php if ($isInvigilation) { ?>
                <details class="grading-extra-filters"<?php if (array_filter($invigilationFilters)) echo ' open'; ?>>
                    <summary>Lọc theo điểm thi, phòng và buổi</summary>
                    <div class="grading-extra-fields">
                        <label>Điểm thi
                            <select name="site"><option value="">Tất cả điểm thi</option>
                                <?php foreach ($sites as $id => $site) { ?>
                                    <option value="<?php echo esc($id); ?>"<?php if ($invigilationFilters['site'] === $id) echo ' selected'; ?>><?php echo esc($site); ?></option>
                                <?php } ?>
                            </select>
                        </label>
                        <label>Phòng thi
                            <select name="room"><option value="">Tất cả phòng</option>
                                <?php foreach ($roomsForKy as $room) { ?>
                                    <option value="<?php echo esc($room['maPhongThi']); ?>"<?php if ($invigilationFilters['room'] === $room['maPhongThi']) echo ' selected'; ?>><?php echo esc($room['tenPhongThi'] . ' (' . $room['tenDiemThi'] . ')'); ?></option>
                                <?php } ?>
                            </select>
                        </label>
                        <label>Buổi thi
                            <select name="session"><option value="">Tất cả buổi</option>
                                <?php foreach (['Sáng', 'Chiều'] as $buoi) { ?>
                                    <option<?php if ($invigilationFilters['session'] === $buoi) echo ' selected'; ?>><?php echo esc($buoi); ?></option>
                                <?php } ?>
                            </select>
                        </label>
                    </div>
                </details>
            <?php } ?>
        </form>
        <?php if ($importEnabled && !$isNew && !$isEdit) echo $importHtml; ?>
        <?php if (!$rows) { ?>
            <p class="grading-empty"><?php echo $hasFilters ? 'Không có phân công phù hợp với bộ lọc.' : 'Chưa có phân công trong kỳ này.'; ?></p>
        <?php } else { ?>
            <div class="tablewrap">
                <table>
                    <thead><tr>
                        <th scope="col"><?php echo esc($staffLabel); ?></th>
                        <th scope="col"><?php echo esc($subjectLabel); ?></th>
                        <?php if ($hasRooms) { ?><th scope="col">Phòng thi</th><?php } ?>
                        <?php if ($isInvigilation) { ?><th scope="col">Buổi thi</th><?php } ?>
                        <?php if ($isAppeal) { ?><th scope="col">Số phách</th><?php } ?>
                        <th scope="col">Mã phân công</th>
                        <th scope="col">Vai trò và trạng thái</th>
                        <th scope="col">Thao tác</th>
                    </tr></thead>
                    <tbody>
                        <?php foreach ($rows as $row) { ?>
                            <tr>
                                <th scope="row">
                                    <a href="<?php echo esc($makeUrl($filters + ['member' => $row['maNhanSu']]) . '#giao-vien'); ?>"><?php echo esc($row['hoTen']); ?></a>
                                    <small><?php echo esc($row['maNhanSu']); ?></small>
                                </th>
                                <td><?php echo esc($row['tenMonThi']); ?></td>
                                <?php if ($hasRooms) { ?>
                                    <td><?php echo esc($row['tenPhongThi'] ?? $row['maPhongThi'] ?? '—'); ?>
                                        <?php if ($row['tenDiemThi']) { ?><small><?php echo esc($row['tenDiemThi']); ?></small><?php } ?>
                                    </td>
                                <?php } ?>
                                <?php if ($isInvigilation) { ?>
                                    <td><?php echo esc($row['buoiThi'] ?? '—'); ?>
                                        <?php if ($row['ngayThi']) { ?><small><?php echo esc(date('d/m/Y', strtotime($row['ngayThi']))); ?></small><?php } ?>
                                    </td>
                                <?php } ?>
                                <?php if ($isAppeal) { ?><td><?php echo esc($row['soPhachDaPhanCong'] ?? '—'); ?></td><?php } ?>
                                <td><?php echo esc($row['maPhanCong']); ?></td>
                                <td><?php echo esc($row['vaiTro']); ?><small><?php echo esc($row['trangThai']); ?></small></td>
                                <td>
                                    <?php if ($row['trangThai'] === 'Đã hủy') { ?><span class="muted">—</span><?php } else { ?>
                                    <div class="record-actions">
                                        <a class="action-btn" href="<?php echo esc($makeUrl($filters + ['mode' => 'edit', 'id' => $row['maPhanCong']])); ?>" aria-haspopup="dialog">Sửa</a>
                                        <form method="post" action="<?php echo esc($listUrl); ?>" onsubmit="return confirm('Xóa phân công này?')">
                                            <?php token(); ?>
                                            <input type="hidden" name="act" value="cancel">
                                            <input type="hidden" name="id" value="<?php echo esc($row['maPhanCong']); ?>">
                                            <button type="submit" class="action-btn action-delete" name="save" value="1">Xóa</button>
                                        </form>
                                    </div>
                                    <?php } ?>
                                </td>
                            </tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
        <?php } ?>
    </section>
<?php } ?>
</div>
