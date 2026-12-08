<?php
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}

$dsKyTongQuan = dsKy($role === 'TS' ? $_SESSION['maThiSinh'] : null);
$kyTongQuan = chonKy($dsKyTongQuan);
$kyDangXem = null;
foreach ($dsKyTongQuan as $kyRow) {
    if ($kyRow['maKyTuyenSinh'] === $kyTongQuan) {
        $kyDangXem = $kyRow;
        break;
    }
}
if ($dsKyTongQuan->num_rows) $dsKyTongQuan->data_seek(0);

$tacVuUuTien = [
    'ADMIN' => ['hoso', 'nguoidung', 'nhansu'],
    'TS' => ['nguyenvong', 'hoso_ts', 'tracuu', 'dieuchinh', 'dangky', 'ketqua'],
    'SO' => ['kythi', 'diemthi', 'congbo', 'chitieu', 'truong', 'thongke'],
    'PHACH' => ['phach'],
    'CHAM' => ['nhapdiem'],
    'PK' => ['phuckhao', 'diempk'],
    'THPT' => ['thongke'],
];
$moTaTacVu = [
    'hoso' => 'Nhập danh sách học sinh, tra cứu và cập nhật hồ sơ.',
    'nguoidung' => 'Cấp tài khoản, cập nhật thông tin và trạng thái.',
    'nhansu' => 'Theo dõi cán bộ và giáo viên theo kỳ tuyển sinh.',
    'hoso_ts' => 'Xem thông tin cá nhân và cập nhật liên hệ.',
    'nguyenvong' => 'Chọn dự thi và đăng ký các trường THPT.',
    'dieuchinh' => 'Xem, thay đổi và xác nhận nguyện vọng trong thời hạn.',
    'tracuu' => 'Xem điểm từng môn sau khi được công bố.',
    'dangky' => 'Gửi yêu cầu chấm lại môn đã có điểm.',
    'ketqua' => 'Xem trường trúng tuyển và kết quả từng nguyện vọng.',
    'kythi' => 'Cài đặt các mốc tuyển sinh và lịch thi.',
    'diemthi' => 'Quản lý địa điểm tổ chức thi và phòng thi.',
    'congbo' => 'Công bố điểm thi, nhập điểm chuẩn và công bố xét tuyển.',
    'chitieu' => 'Quản lý chỉ tiêu theo sức chứa của trường THPT.',
    'truong' => 'Tra cứu và cập nhật danh mục trường THCS, THPT.',
    'thongke' => 'Theo dõi số liệu dự thi, chỉ tiêu và kết quả xét tuyển.',
    'phach' => 'Tạo số phách và tra cứu bài thi.',
    'nhapdiem' => 'Chọn môn và phòng thi trong phạm vi được phân công.',
    'phuckhao' => 'Tiếp nhận yêu cầu và phân công hai cán bộ chấm.',
    'diempk' => 'Ghi nhận điểm thống nhất sau khi phúc khảo.',
];
$kyVongDoi = [
    ['Đăng ký nguyện vọng', 'ngayBatDauDangKy', 'ngayKetThucDangKy', true],
    ['Điều chỉnh nguyện vọng', 'ngayBatDauDieuChinh', 'ngayKetThucDieuChinh', true],
    ['Tổ chức thi', 'ngayBatDauThi', 'ngayKetThucThi', false],
    ['Đăng ký phúc khảo', 'ngayBatDauPhucKhao', 'ngayKetThucPhucKhao', true],
    ['Xét tuyển', 'ngayBatDauXetTuyen', 'ngayKetThucXetTuyen', true],
];
$showTimeline = in_array($role, ['TS', 'ADMIN', 'SO', 'THPT'], true);
?>
<div class="portal-dashboard">
    <h1>Tổng quan tuyển sinh</h1>

    <?php if ($showTimeline) { ?>
        <div class="dashboard-context">
            <div><?php kyChon('trangchu', $kyTongQuan, $dsKyTongQuan); ?></div>
            <?php if ($kyDangXem) { ?>
                <div class="period-publication" aria-label="Tình trạng công bố">
                    <span><strong>Điểm thi</strong> <?php echo $kyDangXem['trangThaiCongBoDiem'] ? 'Đã công bố' : 'Chưa công bố'; ?></span>
                    <span><strong>Kết quả</strong> <?php echo $kyDangXem['trangThaiCongBoKetQua'] ? 'Đã công bố' : 'Chưa công bố'; ?></span>
                </div>
            <?php } ?>
        </div>
    <?php } ?>

    <div class="dashboard-grid <?php if (!$showTimeline || !$kyDangXem) echo 'dashboard-grid-single'; ?>">
        <section aria-labelledby="dashboard-actions">
            <h2 id="dashboard-actions">Truy cập nhanh</h2>
            <div class="dashboard-links">
                <?php $soTacVu = 0;
                foreach ($tacVuUuTien[$role] ?? [] as $task) {
                    if (!isset($menuDuocPhep[$task])) continue;
                    $item = $menuDuocPhep[$task];
                    $soTacVu++;
                    $params = ['page' => $task];
                    if ($showTimeline && $kyTongQuan !== '') $params['ky'] = $kyTongQuan;
                ?>
                    <a class="dashboard-card" href="?<?php echo esc(http_build_query($params)); ?>">
                        <span class="dashboard-card-icon"><img src="image/<?php echo esc($item[3]); ?>.svg" alt=""></span>
                        <span><strong><?php echo esc($item[1]); ?></strong><small><?php echo esc($moTaTacVu[$task]); ?></small></span>
                        <span class="dashboard-card-arrow" aria-hidden="true">↗</span>
                    </a>
                <?php } ?>
            </div>
            <?php if ($soTacVu === 0) tb('Tài khoản chưa được cấp chức năng nghiệp vụ.'); ?>
        </section>

        <?php if ($showTimeline && $kyDangXem) { ?>
            <section class="panel dashboard-timeline" aria-labelledby="dashboard-dates">
                <h2 id="dashboard-dates">Các mốc tuyển sinh</h2>
                <ol>
                    <?php foreach ($kyVongDoi as [$tenMoc, $tu, $den, $coGio]) {
                        if (empty($kyDangXem[$tu]) || empty($kyDangXem[$den])) continue;
                        $batDau = strtotime($kyDangXem[$tu]);
                        $ketThuc = strtotime($kyDangXem[$den] . ($coGio ? '' : ' 23:59:59'));
                        $homNay = DongHoHeThong::hienTai()->getTimestamp();
                        if ($homNay < $batDau) {
                            $tinhTrang = 'Sắp tới';
                            $lop = 'upcoming';
                        } elseif ($homNay <= $ketThuc) {
                            $tinhTrang = 'Đang diễn ra';
                            $lop = 'current';
                        } else {
                            $tinhTrang = 'Đã qua';
                            $lop = 'past';
                        }
                    ?>
                        <li class="timeline-<?php echo esc($lop); ?>">
                            <strong><?php echo esc($tenMoc); ?></strong>
                            <div><?php echo esc(date('d/m/Y', $batDau)); ?> – <?php echo esc(date('d/m/Y', $ketThuc)); ?></div>
                            <span><?php echo esc($tinhTrang); ?></span>
                        </li>
                    <?php } ?>
                </ol>
            </section>
        <?php } ?>
    </div>
</div>
