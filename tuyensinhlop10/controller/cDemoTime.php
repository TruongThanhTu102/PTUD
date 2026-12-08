<?php
require_once __DIR__ . '/../model/ketnoi.php';

class clsCDemoTime
{
    public function save($vaiTro, array $duLieu): void
    {
        if ($vaiTro !== 'ADMIN' || !DongHoHeThong::choPhepDemo()) {
            http_response_code(403);
            throw new Exception('Bạn không có quyền thay đổi Demo Time trong môi trường này.');
        }
        kiemTraPost();
        $act = $duLieu['demo_time'] ?? '';
        $gio = $duLieu['demo_datetime'] ?? '';
        if (!in_array($act, ['apply', 'off'], true) || !is_string($gio)) {
            throw new Exception('Thao tác Demo Time không hợp lệ.');
        }
        DongHoHeThong::luuDemo($act === 'apply', $gio);
    }
}
