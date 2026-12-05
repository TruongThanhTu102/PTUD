<?php
// View: nhận yêu cầu, gọi Controller và hiển thị dữ liệu.

if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cNhapDiem.php");
$p = new clsCNhapDiem();
include("view/chung.php");
// UC18
        $rows = $p->getBaiThi($ky, $_SESSION["maNhanSu"]);
?>
<form class="panel" method="POST">
    <?php token(); ?>
    <input type="hidden" name="act" value="save">
<?php echo '<div class="tablewrap"><table><tr><th>Phách</th><th>Môn</th><th>Phòng</th><th>Điểm</th></tr>';
        while ($r = $rows->fetch_assoc()) echo '<tr><td>' . esc($r['maPhach']) . '</td><td>' . esc($r['maMonThi']) . '</td><td>' . esc($r['maPhongThi']) . '</td><td><input type="number" min="0" max="10" step="0.01" name="scores[' . esc($r['maBaiThi']) . ']" value="' . esc($r['diemSo']) . '"></td></tr>';
        echo '</table></div>';
        if (!$rows->num_rows) tb('Không có bài thi thuộc phạm vi chấm.');
?>
    <button type="submit" name="save" value="1">Lưu điểm</button>
</form>
<?php
