<?php
require_once __DIR__ . '/mDongHoHeThong.php';

class clsKetNoi
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function moketnoi()
    {
        mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
        $cfg = require __DIR__ . '/../config.php';
        // $con = mysqli_connect($cfg['host'], $cfg['user'], $cfg['password'], $cfg['tuyensinh_lop10_demo']);
        $con = mysqli_connect($cfg['host'], $cfg['user'], $cfg['password'], $cfg['database']);
        mysqli_set_charset($con, 'utf8mb4');
        $con->query("SET time_zone = '+07:00'");
        return $con;
    }
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function dongketnoi($con)
    {
        return $con->close();
    }
}
// Hàm dùng chung để không lặp lại kết nối và xử lý chuỗi.
// Thêm dấu nháy và xử lý ký tự đặc biệt trong giá trị SQL.
function q($con, $value)
{
    if (is_array($value) || is_object($value)) {
        throw new Exception('Dữ liệu không hợp lệ.');
    }
    return "'" . $con->real_escape_string((string)$value) . "'";
}

// Truyền mốc thời gian từ PHP vào câu SQL, cùng cách xử lý giá trị với các truy vấn hiện có.
function gioHeThongSQL($con)
{
    return q($con, DongHoHeThong::hienTai()->format('Y-m-d H:i:s'));
}

function trangThaiKySQL($con, string $biDanh)
{
    if (!DongHoHeThong::gioDemo()) {
        return "$biDanh.trangThai";
    }
    $ngay = q($con, DongHoHeThong::hienTai()->format('Y-m-d'));
    // Tính trạng thái kỳ theo lịch khi demo. Dữ liệu trạng thái đã lưu không bị đổi.
    return "(CASE WHEN $ngay < $biDanh.ngayBatDau THEN 'Chưa diễn ra'
                  WHEN $ngay > $biDanh.ngayKetThuc THEN 'Đã kết thúc'
                  ELSE 'Đang diễn ra' END)";
}
// Sinh mã ngẫu nhiên ẩn danh (dùng cho mã phách).
function maMoi($prefix)
{
    return $prefix . strtoupper(bin2hex(random_bytes(8)));
}

// Sinh mã tuần tự dạng TIỀN_TỐ + số (VD: CT025, NV329, PC156...) tránh trùng khóa chính.
function maTuanTu($con, string $table, string $col, string $prefix, int $pad = 3): string
{
    $len = strlen($prefix);
    $regex = q($con, '^' . $prefix . '[0-9]{1,8}$');
    $sql = "SELECT COALESCE(MAX(CAST(SUBSTRING($col, " . ($len + 1) . ") AS UNSIGNED)), 0)
            FROM $table
            WHERE $col REGEXP $regex
            FOR UPDATE";
    $so = (int)$con->query($sql)->fetch_row()[0] + 1;
    while (true) {
        $ma = $prefix . str_pad((string)$so, $pad, '0', STR_PAD_LEFT);
        $maSql = q($con, $ma);
        if (!$con->query("SELECT 1 FROM $table WHERE $col=$maSql LIMIT 1 FOR UPDATE")->num_rows) {
            return $ma;
        }
        $so++;
    }
}

