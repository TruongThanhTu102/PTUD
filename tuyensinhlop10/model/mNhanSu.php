<?php
include_once("ketnoi.php");
// UC22 – Xử lý dữ liệu của chức năng này.
class clsMNhanSu
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky, $conn = null)
    {
        $p = new clsKetNoi();
        $c = $conn ?? $p->moketnoi();
        if (!$conn) {
            $c->begin_transaction();
        }
        try {
            $k = q($c, $ky);
            $v = [];
            foreach ($data as $key => $value) if (is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'nhansu':
                    if ($ky === '' || !$c->query("SELECT maKyTuyenSinh FROM KyTuyenSinh WHERE maKyTuyenSinh=$k FOR UPDATE")->num_rows) {
                        throw new Exception('Chọn kỳ tuyển sinh trước khi quản lý nhân sự.');
                    }
                    if (in_array($act, ['update', 'delete'], true) &&
                        !$c->query("SELECT n.maNhanSu FROM NhanSu n WHERE n.maNhanSu=$id AND " . dieuKienNhanSuTheoKy($c, $ky) . ' FOR UPDATE')->num_rows) {
                        throw new Exception('Nhân sự không thuộc kỳ tuyển sinh đã chọn.');
                    }
                    if ($act === 'delete') {
                        if ($c->query("SELECT maTaiKhoan FROM TaiKhoan WHERE maNhanSu=$id LIMIT 1 FOR UPDATE")->num_rows ||
                            nhanSuCoNghiepVu($c, trim($data['id'])) ||
                            $c->query("SELECT maKyTuyenSinh FROM NhanSuKyTuyenSinh WHERE maNhanSu=$id AND maKyTuyenSinh<>$k LIMIT 1 FOR UPDATE")->num_rows) {
                            throw new Exception('Không thể xóa nhân sự đã có tài khoản, dữ liệu nghiệp vụ hoặc thuộc kỳ tuyển sinh khác.');
                        }
                        $c->query("DELETE FROM NhanSuKyTuyenSinh WHERE maNhanSu=$id AND maKyTuyenSinh=$k");
                        $c->query("DELETE FROM NhanSu WHERE maNhanSu=$id");
                        break;
                    }
                    if (!in_array($act, ['save', 'update'], true)) {
                        throw new Exception('Thao tác không hợp lệ.');
                    }
                    if (!trim($data['id'] ?? '') || !trim($data['name'] ?? '')) {
                        throw new Exception('Thiếu mã hoặc họ tên.');
                    }
                    $cccd = trim($data['cccd']) === '' ? 'NULL' : $v['cccd'];
                    if ($cccd !== 'NULL' && !preg_match('/^\d{12}$/', $data['cccd'])) {
                        throw new Exception('CCCD không hợp lệ.');
                    }
                    if ($cccd !== 'NULL' && $c->query("SELECT maNhanSu FROM NhanSu WHERE CCCD=$cccd AND maNhanSu<>$id")->num_rows) {
                        throw new Exception('CCCD đã tồn tại.');
                    }
                    if ($act === 'update') {
                        $c->query("UPDATE NhanSu SET hoTen={$v['name']},maDonVi={$v['unit']},maChuyenMon={$v['major']},maChucVu={$v['job']},
                                   CCCD=$cccd,soDienThoai={$v['phone']},email={$v['email']},trangThaiHoatDong={$v['status']}
                                   WHERE maNhanSu=$id");
                        break;
                    }
                    if ($c->query("SELECT maNhanSu FROM NhanSu WHERE maNhanSu=$id")->num_rows) {
                        throw new Exception('Mã nhân sự đã tồn tại.');
                    }
                    $c->query("INSERT INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon,maChucVu,CCCD,soDienThoai,email,trangThaiHoatDong)
                               VALUES($id,{$v['name']},{$v['unit']},{$v['major']},{$v['job']},$cccd,{$v['phone']},{$v['email']},{$v['status']})");
                    $c->query("INSERT INTO NhanSuKyTuyenSinh(maKyTuyenSinh,maNhanSu) VALUES($k,$id)");
                    break;
                default:
                    throw new Exception('Thao tác không hợp lệ.');
            }
            nhatKy($c, $page . ' - ' . $act, 'NghiepVu', $data['id'] ?? $ky);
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

    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllNS($ky = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT n.* FROM NhanSu n';
        if ($ky === '') {
            $sql .= " WHERE EXISTS (
                        SELECT 1 FROM TaiKhoan a
                        WHERE a.maNhanSu=n.maNhanSu AND a.maVaiTro='ADMIN'
                      )";
        } else {
            $sql .= ' WHERE ' . dieuKienNhanSuTheoKy($con, $ky);
        }
        $sql .= ' ORDER BY n.hoTen';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectID($ma, $ky = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $edit = q($con, $ma);
        $sql = "SELECT n.* FROM NhanSu n WHERE n.maNhanSu=$edit";
        if ($ky !== '') {
            $sql .= ' AND ' . dieuKienNhanSuTheoKy($con, $ky);
        }
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectDonVi()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT * FROM DonViCongTac';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectChuyenMon()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT * FROM ChuyenMon';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectChucVu()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT * FROM ChucVu';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectDSNhanSu()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT * FROM NhanSu';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
