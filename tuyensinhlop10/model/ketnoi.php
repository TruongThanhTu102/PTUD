<?php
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
// Sinh mã duy nhất có tiền tố TS, HS, PK...
function maMoi($prefix)
{
    return $prefix . strtoupper(bin2hex(random_bytes(8)));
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
    $con->query("INSERT INTO NhatKyHeThong(maTaiKhoan,hanhDong,tenBang,maBanGhi) VALUES($a,$b,$c,$d)");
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
function kyChon($page, $ky, $ds)
{
    echo '<form method="get" class="tools"><input type="hidden" name="page" value="' . esc($page) . '"><label>Kỳ tuyển sinh <select name="ky">';
    while ($r = $ds->fetch_assoc()) {
        echo '<option value="' . esc($r['maKyTuyenSinh']) . '" ' . ($ky == $r['maKyTuyenSinh'] ? 'selected' : '') . '>' . esc($r['tenKyTuyenSinh']) . '</option>';
    }
    echo '</select></label><button>Xem</button></form>';
}
function dsKy($ts = null)
{
    $p = new clsKetNoi();
    $c = $p->moketnoi();
    $sql = 'SELECT k.* FROM KyTuyenSinh k';
    if ($ts !== null) {
        $sql .= ' JOIN HoSoTuyenSinh h ON h.maKyTuyenSinh=k.maKyTuyenSinh WHERE h.maThiSinh=' . q($c, $ts);
    }
    $r = $c->query($sql . ' ORDER BY k.namTuyenSinh DESC');
    $c->close();
    return $r;
}
function chonKy($ds, $macDinhKyMoiNhat = true)
{
    // Chỉ chọn kỳ có trong danh sách được phép truy cập.
    $ky = '';
    $yeuCau = $_GET['ky'] ?? '';
    if ($ds->num_rows > 0) {
        $ds->data_seek(0);
        while ($r = $ds->fetch_assoc()) {
            if ($macDinhKyMoiNhat && $ky === '') $ky = $r['maKyTuyenSinh'];
            if (is_string($yeuCau) && $r['maKyTuyenSinh'] === $yeuCau) {
                $ky = $yeuCau;
                break;
            }
        }
        $ds->data_seek(0);
    }
    return $ky;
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
