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
// DEMO UC — Bảng này nối mã UC với vai trò và tên page. Tìm tên page trong switch bên dưới để mở View.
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

$nhomMenu = [
    'Hồ sơ và tài khoản' => ['nguoidung', 'hoso', 'nhansu', 'hoso_ts'],
    'Chuẩn bị tuyển sinh' => ['kythi', 'truong', 'chitieu', 'nguyenvong', 'dieuchinh'],
    'Tổ chức kỳ thi' => ['diemthi', 'rade', 'coithi', 'chamthi', 'phach', 'nhapdiem'],
    'Điểm thi và phúc khảo' => ['tracuu', 'dangky', 'hdpk', 'phuckhao', 'diempk'],
    'Xét tuyển và báo cáo' => ['congbo', 'ketqua', 'thongke'],
];

// Lọc cả giao diện lẫn đường dẫn truy cập, không chỉ ẩn nút trên giao diện.
$menuDuocPhep = array();
foreach ($menu as $key => $m) {
    if (($role === $m[2] || ($role === 'THPT' && $m[0] === 'UC16'))
        && in_array($m[0], $quyen, true)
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
if (isset($_POST['demo_time'])) {
    include_once 'controller/cDemoTime.php';
    try {
        $demo = new clsCDemoTime();
        $demo->save($role, $_POST);
        $query = http_build_query($_GET);
        header('Location: index.php' . ($query === '' ? '' : '?' . $query), true, 303);
        exit;
    } catch (Throwable $e) {
        $loi = $e->getMessage();
    }
}
$gioDemo = DongHoHeThong::gioDemo();
$coTheCaiDemo = $role === 'ADMIN' && DongHoHeThong::choPhepDemo();
?>
<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo esc($role ? ($menu[$page][1] ?? 'Tuyển sinh lớp 10') : 'Đăng nhập · Tuyển sinh lớp 10'); ?></title>
    <link rel="stylesheet" href="style.css?v=20261205-uc05-sua-theo-dong">
    <link rel="stylesheet" href="portal.css?v=18">
    <script src="portal.js?v=13" defer></script>
</head>

<body>
    <?php if (!$role) { ?>
        <?php if ($gioDemo) { ?>
            <header class="demo-clock-login">
                <span class="pill">Demo Time · <?php echo esc($gioDemo->format('H:i:s d/m/Y')); ?></span>
            </header>
        <?php } ?>
        <?php include("view/login.php"); ?>
    <?php } else { ?>
        <a class="skip-link" href="#noi-dung">Đến nội dung chính</a>
        <div class="portal-shell">
            <header class="portal-topbar">
                <div class="portal-topbar-start">
                    <button class="portal-menu-button secondary" type="button" aria-controls="portal-nav" aria-expanded="false">
                        <span class="portal-menu-icon" aria-hidden="true"></span> Menu
                    </button>
                    <a class="portal-mobile-brand" href="index.php">Tuyển sinh lớp 10</a>
                    <nav class="portal-breadcrumb" aria-label="Vị trí hiện tại">
                        <a href="index.php">Tổng quan</a>
                        <?php if ($page !== 'trangchu') { ?>
                            <span aria-hidden="true">/</span>
                            <span aria-current="page"><?php echo esc($menu[$page][1] ?? 'Tài khoản'); ?></span>
                        <?php } ?>
                    </nav>
                </div>
                <div class="portal-topbar-actions">
                <?php if ($coTheCaiDemo) { ?>
                    <details class="demo-clock">
                        <summary class="pill">
                            <?php echo $gioDemo ? 'Demo Time · ' . esc($gioDemo->format('H:i:s d/m/Y')) : 'Demo Time · Đang tắt'; ?>
                        </summary>
                        <form method="post" class="demo-clock-form">
                            <?php token(); ?>
                            <label>Ngày giờ giả lập
                                <input type="datetime-local" name="demo_datetime" step="1"
                                    value="<?php echo esc(DongHoHeThong::hienTai()->format('Y-m-d\TH:i:s')); ?>" required>
                            </label>
                            <div class="workflow-actions">
                                <button type="submit" name="demo_time" value="apply"><?php echo $gioDemo ? 'Áp dụng' : 'Bật và áp dụng'; ?></button>
                                <?php if ($gioDemo) { ?>
                                    <button type="submit" name="demo_time" value="off" class="secondary" formnovalidate>Về giờ thực tế</button>
                                <?php } ?>
                            </div>
                        </form>
                    </details>
                <?php } elseif ($gioDemo) { ?>
                    <span class="pill demo-clock-label">Demo Time · <?php echo esc($gioDemo->format('H:i:s d/m/Y')); ?></span>
                <?php } ?>
                <details class="user-dropdown portal-account">
                    <summary>
                        <span class="portal-avatar" aria-hidden="true"><img src="image/users.svg" alt=""></span>
                        <span class="portal-account-text"><strong><?php echo esc($hoTen); ?></strong><small><?php echo esc($tenVaiTro); ?></small></span>
                        <span class="portal-chevron" aria-hidden="true"></span>
                    </summary>
                    <div class="user-dropdown-menu">
                        <a href="?page=thongtincanhan">Thông tin cá nhân</a>
                        <a href="?page=doimatkhau">Đổi mật khẩu</a>
                        <a href="?page=nhatky">Nhật ký thao tác</a>
                        <form method="POST" action="index.php">
                            <?php token(); ?>
                            <button name="logout">Đăng xuất</button>
                        </form>
                    </div>
                </details>
                </div>
            </header>
            <aside id="portal-nav" class="portal-sidebar">
                <a class="portal-brand" href="index.php">
                    <span class="portal-brand-icon"><img src="image/school.svg" alt=""></span>
                    <span><strong>Tuyển sinh lớp 10</strong><small>TP. Hồ Chí Minh</small></span>
                </a>
                <nav aria-label="Danh mục chức năng">
                    <a class="side-link <?php if ($page === 'trangchu') echo 'active'; ?>" href="index.php"<?php if ($page === 'trangchu') echo ' aria-current="page"'; ?>>
                        <img src="image/chart.svg" alt=""> Tổng quan
                    </a>
                    <?php foreach ($nhomMenu as $nhom => $cacTrang) {
                        $nhomDuocPhep = array_intersect($cacTrang, array_keys($menuDuocPhep));
                        if (!$nhomDuocPhep) continue;
                    ?>
                        <div class="portal-nav-group">
                            <p><?php echo esc($nhom); ?></p>
                            <?php foreach ($nhomDuocPhep as $key) {
                                $m = $menuDuocPhep[$key]; ?>
                                <a class="side-link <?php if ($key === $page) echo 'active'; ?>" href="?page=<?php echo esc($key); ?>"<?php if ($key === $page) echo ' aria-current="page"'; ?>>
                                    <img src="image/<?php echo esc($m[3]); ?>.svg" alt=""> <span><?php echo esc($m[1]); ?></span>
                                </a>
                            <?php } ?>
                        </div>
                    <?php } ?>
                </nav>
            </aside>
            <main class="content portal-content" id="noi-dung" tabindex="-1">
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
                        case 'coithi':
                        case 'chamthi':
                        case 'hdpk':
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
                        case 'nhansu':
                            include("view/nhansu.php");
                            break;
                        case 'phuckhao':
                            include("view/xemphuckhao.php");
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
    <?php } ?>
</body>

</html>