// Sinh cặp [ma, so] đồng bộ giữa khóa chính (HS183, TS183, TK180) và cột số thứ tự.
function maTuanTuTheoSo($con, string $table, string $col, string $soCol, string $prefix, int $pad = 3): array
{
    $len = strlen($prefix);
    $regex = q($con, '^' . $prefix . '[0-9]{1,8}$');
    $maxMa = (int)$con->query("SELECT COALESCE(MAX(CAST(SUBSTRING($col, " . ($len + 1) . ") AS UNSIGNED)), 0)
                              FROM $table WHERE $col REGEXP $regex FOR UPDATE")->fetch_row()[0];
    $maxSo = (int)$con->query("SELECT COALESCE(MAX($soCol), 0) FROM $table FOR UPDATE")->fetch_row()[0];
    $so = max($maxMa, $maxSo) + 1;
    while (true) {
        $ma = $prefix . str_pad((string)$so, $pad, '0', STR_PAD_LEFT);
        $maSql = q($con, $ma);
        if (!$con->query("SELECT 1 FROM $table WHERE $col=$maSql OR $soCol=$so LIMIT 1 FOR UPDATE")->num_rows) {
            return [$ma, $so];
        }
        $so++;
    }
}

function maHoSoHienThi($soHoSo)
{
    return 'HS' . str_pad((string)$soHoSo, 3, '0', STR_PAD_LEFT);
}

function maThiSinhHienThi($soThiSinh)
{
    return 'TS' . str_pad((string)$soThiSinh, 3, '0', STR_PAD_LEFT);
}

function maTaiKhoanHienThi($soTaiKhoan)
{
    return 'TK' . str_pad((string)$soTaiKhoan, 3, '0', STR_PAD_LEFT);
}
function lay($sql)
{
    $p = new clsKetNoi();
    $con = $p->moketnoi();
    try {
        return $con->query($sql);
    } finally {
        $p->dongketnoi($con);
    }
}
// Chuyển ký tự HTML thành văn bản để hiển thị an toàn.
function esc($s)
{
    return htmlspecialchars((string)$s, ENT_QUOTES, 'UTF-8');
}
// Lưu người thực hiện và thời điểm thao tác vào nhật ký.
function nhatKy($con, $action, $table, $id)
{
    $a = q($con, $_SESSION['maTaiKhoan']);
    $b = q($con, $action);
    $c = q($con, $table);
    $d = q($con, $id);
    $gioThuc = q($con, DongHoHeThong::gioThuc()->format('Y-m-d H:i:s'));
    $gioDemo = DongHoHeThong::gioDemo();
    $nguCanh = $gioDemo ? q($con, 'Demo Time: ' . $gioDemo->format('Y-m-d H:i:s')) : 'NULL';
    $con->query("INSERT INTO NhatKyHeThong(maTaiKhoan,hanhDong,tenBang,maBanGhi,ngayTao,duLieuCu)
                 VALUES($a,$b,$c,$d,$gioThuc,$nguCanh)");
}
// Từ chối form không có mã kiểm tra hợp lệ.
function kiemTraPost()
{
    if (!isset($_SESSION['csrf']) || !is_string($_POST['csrf'] ?? null) || !hash_equals($_SESSION['csrf'], $_POST['csrf'])) {
        throw new Exception('Biểu mẫu hết hiệu lực.');
    }
}
// Tạo ô ẩn kiểm tra form gửi từ chính hệ thống.
function token()
{
    echo '<input type="hidden" name="csrf" value="' . esc($_SESSION['csrf']) . '">';
}
function tb($s)
{
    echo '<p class="notice">' . esc($s) . '</p>';
}
function moHopThoai($id, $tieuDe, $quayLai, $mo = true, $rong = false)
{
    $class = $rong ? 'portal-dialog portal-dialog-wide' : 'portal-dialog';
    echo '<dialog id="' . esc($id) . '" class="' . $class . '" aria-labelledby="' . esc($id) . '-title"' .
        ($mo ? ' open data-open-on-load' : '') . '>';
    echo '<div class="portal-dialog-header"><h2 id="' . esc($id) . '-title">' . esc($tieuDe) . '</h2>' .
        '<a class="portal-dialog-close" href="' . esc($quayLai) . '" aria-label="Đóng hộp thoại" data-close-dialog>×</a></div>';
}
function trangThaiPK($s)
{
    if ($s == 'Đã gửi') {
        return 'Chờ xử lý';
    }
    if ($s == 'Đang chấm') {
        return 'Chờ chấm phúc khảo';
    }
    return $s;
}
function nhanNamHoc(array $ky): string
{
    if (preg_match('~^\s*(\d{4})\s*[-–—/]\s*(\d{4})\s*$~u', $ky['namHoc'] ?? '', $m)) {
        return 'Năm học ' . $m[1] . ' - ' . $m[2];
    }
    $nam = (int)($ky['namTuyenSinh'] ?? 0);
    return $nam > 0 ? 'Năm học ' . $nam . ' - ' . ($nam + 1) : 'Chưa xác định năm học';
}

function luaChonKy(mysqli_result|array $ds, string $ky): void
{
    $rows = $ds instanceof mysqli_result ? $ds->fetch_all(MYSQLI_ASSOC) : $ds;
    foreach ($rows as $row) {
        $maKy = $row['maKyTuyenSinh'];
        echo '<option value="' . esc($maKy) . '"' . ($ky === $maKy ? ' selected' : '') . '>' . esc(nhanNamHoc($row)) . '</option>';
    }
}

function kyChon($page, $ky, $ds)
{
    echo '<form method="get" class="tools"><input type="hidden" name="page" value="' . esc($page) . '"><label>Kỳ tuyển sinh <select name="ky">';
    luaChonKy($ds, $ky);
    echo '</select></label><button>Xem</button></form>';
}
function dsKy($ts = null)
{
    $p = new clsKetNoi();
    $c = $p->moketnoi();
    $trangThai = trangThaiKySQL($c, 'k');
    $sql = "SELECT k.*, $trangThai AS trangThaiTheoGio FROM KyTuyenSinh k";
    if ($ts !== null) {
        $sql .= ' JOIN HoSoTuyenSinh h ON h.maKyTuyenSinh=k.maKyTuyenSinh WHERE h.maThiSinh=' . q($c, $ts);
    }
    $r = $c->query($sql . ' ORDER BY k.namTuyenSinh DESC');
    $c->close();
    return $r;
}
function chonKy($ds, $macDinhKyMoiNhat = true, bool $uuTienDangDienRa = false)
{
    if ($ds->num_rows === 0) return '';
    $ds->data_seek(0);
    $kyMoiNhat = '';
    $kyDangDienRa = '';
    $yeuCau = $_GET['ky'] ?? '';
    while ($r = $ds->fetch_assoc()) {
        $maKy = $r['maKyTuyenSinh'];
        if ($maKy === $yeuCau) {
            $ds->data_seek(0);
            return $maKy;
        }
        if ($kyMoiNhat === '') $kyMoiNhat = $maKy;
        if ($uuTienDangDienRa && $kyDangDienRa === '' && ($r['trangThaiTheoGio'] ?? $r['trangThai']) === 'Đang diễn ra') {
            $kyDangDienRa = $maKy;
        }
    }
    $ds->data_seek(0);
    return $kyDangDienRa ?: ($macDinhKyMoiNhat ? $kyMoiNhat : '');
}
function doDai($s)
{
    return function_exists('mb_strlen') ? mb_strlen($s, 'UTF-8') : strlen($s);
}

// Điều kiện cho các truy vấn dùng bí danh n cho bảng NhanSu.
function dieuKienNhanSuTheoKy($con, $ky)
{
    $k = q($con, $ky);
    return "(EXISTS (
                SELECT 1 FROM NhanSuKyTuyenSinh nk
                WHERE nk.maNhanSu=n.maNhanSu AND nk.maKyTuyenSinh=$k
             ) OR EXISTS (
                SELECT 1 FROM PhanCong p
                WHERE p.maNhanSu=n.maNhanSu AND p.maKyTuyenSinh=$k AND p.trangThai<>'Đã hủy'
             ))";
}

