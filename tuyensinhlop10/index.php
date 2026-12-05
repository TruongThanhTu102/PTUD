<?php
define('APP_ENTRY', true);
session_start();
date_default_timezone_set('Asia/Ho_Chi_Minh');
include_once("model/ketnoi.php");
include_once("controller/cTaiKhoan.php");

if (!isset($_SESSION['csrf'])) {
    $_SESSION['csrf'] = bin2hex(random_bytes(16));
}
$pTK = new clsCTK();
$loi = '';
$page = 'trangchu';
if (isset($_GET['page']) && is_string($_GET['page'])) {
    $page = $_GET['page'];
}
$role = '';
$quyen = array();

// Đăng nhập và đăng xuất bằng form POST.
try {
    if (isset($_POST['logout'])) {
        kiemTraPost();
        $_SESSION = array();
        session_destroy();
        header('Location: index.php');
        exit;
    }
    if (isset($_POST['login'])) {
        kiemTraPost();
        if ($pTK->login(trim($_POST['ten'] ?? ''), $_POST['pass'] ?? '')) {
            header('Location: index.php');
            exit;
        }
        $loi = 'Sai tên đăng nhập, mật khẩu hoặc tài khoản không được phép đăng nhập.';
        $page = 'login';
    }

    // Kiểm tra lại tài khoản và quyền từ database ở mỗi lần truy cập.
    if (isset($_SESSION['maTaiKhoan'])) {
        $tk = $pTK->getID($_SESSION['maTaiKhoan']);
        if ($tk) {
            $ds = $pTK->getQuyen($tk['maTaiKhoan']);
            while ($r = mysqli_fetch_assoc($ds)) {
                $quyen[] = $r['maQuyen'];
            }
        }
        if (!$tk || !in_array('UC01', $quyen)) {
            $_SESSION = array();
            session_destroy();
            header('Location: index.php?page=login');
            exit;
        }
        $_SESSION['maVaiTro'] = $tk['maVaiTro'];
        $_SESSION['maThiSinh'] = $tk['maThiSinh'];
        $_SESSION['maNhanSu'] = $tk['maNhanSu'];
        $_SESSION['maTruong'] = $tk['maTruong'];
        $_SESSION['tenDangNhap'] = $tk['tenDangNhap'];
        $role = $tk['maVaiTro'];
        $tenVaiTro = $tk['tenVaiTro'];
        $hoTen = $tk['hoTen'];
    }
} catch (Throwable $e) {
    error_log($e->getMessage());
    $loi = 'Không thể kiểm tra tài khoản. Vui lòng kiểm tra kết nối MySQL.';
    $role = '';
    $quyen = array();
}

// Danh sách chức năng, mã UC và vai trò theo đặc tả.
$menu = array(
    'nguoidung' => array('UC02', 'Quản lý người dùng', 'ADMIN', 'users'),
    'hoso' => array('UC03', 'Quản lý hồ sơ tuyển sinh', 'ADMIN', 'file'),
    'hoso_ts' => array('UC04', 'Xem hồ sơ thí sinh', 'TS', 'file'),
    'nguyenvong' => array('UC05', 'Đăng ký nguyện vọng', 'TS', 'list'),
    'dieuchinh' => array('UC06', 'Điều chỉnh nguyện vọng', 'TS', 'edit'),
    'tracuu' => array('UC07', 'Tra cứu điểm thi', 'TS', 'search'),
    'dangky' => array('UC08', 'Đăng ký phúc khảo', 'TS', 'list'),
    'ketqua' => array('UC09', 'Xem kết quả xét tuyển', 'TS', 'chart'),
    'kythi' => array('UC10', 'Thiết lập kỳ tuyển sinh', 'SO', 'calendar'),
    'truong' => array('UC11', 'Quản lý danh mục trường', 'SO', 'school'),
    'chitieu' => array('UC12', 'Phân bổ chỉ tiêu tuyển sinh', 'SO', 'chart'),
    'diemthi' => array('UC13', 'Quản lý điểm thi', 'SO', 'school'),
    'congbo' => array('UC14', 'Công bố kết quả xét tuyển', 'SO', 'announce'),
    'rade' => array('UC15', 'Quản lý hội đồng ra đề thi', 'SO', 'users'),
    'thongke' => array('UC16', 'Thống kê báo cáo kết quả tuyển sinh', 'SO', 'chart'),
    'phach' => array('UC17', 'Quản lý phách', 'PHACH', 'file'),
    'nhapdiem' => array('UC18', 'Nhập điểm thi', 'CHAM', 'edit'),
    'diempk' => array('UC19', 'Cập nhật điểm phúc khảo', 'PK', 'edit'),
    'coithi' => array('UC20', 'Quản lý hội đồng coi thi', 'SO', 'users'),
    'chamthi' => array('UC21', 'Quản lý hội đồng chấm thi', 'SO', 'users'),
    'nhansu' => array('UC22', 'Quản lý nhân sự', 'ADMIN', 'users'),
    'phuckhao' => array('UC23', 'Quản lý danh sách phúc khảo', 'PK', 'list'),
    'hdpk' => array('UC24', 'Quản lý hội đồng phúc khảo', 'SO', 'users'),
);

