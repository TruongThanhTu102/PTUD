<?php
if (!defined('APP_ENTRY')) exit;

include_once 'controller/cCongBo.php';
$p = new clsCCongBo($role, $quyen);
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
$ketQua = $p->getAllKQ($ky);
$loiCongBo = $p->kiemTraCongBo($ky, $r, $ketQua);
$dinhDangGio = static function ($moc, $macDinh) {
    return $moc ? date('H:i d/m/Y', strtotime($moc)) : $macDinh;
};
?>
<div class="workflow-stack">
    <section class="panel">
        <div class="list-head">
            <h2>Điểm thi</h2>
            <span class="pill"><?php echo $diemDaCongBo ? 'Đã công bố' : 'Chưa công bố'; ?></span>
        </div>
        <p>Thời gian dự kiến công bố <strong><?php echo esc($dinhDangGio($r['duKienCongBoDiem'], 'Chưa thiết lập')); ?></strong></p>
        <?php if ($diemDaCongBo) { ?>
            <p>Thời gian công bố thực tế <strong><?php echo esc($dinhDangGio($r['ngayCongBoDiem'], 'Chưa ghi nhận')); ?></strong></p>
        <?php } else { ?>
            <?php if ($loiCongBo['diem']) { ?>
                <ul class="alert error" id="loi-cong-bo-diem">
                    <?php foreach ($loiCongBo['diem'] as $loi) { ?><li><?php echo esc($loi); ?></li><?php } ?>
                </ul>
            <?php } ?>
            <?php if ($p->coQuyenCongBo()) { ?>
            <form method="post" action="<?php echo esc($urlCongBo); ?>" onsubmit="return confirm('Bạn có chắc chắn muốn công bố điểm thi của kỳ tuyển sinh này không?')">
                <?php token(); ?>
                <input type="hidden" name="act" value="publishscore">
                <input type="hidden" name="kyCongBo" value="<?php echo esc($ky); ?>">
                <button name="save" value="1"<?php if ($loiCongBo['diem']) echo ' disabled aria-describedby="loi-cong-bo-diem"'; ?>>Công bố điểm thi</button>
            </form>
            <?php } ?>
        <?php } ?>
    </section>

    <section class="panel">
        <div class="list-head">
            <h2>Kết quả xét tuyển</h2>
            <span class="pill"><?php echo $ketQuaDaCongBo ? 'Đã công bố' : 'Chưa công bố'; ?></span>
        </div>
        <p>Thời gian dự kiến công bố <strong><?php echo esc($dinhDangGio($r['duKienCongBoKetQua'], 'Chưa thiết lập')); ?></strong></p>
        <?php if ($ketQuaDaCongBo) { ?>
            <p>Thời gian công bố thực tế <strong><?php echo esc($dinhDangGio($r['ngayCongBoKetQua'], 'Chưa ghi nhận')); ?></strong></p>
        <?php } ?>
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
        <?php if (!$ketQuaDaCongBo && $loiCongBo['ketQua']) { ?>
            <ul class="alert error" id="loi-cong-bo-ket-qua">
                <?php foreach ($loiCongBo['ketQua'] as $loi) { ?><li><?php echo esc($loi); ?></li><?php } ?>
            </ul>
        <?php } ?>
        <?php if (!$ketQuaDaCongBo && $p->coQuyenCongBo()) { ?>
            <form class="workflow-actions" method="post" action="<?php echo esc($urlCongBo); ?>" onsubmit="return confirm('Bạn có chắc chắn muốn công bố kết quả xét tuyển của kỳ tuyển sinh này không?')">
                <?php token(); ?>
                <input type="hidden" name="act" value="publish">
                <input type="hidden" name="kyCongBo" value="<?php echo esc($ky); ?>">
                <button name="save" value="1"<?php if ($loiCongBo['ketQua']) echo ' disabled aria-describedby="loi-cong-bo-ket-qua"'; ?>>Công bố kết quả xét tuyển</button>
            </form>
        <?php } ?>
    </section>
    <?php if ($ky === 'KYUC14' && $p->coQuyenCongBo()) { ?>
    <form class="test-reset-action" method="post" action="<?php echo esc($urlCongBo); ?>" onsubmit="return confirm('Xóa kết quả test và đặt lại UC14 từ đầu? Thao tác này chỉ ảnh hưởng KYUC14.')">
        <?php token(); ?>
        <input type="hidden" name="act" value="resettest">
        <input type="hidden" name="kyCongBo" value="KYUC14">
        <input type="hidden" name="kyTest" value="KYUC14">
        <button class="secondary test-reset-button" name="save" value="1" title="Xóa kết quả phát sinh và đưa KYUC14 về trạng thái ban đầu">Đặt lại test UC14</button>
    </form>
    <?php } ?>
</div>
</div>
