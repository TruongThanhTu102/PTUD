<?php
if (!defined('APP_ENTRY') || !$role) {
    http_response_code(403);
    exit;
}
// Chỉ ADMIN có đủ ba quyền nghiệp vụ mới xem được nhật ký của mọi người.
$toanQuyen = $role === 'ADMIN';
$ds = $pTK->getNhatKy($_SESSION['maTaiKhoan'], $toanQuyen);
?>
<h1>Nhật ký thao tác</h1>
<div class="panel tablewrap">
    <table>
        <tr><th>Thời gian thực tế</th><th>Thời gian giả lập</th><th>Người thực hiện</th><th>Tài khoản</th><th>Hành động</th><th>Bảng</th><th>Mã bản ghi</th></tr>
        <?php while ($j = mysqli_fetch_assoc($ds)) { ?>
            <tr>
                <td style="white-space: nowrap;"><?php echo esc($j['ngayTao']); ?></td>
                <td><?php echo esc(str_starts_with($j['duLieuCu'] ?? '', 'Demo Time: ') ? substr($j['duLieuCu'], 11) : '—'); ?></td>
                <td><?php echo esc($j['hoTen']); ?></td>
                <td><?php echo esc($j['tenDangNhap']); ?></td>
                <td><?php echo esc($j['hanhDong']); ?></td>
                <td><?php echo esc($j['tenBang']); ?></td>
                <td><?php echo esc($j['maBanGhi']); ?></td>
            </tr>
        <?php } ?>
    </table>
</div>
