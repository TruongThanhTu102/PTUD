<?php
include_once __DIR__ . '/mDocExcel.php';
include_once("ketnoi.php");
class clsMHS
{
    // Đọc file CSV và kiểm tra đúng mẫu trước khi trả mảng dữ liệu.
    public function docCSV($file)
    {
        if (!isset($file['error']) || $file['error'] != 0 || $file['size'] > 3000000) {
            throw new Exception('File không hợp lệ. Vui lòng chọn lại.');
        }
        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        if ($ext === 'xlsx') {
            return docXlsxTheoMau($file, array('HoTen', 'CCCD', 'NgaySinh', 'GioiTinh', 'MaTruong', 'DuDieuKien'));
        }
        if ($ext != 'csv') {
            throw new Exception('Chỉ nhận file Excel .xlsx hoặc CSV. Vui lòng chọn lại.');
        }
        $f = fopen($file['tmp_name'], 'r');
        if (!$f) {
            throw new Exception('Không thể đọc file.');
        }
        $header = fgetcsv($f, 0, ',', '"', '');
        $mau = array('HoTen', 'CCCD', 'NgaySinh', 'GioiTinh', 'MaTruong', 'DuDieuKien');
        if ($header) {
            $header[0] = str_replace("\xEF\xBB\xBF", '', $header[0]);
        }
        if ($header != $mau) {
            fclose($f);
            throw new Exception('File không đúng cấu trúc mẫu.');
        }
        $rows = array();
        while (($r = fgetcsv($f, 0, ',', '"', '')) !== false) {
            $dong = array();
            foreach ($r as $x) {
                $dong[] = trim((string)$x);
            }
            $rows[] = $dong;
            if (count($rows) > 1000) {
                fclose($f);
                throw new Exception('File vượt quá 1000 dòng.');
            }
        }
        fclose($f);
        if (count($rows) == 0) {
            throw new Exception('File không có dữ liệu.');
        }
        return $rows;
    }

    // Lấy hồ sơ theo kỳ; tìm kiếm theo từ khóa, trường hoặc mã hồ sơ.
    public function selectAllHS($ky, $ten = '', $truong = '', $id = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $ky);
        $t = q($con, '%' . $ten . '%');
        $tr = q($con, $truong);
        $i = q($con, $id);
        // Lấy thông tin hồ sơ và lần hủy gần nhất (nếu có).
        $sql = "SELECT h.*, t.soThiSinh, t.hoTen, t.CCCD, t.ngaySinh, t.gioiTinh,
                       t.soDienThoai, t.email, t.diaChi, s.tenTruong,
                       n.duLieuMoi AS lyDoHuy, n.maTaiKhoan AS nguoiHuy,
                       n.ngayTao AS ngayHuy
                FROM HoSoTuyenSinh h
                JOIN ThiSinh t ON h.maThiSinh = t.maThiSinh
                JOIN TruongTHCS s ON s.maTruong = h.maTruong
                LEFT JOIN NhatKyHeThong n ON n.id = (
                    SELECT MAX(id) FROM NhatKyHeThong
                    WHERE tenBang = 'HoSoTuyenSinh'
                      AND maBanGhi = h.maHoSo AND hanhDong = 'Hủy hồ sơ'
                )
                WHERE h.maKyTuyenSinh = $k";