// Lọc cả giao diện lẫn đường dẫn truy cập, không chỉ ẩn nút trên giao diện.
$menuDuocPhep = array();
foreach ($menu as $key => $m) {
    if (($role == $m[2] || ($role == 'THPT' && $m[0] == 'UC16'))
        && in_array($m[0], $quyen)
    ) {
        $menuDuocPhep[$key] = $m;
    }
}
if (isset($menu[$page]) && !isset($menuDuocPhep[$page])) {
    if (!$role) {
        $page = 'login';
        $loi = 'Vui lòng đăng nhập để sử dụng chức năng.';
    } else {
        $page = 'trangchu';
        http_response_code(403);
        $loi = 'Bạn không có quyền truy cập chức năng này.';
    }
}
if ($role && $page == 'login') {
    $page = 'trangchu';
}
?>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hệ thống tuyển sinh lớp 10</title>
    <link rel="stylesheet" href="style.css?v=20261205-uc05-sua-theo-dong">
</head>

<body>
    <?php if (!$role) { ?>
        <?php include("view/login.php"); ?>
    <?php } else { ?>
        <header class="header">
            <div class="brand">
                <a class="logo" href="index.php"><img src="image/school.svg" alt="Tuyển sinh"></a>
                <div>
                    <strong>HỆ THỐNG TUYỂN SINH LỚP 10</strong>
                    <small>Cổng thông tin tuyển sinh trực tuyến</small>
                </div>
            </div>
            <span class="header-note">CỔNG THÔNG TIN ĐIỆN TỬ</span>
        </header>
        <nav class="topnav">
            <a href="index.php">Trang chủ</a>
            <div class="right">
                <?php if ($role) { ?>
                    <!-- Menu tài khoản dùng HTML details, không cần JavaScript. -->
                    <details class="user-dropdown">
                        <summary><?php echo esc($hoTen); ?> <span>▾</span></summary>
                        <div class="user-dropdown-menu">
                            <small><?php echo esc($tenVaiTro); ?></small>
                            <a href="?page=thongtincanhan">Thông tin cá nhân</a>
                            <a href="?page=doimatkhau">Đổi mật khẩu</a>
                            <a href="?page=nhatky">Nhật ký thao tác</a>
                            <form method="POST" action="index.php">
                                <?php token(); ?>
                                <button name="logout">Đăng xuất</button>
                            </form>
                        </div>
                    </details>
                <?php } else { ?>
                    <a class="btn" href="index.php?page=login">Đăng nhập</a>
                <?php } ?>
            </div>
        </nav>
        <div class="layout logged-in">
            <aside class="sidebar">
                <p class="sidebar-title">DANH MỤC CHỨC NĂNG</p>
                <a class="side-link <?php if ($page == 'trangchu') echo 'active'; ?>" href="index.php">Tổng quan</a>
                <?php foreach ($menuDuocPhep as $key => $m) { ?>
                    <a class="side-link <?php if ($key == $page) echo 'active'; ?>" href="?page=<?php echo esc($key); ?>">
                        <span><?php echo esc($m[1]); ?></span>
                    </a>
                <?php } ?>
            </aside>
            <main class="content">
                <?php
                if ($loi) {
                    tb($loi);
                }
                try {
                    switch ($page) {
                        case 'nhatky':
                            include("view/nhatky.php");
                            break;
                        case 'thongtincanhan':
                        case 'doimatkhau':
                            include("view/taikhoancanhan.php");
                            break;
                        case 'login':
                            include("view/login.php");
                            break;
                        case 'nguoidung':
                            include("view/nguoidung.php");
                            break;
                        case 'hoso':
                            include("view/xemhoso.php");
                            break;
                        case 'hoso_ts':
                            include("view/hoso_ts.php");
                            break;
                        case 'nguyenvong':
                            include("view/nguyenvong.php");
                            break;
                        case 'dieuchinh':
                            include("view/dieuchinhnguyenvong.php");
                            break;
                        case 'tracuu':
                            include("view/tracuu.php");
                            break;
                        case 'dangky':
                            include("view/dangkyphuckhao.php");
                            break;
                        case 'ketqua':
                            include("view/ketquaxettuyen.php");
                            break;
                        case 'kythi':
                            include("view/kythi.php");
                            break;
                        case 'truong':
                            include("view/truong.php");
                            break;
                        case 'chitieu':
                            include("view/xemchitieu.php");
                            break;
                        case 'diemthi':
                            include("view/diemthi.php");
                            break;
                        case 'congbo':
                            include("view/congbo.php");
                            break;
                        case 'rade':
                            include("view/rade.php");
                            break;
                        case 'thongke':
                            include("view/thongke.php");
                            break;
                        case 'phach':
                            include("view/phach.php");
                            break;
                        case 'nhapdiem':
                            include("view/nhapdiem.php");
                            break;
                        case 'diempk':
                            include("view/diempk.php");
                            break;
                        case 'coithi':
                            include("view/rade.php");
                            break;
                        case 'chamthi':
                            include("view/rade.php");
                            break;
                        case 'nhansu':
                            include("view/nhansu.php");
                            break;
                        case 'phuckhao':
                            include("view/xemphuckhao.php");
                            break;
                        case 'hdpk':
                            include("view/rade.php");
                            break;
                        default:
                            include("view/trangchu.php");
                    }
                } catch (Throwable $e) {
                    error_log($e->getMessage());
                    tb('Không thể xử lý yêu cầu. Vui lòng kiểm tra dữ liệu và kết nối MySQL.');
                }
                ?>
            </main>
        </div>
        <footer class="footer">HỆ THỐNG TUYỂN SINH LỚP 10 <span>|</span> HỖ TRỢ THÍ SINH</footer>
    <?php } ?>
</body>

</html>
