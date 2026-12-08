<?php
include_once("ketnoi.php");
// UC11 – Xử lý dữ liệu của chức năng này.
class clsMTruong
{
    public const LOAI = ['THCS', 'THPT'];
    public const TRANG_THAI = ['Hoạt động', 'Ngừng hoạt động'];

    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky, $conn = null)
    {
        $p = new clsKetNoi();
        $c = $conn ?? $p->moketnoi();
        if (!$conn) {
            $c->begin_transaction();
        }
        try {
            if ($page !== 'truong') {
                throw new Exception('Thao tác không hợp lệ.');
            }
            $act = $data['act'] ?? 'save';
            $values = array_map('trim', array_filter($data, 'is_string'));
            $ma = $values['id'] ?? '';
            if ($ma === '' || !preg_match('/^[A-Za-z0-9_-]{1,20}$/D', $ma)) {
                throw new Exception('Mã trường phải có từ 1 đến 20 ký tự gồm chữ không dấu, số, dấu gạch ngang hoặc gạch dưới.');
            }
            $k = q($c, $ky);
            if ($ky === '' || !$c->query("SELECT maKyTuyenSinh FROM KyTuyenSinh WHERE maKyTuyenSinh=$k FOR UPDATE")->num_rows) {
                throw new Exception('Chọn kỳ tuyển sinh trước khi quản lý danh mục trường.');
            }
            $sucChua = $data['capacity'] ?? '';
            $luuSucChua = $act !== 'delete' && $sucChua !== '';
            if ($luuSucChua && ($values['type'] ?? '') !== 'THPT') {
                throw new Exception('Chỉ trường THPT mới có khả năng tiếp nhận.');
            }
            $act = $this->luuDanhMuc($c, $act, $values, $ky);
            // Lưu trường và sức chứa cùng giao dịch để lỗi sức chứa không làm lưu dở thông tin trường.
            if ($luuSucChua) {
                $this->luuSucChua($c, $k, $ma, $sucChua);
            }
            nhatKy($c, $page . ' - ' . $act, 'NghiepVu', $ma);
            if (!$conn) {
                $c->commit();
            }
            return $act;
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

    private function luuSucChua($c, $k, $ma, $value)
    {
        $capacity = filter_var($value, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1, 'max_range' => 2147483647]]);
        if ($capacity === false) {
            throw new Exception('Khả năng tiếp nhận phải là số nguyên dương.');
        }
        $id = q($c, $ma);
        if (!$c->query("SELECT maTruong FROM TruongTHPT WHERE maTruong=$id AND trangThai='Hoạt động' FOR UPDATE")->num_rows) {
            throw new Exception('Chọn trường THPT đang hoạt động.');
        }
        if ($c->query("SELECT maChiTieu FROM ChiTieuTuyenSinh WHERE maKyTuyenSinh=$k AND maTruong=$id AND soLuongChiTieu>$capacity")->num_rows) {
            throw new Exception('Sức chứa nhỏ hơn chỉ tiêu.');
        }
        $c->query("INSERT INTO KhaNangTiepNhan(maKyTuyenSinh,maTruong,sucChua) VALUES($k,$id,$capacity)
                   ON DUPLICATE KEY UPDATE sucChua=VALUES(sucChua)");
    }

    private function luuDanhMuc($c, $act, $data, $ky)
    {
        $type = $data['type'] ?? '';
        if (!in_array($type, self::LOAI, true)) {
            throw new Exception('Loại trường phải là THCS hoặc THPT.');
        }
        if (!in_array($act, ['save', 'create', 'update', 'delete'], true)) {
            throw new Exception('Thao tác không hợp lệ.');
        }
        $k = q($c, $ky);
        $typeSql = q($c, $type);
        $id = q($c, $data['id']);
        $table = 'Truong' . $type;
        if ($act === 'delete') {
            if (!$c->query("SELECT t.maTruong FROM $table t WHERE t.maTruong=$id AND " . dieuKienTruongTheoKy($c, $type, $ky, 't') . ' FOR UPDATE')->num_rows) {
                throw new Exception('Trường không thuộc kỳ tuyển sinh đã chọn.');
            }
            if ($c->query("SELECT maKyTuyenSinh FROM TruongKyTuyenSinh WHERE loaiTruong=$typeSql AND maTruong=$id AND maKyTuyenSinh<>$k LIMIT 1 FOR UPDATE")->num_rows) {
                throw new Exception('Không thể xóa trường vì đã thuộc kỳ tuyển sinh khác.');
            }
            $c->query("DELETE FROM TruongKyTuyenSinh WHERE maKyTuyenSinh=$k AND loaiTruong=$typeSql AND maTruong=$id");
            $this->xoaTruong($c, $table, $id, 'xóa');
            return 'delete';
        }
        $name = $data['name'] ?? '';
        $address = $data['address'] ?? '';
        $phone = $data['phone'] ?? '';
        $email = $data['email'] ?? '';
        $status = $data['status'] ?? '';
        if ($name === '' || doDai($name) > 200 || $address === '' || doDai($address) > 255) {
            throw new Exception('Nhập tên trường (tối đa 200 ký tự) và địa chỉ (tối đa 255 ký tự).');
        }
        if (doDai($phone) > 15 || ($email !== '' && (doDai($email) > 254 || !filter_var($email, FILTER_VALIDATE_EMAIL)))) {
            throw new Exception('Kiểm tra điện thoại (tối đa 15 ký tự) và định dạng email.');
        }
        if ($status !== '' && !in_array($status, self::TRANG_THAI, true)) {
            throw new Exception('Trạng thái trường không hợp lệ.');
        }

        $truongCu = [];
        $thuocKy = [];
        foreach (self::LOAI as $loai) {
            $truongCu[$loai] = $c->query("SELECT trangThai FROM Truong$loai WHERE maTruong=$id FOR UPDATE")->fetch_assoc();
            $thuocKy[$loai] = (bool)$c->query("SELECT t.maTruong FROM Truong$loai t WHERE t.maTruong=$id AND " . dieuKienTruongTheoKy($c, $loai, $ky, 't') . ' FOR UPDATE')->num_rows;
        }
        $otherType = $type === 'THCS' ? 'THPT' : 'THCS';
        $source = $data['original_type'] ?? ($truongCu[$type] ? $type : $otherType);
        if (!in_array($source, self::LOAI, true)) {
            throw new Exception('Loại trường ban đầu không hợp lệ.');
        }
        if ($act === 'create' && $truongCu[$otherType]) {
            throw new Exception('Mã trường đã tồn tại trong danh mục trường ' . $otherType . '.');
        }
        if ($act === 'create' && $truongCu[$type] && $thuocKy[$type]) {
            throw new Exception('Mã trường đã tồn tại trong kỳ tuyển sinh này. Chọn Sửa hoặc dùng thao tác Cập nhật trong file.');
        }
        if ($act === 'update' && (!$truongCu[$source] || !$thuocKy[$source])) {
            throw new Exception('Không tìm thấy trường cần cập nhật trong kỳ tuyển sinh đã chọn.');
        }
        $move = $truongCu[$source] && $source !== $type;
        if ($move && $truongCu[$type]) {
            throw new Exception('Mã trường đã tồn tại trong loại trường đích.');
        }
        $sourceSql = q($c, $source);
        if ($move && $c->query("SELECT maKyTuyenSinh FROM TruongKyTuyenSinh WHERE loaiTruong=$sourceSql AND maTruong=$id AND maKyTuyenSinh<>$k LIMIT 1 FOR UPDATE")->num_rows) {
            throw new Exception('Không thể đổi loại trường vì đã thuộc kỳ tuyển sinh khác.');
        }

        $status = $status === '' ? ($truongCu[$source]['trangThai'] ?? 'Hoạt động') : $status;
        [$n, $a, $p, $e, $s] = array_map(fn($value) => q($c, $value), [$name, $address, $phone, $email, $status]);
        if ($truongCu[$type]) {
            $c->query("UPDATE $table SET tenTruong=$n,diaChi=$a,soDienThoai=$p,email=$e,trangThai=$s WHERE maTruong=$id");
            $c->query("INSERT IGNORE INTO TruongKyTuyenSinh(maKyTuyenSinh,loaiTruong,maTruong) VALUES($k,$typeSql,$id)");
            return $act === 'create' ? 'create' : 'update';
        }
        $c->query("INSERT INTO $table(maTruong,tenTruong,diaChi,soDienThoai,email,trangThai) VALUES($id,$n,$a,$p,$e,$s)");
        $c->query("INSERT IGNORE INTO TruongKyTuyenSinh(maKyTuyenSinh,loaiTruong,maTruong) VALUES($k,$typeSql,$id)");
        if ($move) {
            $c->query("DELETE FROM TruongKyTuyenSinh WHERE maKyTuyenSinh=$k AND loaiTruong=$sourceSql AND maTruong=$id");
            $this->xoaTruong($c, 'Truong' . $source, $id, 'đổi loại');
            return 'update';
        }
        return 'create';
    }

    private function xoaTruong($c, $table, $id, $thaoTac)
    {
        try {
            $c->query("DELETE FROM $table WHERE maTruong=$id");
        } catch (mysqli_sql_exception $e) {
            if ($e->getCode() === 1451) {
                throw new Exception("Không thể $thaoTac trường vì đã có hồ sơ, chỉ tiêu, tài khoản hoặc dữ liệu nghiệp vụ tham chiếu.", 0, $e);
            }
            throw $e;
        }
        if (!$c->affected_rows) {
            throw new Exception('Không tìm thấy trường trong danh mục đã chọn.');
        }
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectID($ma, $loaiTruong, $ky = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $edit = q($con, $ma);
        $loai = $loaiTruong === 'THCS' ? 'THCS' : 'THPT';
        if ($loai === 'THCS') {
            $sql = "SELECT t.* FROM TruongTHCS t WHERE t.maTruong=$edit";
        } else {
            $k = q($con, $ky);
            $sql = "SELECT t.*,s.sucChua FROM TruongTHPT t
                    LEFT JOIN KhaNangTiepNhan s ON s.maTruong=t.maTruong AND s.maKyTuyenSinh=$k
                    WHERE t.maTruong=$edit";
        }
        if ($ky !== '') {
            $sql .= ' AND ' . dieuKienTruongTheoKy($con, $loai, $ky, 't');
        }
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllTruong($loaiTruong, $tuKhoa = '', $ky = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $type = $loaiTruong === 'THCS' ? 'THCS' : 'THPT';
        $table = 'Truong' . $type;
        if ($ky === '') {
            $sql = "SELECT t.* FROM $table t WHERE 1=0";
        } else {
            $sql = "SELECT t.* FROM $table t WHERE " . dieuKienTruongTheoKy($con, $type, $ky, 't');
            if ($tuKhoa !== '') {
                $keyword = q($con, '%' . strtr($tuKhoa, ['!' => '!!', '%' => '!%', '_' => '!_']) . '%');
                $sql .= " AND (t.maTruong LIKE $keyword ESCAPE '!' OR t.tenTruong LIKE $keyword ESCAPE '!')";
            }
            $sql .= ' ORDER BY t.tenTruong, t.maTruong';
        }
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