        // Chỉ thêm điều kiện tìm kiếm nếu người dùng có nhập.
        if ($ten != '') {
            $sql .= " AND (t.hoTen LIKE $t OR t.CCCD LIKE $t
                         OR t.maThiSinh LIKE $t OR h.maHoSo LIKE $t
                         OR CONCAT('TS', LPAD(t.soThiSinh, GREATEST(3, CHAR_LENGTH(t.soThiSinh)), '0')) LIKE $t
                         OR CONCAT('HS', LPAD(h.soHoSo, GREATEST(3, CHAR_LENGTH(h.soHoSo)), '0')) LIKE $t)";
        }
        if ($truong != '') {
            $sql .= " AND h.maTruong = $tr";
        }
        if ($id != '') {
            $sql .= " AND h.maHoSo = $i";
        }
        $sql .= " ORDER BY h.ngayLap DESC, h.soHoSo DESC";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Kiểm tra điều kiện rồi cập nhật dữ liệu; transaction giữ dữ liệu cũ nếu lỗi.
    public function mupdate($ky, $id, $data, $xoa = false)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $i = q($con, $id);
        $k = q($con, $ky);
        // Transaction: nếu một thao tác lỗi thì không lưu thay đổi dở dang.
        $con->begin_transaction();
        try {
            // Khóa hồ sơ trong lúc sửa hoặc xóa để tránh cập nhật đồng thời.
            $sql = "SELECT * FROM HoSoTuyenSinh
                    WHERE maHoSo=$i AND maKyTuyenSinh=$k FOR UPDATE";
            $ketQua = $con->query($sql);
            $h = $ketQua->fetch_assoc();
            // Hồ sơ đã hủy chỉ được xem, không được sửa hoặc hủy lại.
            if (!$h || $h['trangThai'] === 'Đã hủy') {
                throw new Exception('Hồ sơ không tồn tại hoặc đã hủy.');
            }
            if ($xoa) {
                $lyDo = trim($data['lyDoHuy'] ?? '');
                if ($lyDo == '' || doDai($lyDo) > 255) {
                    throw new Exception('Vui lòng nhập lý do xóa hợp lệ.');
                }
                if ($con->query("SELECT maNguyenVong FROM NguyenVong WHERE maHoSo=$i LIMIT 1 FOR UPDATE")->num_rows) {
                    throw new Exception('Không thể xóa hồ sơ đã phát sinh nguyện vọng.');
                }
                if ($h['maPhongThi'] || $h['soBaoDanh'] || $h['daDuThi'] ||
                    $con->query("SELECT maBaiThi FROM BaiThi WHERE maHoSo=$i LIMIT 1 FOR UPDATE")->num_rows) {
                    throw new Exception('Không thể xóa hồ sơ đã có thông tin dự thi.');
                }
                $ts = q($con, $h['maThiSinh']);
                $con->query("SELECT maThiSinh FROM ThiSinh WHERE maThiSinh=$ts FOR UPDATE");
                if ($con->query("SELECT maTaiKhoan FROM TaiKhoan WHERE maThiSinh=$ts LIMIT 1 FOR UPDATE")->num_rows &&
                    !$con->query("SELECT maHoSo FROM HoSoTuyenSinh WHERE maThiSinh=$ts AND maHoSo<>$i AND trangThai<>'Đã hủy' LIMIT 1 FOR UPDATE")->num_rows) {
                    throw new Exception('Không thể xóa hồ sơ duy nhất của thí sinh đã có tài khoản.');
                }
                $con->query("DELETE FROM HoSoTuyenSinh WHERE maHoSo=$i");
            } else {
                // Chỉ cập nhật các trường có trong giao diện mẫu. CCCD không được sửa.
                $ten = trim($data['hoTen'] ?? '');
                $ngay = trim($data['ngaySinh'] ?? '');
                $gt = $data['gioiTinh'] ?? '';
                $sdt = trim($data['soDienThoai'] ?? '');
                $email = trim($data['email'] ?? '');
                $diaChi = trim($data['diaChi'] ?? '');
                if ($ten == '' || doDai($ten) > 100) {
                    throw new Exception('Họ tên không hợp lệ.');
                }
                $loi = $this->kiemTraNgaySinh($ngay);
                if ($loi != '') {
                    throw new Exception($loi);
                }
                if ($gt !== '0' && $gt !== '1' && $gt !== '2') {
                    throw new Exception('Giới tính không hợp lệ.');
                }
                if ($sdt != '' && (strlen($sdt) != 10 || !ctype_digit($sdt) || $sdt[0] != '0')) {
                    throw new Exception('Số điện thoại phải có 10 chữ số, bắt đầu bằng 0.');
                }
                if ($email != '' && (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 254)) {
                    throw new Exception('Email không hợp lệ.');
                }
                if (doDai($diaChi) > 255) {
                    throw new Exception('Địa chỉ quá dài.');
                }
                $maTruong = $data['maTruong'] ?? $h['maTruong'];
                if (!is_string($maTruong) || trim($maTruong) === '') {
                    throw new Exception('Vui lòng chọn trường THCS.');
                }
                $maTruong = trim($maTruong);
                if ($maTruong !== $h['maTruong']) {
                    $truong = q($con, $maTruong);
                    if (!$con->query("SELECT maTruong FROM TruongTHCS WHERE maTruong=$truong AND trangThai='Hoạt động' FOR UPDATE")->num_rows) {
                        throw new Exception('Vui lòng chọn trường THCS đang hoạt động.');
                    }
                    $con->query("UPDATE HoSoTuyenSinh SET maTruong=$truong WHERE maHoSo=$i");
                }
                $ten = q($con, $ten);
                $ngay = q($con, $ngay);
                $sdt = q($con, $sdt);
                $email = q($con, $email);
                $diaChi = q($con, $diaChi);
                $ts = q($con, $h['maThiSinh']);
                $sql = "UPDATE ThiSinh SET hoTen=$ten, ngaySinh=$ngay, gioiTinh=$gt,
                        soDienThoai=$sdt, email=$email, diaChi=$diaChi WHERE maThiSinh=$ts";
                $con->query($sql);
            }
            if ($xoa) {
                nhatKy($con, 'Xóa hồ sơ', 'HoSoTuyenSinh', maHoSoHienThi($h['soHoSo']));
                $log = $con->insert_id;
                $lyDo = q($con, $lyDo);
                $con->query("UPDATE NhatKyHeThong SET duLieuMoi=$lyDo WHERE id=$log");
            } else {
                nhatKy($con, 'Cập nhật hồ sơ', 'HoSoTuyenSinh', $id);
            }
            $con->commit();
            return true;
        } catch (Throwable $e) {
            $con->rollback();
            throw $e;
        } finally {
            $p->dongketnoi($con);
        }
    }
    // Kiểm tra ngày sinh, dùng chung khi nhập file và sửa hồ sơ.
    public function kiemTraNgaySinh($ngay)
    {
        if ($ngay == '') {
            return 'Thiếu ngày sinh';
        }
        // Tách chuỗi ngày sinh thành năm, tháng và ngày.
        $phan = explode('-', $ngay);
        if (count($phan) != 3) {
            return 'Ngày sinh sai định dạng YYYY-MM-DD';
        }
        if (strlen($phan[0]) != 4 || strlen($phan[1]) != 2 || strlen($phan[2]) != 2) {
            return 'Ngày sinh sai định dạng YYYY-MM-DD';
        }
        if (!ctype_digit($phan[0]) || !ctype_digit($phan[1]) || !ctype_digit($phan[2])) {
            return 'Ngày sinh sai định dạng YYYY-MM-DD';
        }
        $nam = (int)$phan[0];
        $thang = (int)$phan[1];
        $ngaySinh = (int)$phan[2];
        if (!checkdate($thang, $ngaySinh, $nam)) {
            return 'Ngày sinh không tồn tại';
        }
        if ($ngay >= date('Y-m-d')) {
            return 'Ngày sinh phải trước ngày hiện tại';
        }
        return '';
    }

    // Kiểm tra một dòng học sinh, trả nguyên nhân lỗi hoặc Hợp lệ.
    public function kiemTraDong($con, $ky, $r)
    {
        if (count($r) !== 6) {
            return 'Thiếu hoặc thừa cột';
        }
        $ten = $r[0];
        $cccd = $r[1];
        $ngay = $r[2];
        $gt = $r[3];
        $tr = $r[4];
        $dk = $r[5];
        // Kiểm tra riêng từng trường để thông báo đúng nguyên nhân.
        if ($ten === '') {
            return 'Thiếu họ tên';
        }
        if (strlen($cccd) != 12 || !ctype_digit($cccd)) {
            return 'CCCD không hợp lệ';
        }
        if ($gt !== '0' && $gt !== '1' && $gt !== '2') {
            return 'Giới tính không hợp lệ';
        }
        if ($dk !== 'Có') {
            return 'Học sinh không đủ điều kiện tuyển sinh';
        }
        $loi = $this->kiemTraNgaySinh($ngay);
        if ($loi != '') {
            return $loi;
        }
        if (doDai($ten) > 100) {
            return 'Họ tên quá dài';
        }
        $t = q($con, $tr);
        $c = q($con, $cccd);
        // Kiểm tra trường có tồn tại và đang hoạt động.
        $sql = "SELECT maTruong FROM TruongTHCS WHERE maTruong=$t AND trangThai='Hoạt động'";
        $ketQua = $con->query($sql);
        if ($ketQua->num_rows == 0) {
            return 'Trường THCS không hợp lệ';
        }
        // Mỗi học sinh chỉ có một hồ sơ trong một kỳ.
        if ($ky !== '') {
            $k = q($con, $ky);
            $sql = "SELECT h.maHoSo FROM HoSoTuyenSinh h
                    JOIN ThiSinh s ON s.maThiSinh=h.maThiSinh
                    WHERE s.CCCD=$c AND h.maKyTuyenSinh=$k";
            if ($con->query($sql)->num_rows > 0) {
                return 'Đã có hồ sơ';
            }
        }
        // Nếu đã có thí sinh ở kỳ khác, thông tin cá nhân phải khớp.
        $sql = "SELECT hoTen,ngaySinh,gioiTinh FROM ThiSinh WHERE CCCD=$c";
        $ketQua = $con->query($sql);
        $ts = $ketQua->fetch_assoc();
        if ($ts && ($ts['hoTen'] != $ten || $ts['ngaySinh'] != $ngay || $ts['gioiTinh'] != $gt)) {
            return 'Thông tin thí sinh không khớp hồ sơ cũ';
        }
        return 'Hợp lệ';
    }
    // Duyệt danh sách để xem trước, chưa ghi dữ liệu thật.
    public function preview($ky, $rows)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $seen = array();
        $out = array();
        foreach ($rows as $r) {
            $s = $this->kiemTraDong($con, $ky, $r);
            if ($s === 'Hợp lệ' && isset($seen[$r[1]])) {
                $s = 'Trùng trong file';
            }
            if ($s === 'Hợp lệ') {
                $seen[$r[1]] = true;
            }
            $out[] = $s;
        }
        $p->dongketnoi($con);
        return $out;
    }
    // Tạo hồ sơ từng học sinh; lỗi một dòng không làm mất các dòng đã lưu.
    public function insertHS($ky, $rows, $file)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $ky);
        $f = q($con, $file);
        $a = q($con, $_SESSION['maTaiKhoan']);
        $n = count($rows);
        $con->query("INSERT INTO DotNhapExcel(maKyTuyenSinh,maTaiKhoan,loaiNhap,tenFile,tongDong) VALUES($k,$a,'Hồ sơ',$f,$n)");
        $dot = $con->insert_id;
        $ok = 0;
        $errors = array();
        foreach ($rows as $idx => $r) {
            $con->begin_transaction();
            try {
                $s = $this->kiemTraDong($con, $ky, $r);
                if ($s !== 'Hợp lệ') {
                    throw new Exception($s);
                }
                $ten = $r[0];
                $cccd = $r[1];
                $ngay = $r[2];
                $gt = $r[3];
                $tr = $r[4];
                $c = q($con, $cccd);
                $t = q($con, $ten);
                $d = q($con, $ngay);
                $tr = q($con, $tr);
                $gt = (int)$gt;
                $sql = "SELECT maThiSinh, hoTen, ngaySinh, gioiTinh
                        FROM ThiSinh WHERE CCCD=$c FOR UPDATE";
                $ketQua = $con->query($sql);
                $ts = $ketQua->fetch_assoc();
                if ($ts) {
                    if ($ts['hoTen'] !== $ten || $ts['ngaySinh'] !== $ngay || (int)$ts['gioiTinh'] !== $gt) {
                        throw new Exception('Thông tin thí sinh không khớp hồ sơ cũ');
                    }
                    $id = q($con, $ts['maThiSinh']);
                } else {
                    $id = q($con, maMoi('TS'));
                    $con->query("INSERT INTO ThiSinh(maThiSinh,hoTen,CCCD,ngaySinh,gioiTinh) VALUES($id,$t,$c,$d,$gt)");
                }
                $hs = maMoi('HS');
                $h = q($con, $hs);
                $con->query("INSERT INTO HoSoTuyenSinh(maHoSo,maThiSinh,maKyTuyenSinh,maTruong,trangThai) VALUES($h,$id,$k,$tr,'Đã lập')");
                nhatKy($con, 'Tạo hồ sơ', 'HoSoTuyenSinh', $hs);
                $con->commit();
                $ok++;
            } catch (Throwable $e) {
                $con->rollback();
                $line = $idx + 2;
                $msg = $e->getMessage();
                if ($e instanceof mysqli_sql_exception) {
                    $msg = 'Không thể lưu dòng dữ liệu';
                }
                $errors[] = "Dòng $line: $msg";
                $m = q($con, $msg);
                $con->query("INSERT INTO LoiNhapExcel(maDotNhap,soDong,noiDungLoi) VALUES($dot,$line,$m)");
            }
        }
        $con->query("UPDATE DotNhapExcel SET soDongThanhCong=$ok WHERE id=$dot");
        $p->dongketnoi($con);
        return array($ok, $errors);
    }
    // Lấy danh mục trường THCS cho ô lọc.
    public function selectTruongTHCS()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = "SELECT * FROM TruongTHCS ORDER BY tenTruong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
