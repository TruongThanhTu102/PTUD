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
$truong = $p->getTruong($ky)->fetch_all(MYSQLI_ASSOC);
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

    <details class="panel portal-disclosure"<?php if (!$ketQuaDaCongBo && (($_POST['act'] ?? '') === 'cutoff' || $thieuThongTin)) echo ' open'; ?>>
        <summary>Điểm chuẩn theo trường và nguyện vọng</summary>
        <?php if (!$truong) { ?>
            <p class="muted">Chưa có trường nào được phân bổ chỉ tiêu trong kỳ này.</p>
        <?php } else { ?>
            <div class="tablewrap">
                <table>
                    <thead><tr><th scope="col">Trường THPT</th><th scope="col">Nguyện vọng 1</th><th scope="col">Nguyện vọng 2</th><th scope="col">Nguyện vọng 3</th></tr></thead>
                    <tbody>
                        <?php foreach ($truong as $t) { ?>
                            <tr><th scope="row"><?php echo esc($t['tenTruong']); ?></th>
                                <?php for ($rank = 1; $rank <= 3; $rank++) { ?>
                                    <td><?php echo esc($t['nv' . $rank] ?? 'Chưa nhập'); ?></td>
                                <?php } ?>
                            </tr>
                        <?php } ?>
                    </tbody>
                </table>
            </div>
            <?php if (!$ketQuaDaCongBo && $diemDaCongBo && $daDenXetTuyen) { ?>
                <form method="post" action="<?php echo esc($urlCongBo); ?>" class="tools cutoff-form">
                    <?php token(); ?>
                    <input type="hidden" name="act" value="cutoff">
                    <label>Trường THPT
                        <select name="id" required>
                            <option value="">Chọn trường</option>
                            <?php foreach ($truong as $t) { ?>
                                <option value="<?php echo esc($t['maTruong']); ?>"<?php if (($_POST['id'] ?? '') === $t['maTruong']) echo ' selected'; ?>><?php echo esc($t['tenTruong']); ?></option>
                            <?php } ?>
                        </select>
                    </label>
                    <label>Thứ tự nguyện vọng
                        <select name="rank">
                            <?php for ($rank = 1; $rank <= 3; $rank++) { ?>
                                <option value="<?php echo $rank; ?>"<?php if (($_POST['rank'] ?? '') === (string)$rank) echo ' selected'; ?>><?php echo $rank; ?></option>
                            <?php } ?>
                        </select>
                    </label>
                    <label>Điểm chuẩn
                        <input name="score" type="number" min="0" max="999.99" step=".01" required value="<?php echo esc(is_string($_POST['score'] ?? null) ? $_POST['score'] : ''); ?>">
                    </label>
                    <button name="save" value="1">Lưu điểm chuẩn</button>
                </form>
            <?php } elseif (!$ketQuaDaCongBo) { ?>
                <p class="muted">Có thể cập nhật điểm chuẩn sau khi công bố điểm và bước vào giai đoạn xét tuyển.</p>
            <?php } ?>
        <?php } ?>
    </details>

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
            <p class="muted">Hoàn tất điểm thi và điểm chuẩn trước khi công bố kết quả.</p>
        <?php } ?>
    </section>
</div>
</div>
