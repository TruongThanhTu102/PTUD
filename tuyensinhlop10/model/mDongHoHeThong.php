<?php

final class DongHoHeThong
{
    private const MUI_GIO = 'Asia/Ho_Chi_Minh';
    private static bool $daKhoiTao = false;
    private static ?DateTimeImmutable $gioDemo = null;

    public static function choPhepDemo(): bool
    {
        $host = $_SERVER['HTTP_HOST'] ?? '';
        $loopback = ['127.0.0.1', '::1', '::ffff:127.0.0.1'];

        // Production phải có cấu hình môi trường riêng, dù được truy cập từ máy chủ.
        return getenv('TUYENSINH_ENV') === 'local'
            && in_array($_SERVER['REMOTE_ADDR'] ?? '', $loopback, true)
            && (!isset($_SERVER['SERVER_ADDR']) || in_array($_SERVER['SERVER_ADDR'], $loopback, true))
            && preg_match('/^(localhost|127\.0\.0\.1|\[::1\])(?::[0-9]{1,5})?$/iD', $host)
            && !isset($_SERVER['HTTP_FORWARDED'])
            && !isset($_SERVER['HTTP_X_FORWARDED_FOR'])
            && !isset($_SERVER['HTTP_X_FORWARDED_HOST'])
            && !isset($_SERVER['HTTP_X_REAL_IP']);
    }

    private static function thuMucCauHinh(): string
    {
        // Một cấu hình cho mỗi bản cài đặt, nằm ngoài thư mục có thể truy cập qua web.
        return sys_get_temp_dir() . '/tuyensinh-demo-time-' . hash('sha256', dirname(__DIR__));
    }

    private static function thuMucRieng(string $thuMuc): bool
        {
            if (!is_dir($thuMuc) || is_link($thuMuc)) {
                return false;
            }

            if (PHP_OS_FAMILY === 'Windows') {
                return is_readable($thuMuc) 
                    && is_writable($thuMuc);
            }

            return (fileperms($thuMuc) & 0077) === 0
                && (!function_exists('posix_geteuid')
                    || fileowner($thuMuc) === posix_geteuid());
        }

    private static function docGio(string $value): ?DateTimeImmutable
    {
        if (!preg_match('/^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}(?::[0-9]{2})?$/D', $value)) {
            return null;
        }
        $format = 'Y-m-d\TH:i:s';
        if (strlen($value) === 16) {
            $format = 'Y-m-d\TH:i';
        }
        $gio = DateTimeImmutable::createFromFormat('!' . $format, $value, new DateTimeZone(self::MUI_GIO));
        return $gio && $gio->format($format) === $value && (int)$gio->format('Y') >= 1000 ? $gio : null;
    }

    public static function gioDemo(): ?DateTimeImmutable
    {
        if (!self::$daKhoiTao) {
            self::$daKhoiTao = true;
            $thuMuc = self::thuMucCauHinh();
            $tep = $thuMuc . '/clock.local.json';
            if (self::choPhepDemo() && self::thuMucRieng($thuMuc) && is_file($tep) && !is_link($tep)) {
                $cauHinh = json_decode(@file_get_contents($tep) ?: '', true);
                if (is_string($cauHinh['gio'] ?? null)) {
                    self::$gioDemo = self::docGio($cauHinh['gio']);
                }
            }
        }
        return self::$gioDemo;
    }

    public static function gioThuc(): DateTimeImmutable
    {
        return new DateTimeImmutable('now', new DateTimeZone(self::MUI_GIO));
    }

    public static function hienTai(): DateTimeImmutable
    {
        return self::gioDemo() ?? self::gioThuc();
    }

    public static function luuDemo(bool $bat, string $value): void
    {
        if (!self::choPhepDemo()) {
            throw new Exception('Demo Time chỉ dùng được trên localhost đã cấu hình.');
        }
        $gio = $bat ? self::docGio($value) : null;
        if ($bat && !$gio) {
            throw new Exception('Vui lòng nhập ngày và giờ giả lập hợp lệ.');
        }

        // Ghi tệp tạm rồi đổi tên để các yêu cầu khác chỉ đọc cấu hình đã ghi xong.
        $thuMuc = self::thuMucCauHinh();
        if (!is_dir($thuMuc)) {
            @mkdir($thuMuc, 0700);
        }
        if (!self::thuMucRieng($thuMuc)) {
            throw new Exception('Không mở được thư mục cấu hình riêng của Demo Time.');
        }
        $tep = $thuMuc . '/clock.local.json';
        $tam = tempnam($thuMuc, 'clock-');
        if ($tam === false) {
            throw new Exception('Không tạo được tệp cấu hình Demo Time.');
        }
        try {
            $noiDung = json_encode(['gio' => $gio?->format('Y-m-d\TH:i:s')]);
            if (@file_put_contents($tam, $noiDung) !== strlen($noiDung) || !@rename($tam, $tep)) {
                throw new Exception('Không lưu được cấu hình Demo Time.');
            }
            self::$gioDemo = $gio;
            self::$daKhoiTao = true;
        } finally {
            if (is_file($tam)) {
                unlink($tam);
            }
        }
    }
}
