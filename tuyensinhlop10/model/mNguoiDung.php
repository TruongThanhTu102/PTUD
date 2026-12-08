<?php
include_once("ketnoi.php");
// UC02 – Xử lý dữ liệu của chức năng này.
class clsMNguoiDung
{
    public const TRANG_THAI = ['Hoạt động', 'Bị khóa', 'Ngừng hoạt động'];

    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky, $conn = null)
    {
        $p = new clsKetNoi();
        $c = $conn ?? $p->moketnoi();
        if (!$conn) {
            $c->begin_transaction();
        }
        try {
            $v = [];
            foreach ($data as $key => $value) if ($key !== 'pass' && is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'nguoidung':
                    if (($_SESSION['maVaiTro'] ?? '') !== 'ADMIN') {
                        throw new Exception('Bạn không có quyền quản lý tài khoản.');
                    }
                    $vaiTro = is_string($data['role'] ?? null) ? trim($data['role']) : '';
                    $target = null;
                    if (in_array($act, ['update', 'status', 'delete'], true)) {
                        $target = $c->query("SELECT maTaiKhoan,maVaiTro,maThiSinh,maNhanSu,maTruong FROM TaiKhoan WHERE maTaiKhoan=$id FOR UPDATE")->fetch_assoc();
                        if (!$target) {
                            throw new Exception('Tài khoản không tồn tại.');
                        }
                        if ($target['maTaiKhoan'] === $_SESSION['maTaiKhoan']) {
                            throw new Exception('Không thể thay đổi hoặc xóa tài khoản đang đăng nhập tại đây.');
                        }
                    }
                    // UC02: Cấp tài khoản cho các thí sinh chưa có tài khoản trong kỳ.
                    if ($act === 'batch') {
                        $pass = $data['pass'] ?? null;
                        if (!is_string($pass) || doDai($pass) < 8) {
                            throw new Exception('Mật khẩu ban đầu phải có ít nhất 8 ký tự.');
                        }
                        $kyChon = q($c, $data['ky']);
                        $sql = "SELECT h.maThiSinh,s.soThiSinh FROM HoSoTuyenSinh h
                                JOIN ThiSinh s ON s.maThiSinh=h.maThiSinh
                                LEFT JOIN TaiKhoan t ON t.maThiSinh=h.maThiSinh
                                WHERE h.maKyTuyenSinh=$kyChon AND h.trangThai<>'Đã hủy'
                                AND t.maTaiKhoan IS NULL
                                ORDER BY s.soThiSinh";
                        $ds = $c->query($sql);
                        $dem = 0;
                        while ($hs = mysqli_fetch_assoc($ds)) {
                            $ma = q($c, $hs['maThiSinh']);
                            $user = $this->kiemTraTenDangNhap($c, maThiSinhHienThi($hs['soThiSinh']));
                            [$maTK, $soTK] = maTuanTuTheoSo($c, 'TaiKhoan', 'maTaiKhoan', 'soTaiKhoan', 'TK');
                            $tk = q($c, $maTK);
                            $hash = q($c, password_hash($pass, PASSWORD_DEFAULT));
                            $gioTao = gioHeThongSQL($c);
                            $c->query("INSERT INTO TaiKhoan(maTaiKhoan,soTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh,ngayTao)
                                       VALUES($tk,$soTK,$user,$hash,'TS',$ma,$gioTao)");
                            nhatKy($c, 'Cấp tài khoản thí sinh', 'TaiKhoan', trim($tk, "'"));
                            $dem++;
                        }
                        if (!$dem) {
                            throw new Exception('Không có thí sinh cần cấp tài khoản.');
                        }
                    } elseif ($act === 'status') {
                        $c->query("UPDATE TaiKhoan SET trangThai=IF(trangThai='Hoạt động','Bị khóa','Hoạt động') WHERE maTaiKhoan=$id");
                    } elseif ($act === 'update') {
                        $this->capNhatTaiKhoan($c, $id, $target, $data, $v);
                    } elseif ($act === 'delete') {
                        $this->xoaTaiKhoan($c, $id, $target);
                    } elseif ($act === 'save') {
                        $pass = $data['pass'] ?? null;
                        if (!is_string($pass) || doDai($pass) < 8) {
                            throw new Exception('Mật khẩu ban đầu phải có ít nhất 8 ký tự.');
                        }
                        $role = $vaiTro === '' ? null : $c->query("SELECT maVaiTro FROM VaiTro WHERE maVaiTro={$v['role']} AND trangThai='Hoạt động'")->fetch_assoc();
                        if (!$role || $role['maVaiTro'] !== $vaiTro) {
                            throw new Exception('Chọn vai trò đang hoạt động.');
                        }
                        [$maTK, $soTK] = maTuanTuTheoSo($c, 'TaiKhoan', 'maTaiKhoan', 'soTaiKhoan', 'TK');
                        $id = q($c, $maTK);
                        $hash = q($c, password_hash($pass, PASSWORD_DEFAULT));
                        $owner = $v['owner'] ?? "''";
                        $school = $vaiTro === 'THPT' ? ($v['school'] ?? "''") : 'NULL';
                        if ($vaiTro === 'TS') {
                            $dieuKien = $this->dieuKienHoSoThiSinh($c, $ky);
                            $chu = $c->query("SELECT t.soThiSinh FROM ThiSinh t JOIN HoSoTuyenSinh h USING(maThiSinh)
                                             WHERE t.maThiSinh=$owner AND $dieuKien LIMIT 1 FOR UPDATE")->fetch_assoc();
                            if (!$chu) {
                                throw new Exception('Chọn thí sinh có hồ sơ tuyển sinh hợp lệ.');
                            }
                            $user = $this->kiemTraTenDangNhap($c, maThiSinhHienThi($chu['soThiSinh']));
                            $gioTao = gioHeThongSQL($c);
                            $c->query("INSERT INTO TaiKhoan(maTaiKhoan,soTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh,ngayTao)
                                       VALUES($id,$soTK,$user,$hash,'TS',$owner,$gioTao)");
                            break;
                        }
                        $sql = "SELECT n.maNhanSu FROM NhanSu n WHERE n.maNhanSu=$owner";
                        if ($ky !== '') $sql .= ' AND ' . dieuKienNhanSuTheoKy($c, $ky);
                        $chu = $c->query($sql . ' FOR UPDATE')->fetch_assoc();
                        if (!$chu) throw new Exception($ky === '' ? 'Chọn nhân sự phù hợp với vai trò.' : 'Chọn nhân sự thuộc kỳ tuyển sinh đã chọn.');
                        $user = $this->kiemTraTenDangNhap($c, $chu['maNhanSu']);
                        $gioTao = gioHeThongSQL($c);
                        $c->query("INSERT INTO TaiKhoan(maTaiKhoan,soTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu,maTruong,ngayTao)
                                   VALUES($id,$soTK,$user,$hash,{$v['role']},$owner,$school,$gioTao)");
                    } else {
                        throw new Exception('Thao tác không hợp lệ.');
                    }
                    break;
                default:
                    throw new Exception('Thao tác không hợp lệ.');
            }
            if ($act != 'batch') {
                nhatKy($c, 'Quản lý tài khoản - ' . $act, 'TaiKhoan', trim($id, "'"));
            }
            if (!$conn) {
                $c->commit();
            }
            return true;
        } catch (Throwable $e) {
            if (!$conn) {
                $c->rollback();
            }
            throw $e;
        } finally {
            if (!$conn) {
                $c->close();
            }
        }
    }

    private function kiemTraTenDangNhap($c, $ten)
    {
        if (!preg_match('/^[A-Za-z0-9_.-]{3,100}$/D', $ten)) {
            throw new Exception('Mã học sinh hoặc mã nhân sự phải có từ 3 đến 100 ký tự không dấu và không có khoảng trắng.');
        }
        $user = q($c, $ten);
        if ($c->query("SELECT maTaiKhoan FROM TaiKhoan WHERE tenDangNhap=$user OR tenDangNhapCu=$user LIMIT 1 FOR UPDATE")->num_rows) {
            throw new Exception('Tên đăng nhập ' . $ten . ' đã được sử dụng.');
        }
        return $user;
    }

    private function xoaTaiKhoan($c, $id, $target)
    {
        if ($c->query("SELECT id FROM NhatKyHeThong WHERE maTaiKhoan=$id LIMIT 1 FOR UPDATE")->num_rows ||
            $c->query("SELECT id FROM DotNhapExcel WHERE maTaiKhoan=$id LIMIT 1 FOR UPDATE")->num_rows) {
            throw new Exception('Không thể xóa tài khoản đã có nhật ký hoạt động hoặc đợt nhập dữ liệu.');
        }
        if ($target['maThiSinh'] !== null) {
            $owner = q($c, $target['maThiSinh']);
            $c->query("SELECT maThiSinh FROM ThiSinh WHERE maThiSinh=$owner FOR UPDATE");
            if ($c->query("SELECT maHoSo FROM HoSoTuyenSinh WHERE maThiSinh=$owner LIMIT 1 FOR UPDATE")->num_rows) {
                throw new Exception('Không thể xóa tài khoản vì thí sinh đã có hồ sơ tuyển sinh.');
            }
        } else {
            $owner = q($c, $target['maNhanSu']);
            $c->query("SELECT maNhanSu FROM NhanSu WHERE maNhanSu=$owner FOR UPDATE");
            if (nhanSuCoNghiepVu($c, $target['maNhanSu'])) {
                throw new Exception('Không thể xóa tài khoản vì nhân sự đã có phân công hoặc kết quả nghiệp vụ.');
            }
        }
        $c->query("DELETE FROM TaiKhoanQuyen WHERE maTaiKhoan=$id");
        $c->query("DELETE FROM TaiKhoan WHERE maTaiKhoan=$id");
    }

    private function capNhatTaiKhoan($c, $id, $target, $data, $v)
    {
        if (isset($data['role']) && $data['role'] !== $target['maVaiTro']) {
            throw new Exception('Vai trò được xác định khi cấp tài khoản.');
        }

        $school = 'NULL';
        if ($target['maVaiTro'] === 'THPT') {
            $maTruong = is_string($data['school'] ?? null) ? trim($data['school']) : $target['maTruong'];
            if (is_string($maTruong) && $maTruong !== '' && $maTruong === $target['maTruong']) {
                $school = q($c, $maTruong);
            } else {
                $school = $v['school'] ?? "''";
                if (!$c->query("SELECT maTruong FROM TruongTHPT WHERE maTruong=$school AND trangThai='Hoạt động'")->num_rows) {
                    throw new Exception('Chọn trường THPT đang hoạt động.');
                }
            }
        }
        $name = is_string($data['name'] ?? null) ? trim($data['name']) : '';
        $status = $data['status'] ?? '';
        $pass = $data['pass'] ?? '';
        if ($name === '' || doDai($name) > 100) {
            throw new Exception('Họ và tên phải có từ 1 đến 100 ký tự.');
        }
        if (!in_array($status, self::TRANG_THAI, true)) {
            throw new Exception('Trạng thái tài khoản không hợp lệ.');
        }
        if (!is_string($pass) || ($pass !== '' && doDai($pass) < 8)) {
            throw new Exception('Mật khẩu mới phải có ít nhất 8 ký tự.');
        }
        $matKhau = $pass === '' ? '' : ', matKhau=' . q($c, password_hash($pass, PASSWORD_DEFAULT));
        if ($target['maThiSinh'] !== null) {
            $owner = q($c, $target['maThiSinh']);
            $c->query("UPDATE ThiSinh SET hoTen={$v['name']} WHERE maThiSinh=$owner");
        } else {
            $owner = q($c, $target['maNhanSu']);
            $c->query("UPDATE NhanSu SET hoTen={$v['name']} WHERE maNhanSu=$owner");
        }

        $c->query("UPDATE TaiKhoan SET maTruong=$school,
                   trangThai={$v['status']}$matKhau WHERE maTaiKhoan=$id");
    }

    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllTK($ky = '', $loai = 'tatca')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT a.maTaiKhoan,a.soTaiKhoan,a.tenDangNhap,a.tenDangNhapCu,a.maVaiTro,a.maThiSinh,t.soThiSinh,a.maNhanSu,a.maTruong,a.trangThai,v.tenVaiTro,COALESCE(n.hoTen,t.hoTen) hoTen
                FROM TaiKhoan a JOIN VaiTro v ON v.maVaiTro=a.maVaiTro
                LEFT JOIN NhanSu n ON n.maNhanSu=a.maNhanSu
                LEFT JOIN ThiSinh t ON t.maThiSinh=a.maThiSinh';
        if ($loai === 'nhansu') {
            $sql .= ' WHERE a.maNhanSu IS NOT NULL AND ' . ($ky === '' ? "a.maVaiTro='ADMIN'" : dieuKienNhanSuTheoKy($con, $ky));
        } elseif ($ky !== '') {
            $k = q($con, $ky);
            $sql .= " WHERE EXISTS (
                        SELECT 1 FROM HoSoTuyenSinh h
                        WHERE h.maThiSinh=a.maThiSinh AND h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy'
                      )";
        }
        $sql .= ' ORDER BY a.soTaiKhoan';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectVaiTro()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = "SELECT maVaiTro, tenVaiTro
                FROM VaiTro
                WHERE trangThai='Hoạt động'";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectChuTaiKhoan($thiSinh = false, $ky = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        if ($thiSinh) {
            $dieuKien = $this->dieuKienHoSoThiSinh($con, $ky);
            $sql = "SELECT t.maThiSinh id,t.hoTen ten,t.soThiSinh
                    FROM ThiSinh t
                    WHERE EXISTS (
                        SELECT 1 FROM HoSoTuyenSinh h WHERE h.maThiSinh=t.maThiSinh AND $dieuKien
                    )
                    ORDER BY t.soThiSinh";
        } else {
            $sql = 'SELECT n.maNhanSu id, n.hoTen ten FROM NhanSu n';
            if ($ky !== '') $sql .= ' WHERE ' . dieuKienNhanSuTheoKy($con, $ky);
            $sql .= ' ORDER BY n.hoTen, n.maNhanSu';
        }
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }

    private function dieuKienHoSoThiSinh($con, $ky)
    {
        return "h.trangThai<>'Đã hủy'" . ($ky === '' ? '' : ' AND h.maKyTuyenSinh=' . q($con, $ky));
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectDSTaiKhoan()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT maTaiKhoan,tenDangNhap FROM TaiKhoan ORDER BY tenDangNhap';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectTruongTHPT()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = "SELECT *
                FROM TruongTHPT
                WHERE trangThai='Hoạt động'";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    public function selectTruongTHCS($maThiSinh, $ky = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();

        $ts = q($con, $maThiSinh);
        $sql = "SELECT t.tenTruong
                FROM HoSoTuyenSinh h
                JOIN TruongTHCS t ON h.maTruong = t.maTruong
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh = h.maKyTuyenSinh
                WHERE h.maThiSinh = $ts AND h.trangThai <> 'Đã hủy'";
        if ($ky !== '') {
            $sql .= ' AND h.maKyTuyenSinh=' . q($con, $ky);
        }
        $sql .= ' ORDER BY k.namTuyenSinh DESC, h.maHoSo DESC LIMIT 1';

        $r = $con->query($sql)->fetch_assoc();
        $p->dongketnoi($con);

        return $r['tenTruong'] ?? '';
    }
}
