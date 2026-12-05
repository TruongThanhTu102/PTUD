<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cCongBo.php");
$p = new clsCCongBo();
include("view/so_chung.php");
$r = ($p->getKy($ky)->fetch_assoc() ? : array());
?>
<div class="panel tablewrap">
    <h2>Danh sách kết quả xét tuyển</h2>
    <?php $kqBang = $p->getAllKQ($ky); ?>
    <table>
        <tr>
            <th>Mã thí sinh</th>
            <th>Họ tên</th>
            <th>Trường THPT</th>
            <th>Nguyện vọng</th>
            <th>Tổng điểm</th>
            <th>Kết quả</th>
            <th>Trạng thái</th>
        </tr>
        <?php if (!$kqBang) { ?>
            <tr>
                <td colspan="7" class="muted">Chưa có dữ liệu.</td>
            </tr>
        <?php } foreach ($kqBang as $dong) { ?>
            <tr>
                <td><?php echo esc(maThiSinhHienThi($dong['soThiSinh'])); ?></td>
                <td><?php echo esc($dong['hoTen']); ?></td>
                <td><?php echo esc($dong['tenTruong'] ?? "—"); ?></td>
                <td><?php echo esc($dong['thuTuNguyenVong'] ?? "—"); ?></td>
                <td><?php echo $dong['tongDiem'] !== null ? esc($dong['tongDiem']) : 'Chưa đủ điểm thi'; ?></td>
                <td><?php echo $dong['ketQua'] !== null ? esc($dong['ketQua']) : ($dong['tongDiem'] !== null ? 'Thiếu điểm chuẩn' : 'Chưa đủ dữ liệu'); ?></td>
                <td><?php echo esc($dong['trangThai']); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>

<?php if (!empty($r['trangThaiCongBoKetQua'])) { ?>
    <p class="notice">Kết quả đã được công bố. Không thể công bố lại.</p>
<?php } else { ?>
    <form class="panel so-form" method="POST" onsubmit="return confirm('Bạn đã kiểm tra danh sách kết quả xét tuyển chưa? Xác nhận công bố kết quả?')">
        <?php token(); ?>
        <input type="hidden" name="act" value="publish">
        <button type="submit" name="save" value="1">Công bố kết quả xét tuyển</button>
    </form>
<?php } ?>
</div>
