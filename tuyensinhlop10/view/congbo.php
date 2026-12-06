<?php
if (!defined('APP_ENTRY')) exit;

include_once 'controller/cCongBo.php';
$p = new clsCCongBo();
include 'view/so_chung.php';
$r = $p->getKy($ky)->fetch_assoc();
if (!$r) {
    tb('Chọn kỳ tuyển sinh để xem tình trạng công bố.');
    echo '</div>';
    return;
}

$urlCongBo = '?' . http_build_query(['page' => $page, 'ky' => $ky]);
$diemDaCongBo = (bool)$r['trangThaiCongBoDiem'];
$ketQuaDaCongBo = (bool)$r['trangThaiCongBoKetQua'];
$daDenXetTuyen = strtotime($r['ngayBatDauXetTuyen']) <= time() && strtotime($r['ngayKetThucPhucKhao']) < time();
$ketQua = $p->getAllKQ($ky);
$thieuThongTin = array_filter($ketQua, fn($item) => $item['ketQua'] === null);
?>
<div class="workflow-stack">
    <section class="panel">
        <div class="list-head">
            <h2>Điểm thi</h2>
            <span class="pill"><?php echo $diemDaCongBo ? 'Đã công bố' : 'Chưa công bố'; ?></span>
        </div>
        <?php if ($diemDaCongBo) { ?>
            <p class="muted">Đã công bố lúc <?php echo esc(date('H:i d/m/Y', strtotime($r['ngayCongBoDiem']))); ?>.</p>
        <?php } else { ?>
            <p>Thí sinh có thể tra cứu điểm sau khi Hội đồng chấm thi đã nhập đủ điểm và Sở xác nhận công bố.</p>
            <form method="post" action="<?php echo esc($urlCongBo); ?>" onsubmit="return confirm('Công bố điểm thi của kỳ đã chọn?')">
                <?php token(); ?>
                <input type="hidden" name="act" value="publishscore">
                <button name="save" value="1">Công bố điểm thi</button>
            </form>
        <?php } ?>
    </section>

    <section class="panel">
        <div class="list-head">
            <h2><?php echo $ketQuaDaCongBo ? 'Kết quả xét tuyển đã công bố' : 'Kiểm tra kết quả xét tuyển'; ?></h2>
            <span class="pill"><?php echo $ketQuaDaCongBo ? 'Đã công bố' : 'Chưa công bố'; ?></span>
        </div>
        <?php if (!$ketQua) { ?>
            <p class="muted">Chưa có danh sách nguyện vọng trong kỳ này.</p>
        <?php } else { ?>
            <div class="tablewrap">
                <table>
                    <thead>
                        <tr><th scope="col">Mã thí sinh</th><th scope="col">Họ và tên</th><th scope="col">Trường THPT</th><th scope="col">Nguyện vọng</th><th scope="col">Tổng điểm</th><th scope="col">Điểm chuẩn</th><th scope="col">Kết quả</th></tr>
                    </thead>
                    <tbody>
                        <?php foreach ($ketQua as $item) { ?>
                            <tr>
                                <td><?php echo esc(maThiSinhHienThi($item['soThiSinh'])); ?></td>
                                <td><?php echo esc($item['hoTen']); ?></td>
                                <td><?php echo esc($item['tenTruong']); ?></td>
                                <td><?php echo esc($item['thuTuNguyenVong']); ?></td>
                                <td><?php echo esc($item['tongDiem'] ?? '—'); ?></td>
                                <td><?php echo esc($item['diemChuan'] ?? '—'); ?></td>
                                <td><?php echo esc($item['ketQua'] ?? ($item['duDiemThi'] ? 'Thiếu điểm chuẩn' : 'Chưa đủ điểm thi')); ?></td>
                            </tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
        <?php } ?>
        <?php if (!$ketQuaDaCongBo && $ketQua && !$thieuThongTin && $diemDaCongBo && $daDenXetTuyen) { ?>
            <form class="workflow-actions" method="post" onsubmit="return confirm('Xác nhận đã kiểm tra danh sách và công bố kết quả xét tuyển?')">
                <?php token(); ?>
                <input type="hidden" name="act" value="publish">
                <button name="save" value="1">Công bố kết quả xét tuyển</button>
            </form>
        <?php } elseif (!$ketQuaDaCongBo && $thieuThongTin) { ?>
            <p class="muted">Đảm bảo dữ liệu điểm thi và điểm chuẩn đã đầy đủ trước khi công bố kết quả.</p>
        <?php } ?>
    </section>
</div>
</div>