// Điều kiện cho các truy vấn bảng TruongTHCS / TruongTHPT theo kỳ tuyển sinh.
function dieuKienTruongTheoKy($con, string $loaiTruong, string $ky, string $biDanh = 't'): string
{
    $k = q($con, $ky);
    if ($loaiTruong === 'THCS') {
        return "(EXISTS (
                    SELECT 1 FROM TruongKyTuyenSinh tk
                    WHERE tk.loaiTruong='THCS' AND tk.maTruong=$biDanh.maTruong AND tk.maKyTuyenSinh=$k
                 ) OR EXISTS (
                    SELECT 1 FROM HoSoTuyenSinh hs
                    WHERE hs.maTruong=$biDanh.maTruong AND hs.maKyTuyenSinh=$k
                 ))";
    }
    return "(EXISTS (
                SELECT 1 FROM TruongKyTuyenSinh tk
                WHERE tk.loaiTruong='THPT' AND tk.maTruong=$biDanh.maTruong AND tk.maKyTuyenSinh=$k
             ) OR EXISTS (
                SELECT 1 FROM KhaNangTiepNhan kn
                WHERE kn.maTruong=$biDanh.maTruong AND kn.maKyTuyenSinh=$k
             ) OR EXISTS (
                SELECT 1 FROM ChiTieuTuyenSinh ct
                WHERE ct.maTruong=$biDanh.maTruong AND ct.maKyTuyenSinh=$k
             ) OR EXISTS (
                SELECT 1 FROM DiemThi dt
                WHERE dt.maTruong=$biDanh.maTruong AND dt.maKyTuyenSinh=$k
             ) OR EXISTS (
                SELECT 1 FROM DiemChuan dc
                WHERE dc.maTruong=$biDanh.maTruong AND dc.maKyTuyenSinh=$k
             ) OR EXISTS (
                SELECT 1 FROM NguyenVong nv
                WHERE nv.maTruong=$biDanh.maTruong AND nv.maKyTuyenSinh=$k
             ))";
}

// Gọi trong giao dịch xóa, sau khi đã khóa bản ghi nhân sự.
function nhanSuCoNghiepVu($con, $maNhanSu)
{
    $id = q($con, $maNhanSu);
    foreach (['PhanCong', 'PhanCongPhucKhao', 'KetQuaPhucKhao'] as $bang) {
        if ($con->query("SELECT maNhanSu FROM $bang WHERE maNhanSu=$id LIMIT 1 FOR UPDATE")->num_rows) {
            return true;
        }
    }
    return false;
}
