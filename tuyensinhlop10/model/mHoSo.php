<?php
require_once __DIR__ . '/mDocExcel.php';
require_once __DIR__ . '/ketnoi.php';

class CCCDTrungException extends Exception
{
}

// UC03: kiểm tra dữ liệu và lưu hồ sơ theo kỳ tuyển sinh.
class clsMHS
{
    // Các cột bắt buộc trong file Excel mẫu của UC03.
    private const COT_TEP_HO_SO = ['HoTen', 'CCCD', 'NgaySinh', 'GioiTinh', 'MaTruong', 'DuDieuKien'];

    public function docTepHoSo($tep)
    {
        if (!isset($tep['error']) || $tep['error'] !== UPLOAD_ERR_OK || $tep['size'] > 3000000) {
            throw new Exception('File không hợp lệ. Vui lòng chọn lại.');
        }
        $dinhDang = strtolower(pathinfo($tep['name'], PATHINFO_EXTENSION));
        if ($dinhDang !== 'xlsx') {
            throw new Exception('Chỉ nhận file Excel .xlsx. Vui lòng chọn lại.');
        }
        $rows = docXlsxTheoMau($tep, self::COT_TEP_HO_SO);
        foreach ($rows as $i => $dong) {
            $gioiTinh = preg_replace('/\A[\s\p{Z}]+|[\s\p{Z}]+\z/u', '', $dong[3]) ?? $dong[3];
            // Chuẩn hóa riêng cột giới tính trước khi lưu danh sách xem trước vào session.
            $chuThuong = strtolower(strtr($gioiTinh, ['Ữ' => 'ữ', 'Á' => 'á']));
            $rows[$i][3] = match ($chuThuong) {
                'nam' => '1',
                'nữ' => '0',
                'khác' => '2',
                default => $gioiTinh,
            };
        }
        return $rows;
    }

    // Lấy hồ sơ theo kỳ; tìm kiếm theo từ khóa, trường hoặc mã hồ sơ.
    // DEMO UC03 — Tra cứu theo kỳ, mã hồ sơ, mã thí sinh, tên, CCCD hoặc trường THCS.
    public function layDanhSachHoSo($ky, $ten = '', $truong = '', $id = '')
    {
        $ketNoi = new clsKetNoi();
        $db = $ketNoi->moketnoi();
        $k = q($db, $ky);
        $ten = trim($ten);
        $tr = q($db, $truong);
        $i = q($db, $id);
        // Lấy thông tin hồ sơ và lần hủy gần nhất (nếu có).
        $sql = "SELECT h.*, t.soThiSinh, t.hoTen, t.CCCD, t.ngaySinh, t.gioiTinh,
                       t.soDienThoai, t.email, t.diaChi, s.tenTruong,
                       n.duLieuMoi AS lyDoHuy, n.maTaiKhoan AS nguoiHuy,
                       CASE WHEN n.duLieuCu LIKE 'Demo Time: %' THEN SUBSTRING(n.duLieuCu, 12)
                            ELSE n.ngayTao END AS ngayHuy,
                       EXISTS(SELECT 1 FROM NguyenVong v WHERE v.maHoSo=h.maHoSo) AS daCoNguyenVong
                FROM HoSoTuyenSinh h
                JOIN ThiSinh t ON h.maThiSinh = t.maThiSinh
                JOIN TruongTHCS s ON s.maTruong = h.maTruong
                LEFT JOIN NhatKyHeThong n ON n.id = (
                    SELECT MAX(id) FROM NhatKyHeThong
                    WHERE tenBang = 'HoSoTuyenSinh'
                      AND maBanGhi = h.maHoSo AND hanhDong = 'Hủy hồ sơ'
                )
                WHERE h.maKyTuyenSinh = $k";

        // Tra mã hiển thị trong đúng cột để tránh trùng với mã nội bộ của hồ sơ khác.
        if (preg_match('/^(HS|TS)([0-9]+)$/i', $ten, $maTimKiem)) {
            $so = ltrim($maTimKiem[2], '0');
            if (strtoupper($maTimKiem[1]) === 'HS') {
                $maHienThi = q($db, maHoSoHienThi($so));
                $sql .= " AND CONCAT('HS', LPAD(h.soHoSo, GREATEST(3, CHAR_LENGTH(h.soHoSo)), '0')) = $maHienThi";
            } else {
                $maHienThi = q($db, maThiSinhHienThi($so));
                $sql .= " AND CONCAT('TS', LPAD(t.soThiSinh, GREATEST(3, CHAR_LENGTH(t.soThiSinh)), '0')) = $maHienThi";
            }
        } elseif ($ten !== '') {
            $t = q($db, '%' . $ten . '%');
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
        $re = $db->query($sql);
        $ketNoi->dongketnoi($db);
        return $re;
    }
    // Kiểm tra điều kiện rồi cập nhật dữ liệu; transaction giữ dữ liệu cũ nếu lỗi.
    public function luuThayDoiHoSo($ky, $id, $data, $huy = false)
    {
        $ketNoi = new clsKetNoi();
        $db = $ketNoi->moketnoi();
        $i = q($db, $id);
        $k = q($db, $ky);
        // Transaction: nếu một thao tác lỗi thì không lưu thay đổi dở dang.
        $db->begin_transaction();
        try {
            // Khóa hồ sơ trong lúc sửa hoặc hủy để tránh cập nhật đồng thời.
            $sql = "SELECT * FROM HoSoTuyenSinh
                    WHERE maHoSo=$i AND maKyTuyenSinh=$k FOR UPDATE";
            $ketQua = $db->query($sql);
            $h = $ketQua->fetch_assoc();
            // Hồ sơ đã hủy chỉ được xem, không được sửa hoặc hủy lại.
            if (!$h || $h['trangThai'] === 'Đã hủy') {
                throw new Exception('Hồ sơ không tồn tại hoặc đã hủy.');
            }
            // DEMO UC03 — Hủy kiểm tra lý do và nguyện vọng, rồi UPDATE trạng thái Đã hủy để giữ lịch sử.
            if ($huy) {
                $lyDo = trim($data['lyDoHuy'] ?? '');
                if ($lyDo == '' || doDai($lyDo) > 255) {
                    throw new Exception('Vui lòng nhập lý do hủy hợp lệ.');
                }
                if ($db->query("SELECT maNguyenVong FROM NguyenVong WHERE maHoSo=$i LIMIT 1 FOR UPDATE")->num_rows) {
                    throw new Exception('Không thể hủy hồ sơ đã phát sinh nguyện vọng.');
                }
                // Giữ thông tin dự thi để tra cứu lịch sử của hồ sơ.
                $db->query("UPDATE HoSoTuyenSinh SET trangThai='Đã hủy' WHERE maHoSo=$i AND maKyTuyenSinh=$k");
            } else {
                $ten = trim($data['hoTen'] ?? '');
                $ngay = trim($data['ngaySinh'] ?? '');
                $gt = $data['gioiTinh'] ?? '';
                $sdt = trim($data['soDienThoai'] ?? '');
                $email = trim($data['email'] ?? '');
                $diaChi = trim($data['diaChi'] ?? '');
                $capNhatCCCD = '';
                if (array_key_exists('CCCD', $data)) {
                    $cccd = is_string($data['CCCD']) ? trim($data['CCCD']) : null;
                    if ($cccd === null || ($cccd !== '' && (strlen($cccd) !== 12 || !ctype_digit($cccd)))) {
                        throw new Exception('CCCD phải gồm 12 chữ số.');
                    }
                    $capNhatCCCD = ', CCCD=' . ($cccd === '' ? 'NULL' : q($db, $cccd));
                }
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
                    $truong = q($db, $maTruong);
                    if (!$db->query("SELECT maTruong FROM TruongTHCS WHERE maTruong=$truong AND trangThai='Hoạt động' FOR UPDATE")->num_rows) {
                        throw new Exception('Vui lòng chọn trường THCS đang hoạt động.');
                    }
                    $db->query("UPDATE HoSoTuyenSinh SET maTruong=$truong WHERE maHoSo=$i");
                }
                $ten = q($db, $ten);
                $ngay = q($db, $ngay);
                $sdt = q($db, $sdt);
                $email = q($db, $email);
                $diaChi = q($db, $diaChi);
                $ts = q($db, $h['maThiSinh']);
                $sql = "UPDATE ThiSinh SET hoTen=$ten, ngaySinh=$ngay, gioiTinh=$gt,
                        soDienThoai=$sdt, email=$email, diaChi=$diaChi$capNhatCCCD WHERE maThiSinh=$ts";
                try {
                    $db->query($sql);
                } catch (mysqli_sql_exception $e) {
                    if ($capNhatCCCD !== '' && $e->getCode() === 1062) {
                        throw new CCCDTrungException('CCCD đã được sử dụng cho thí sinh khác.', 0, $e);
                    }
                    throw $e;
                }
            }
            if ($huy) {
                nhatKy($db, 'Hủy hồ sơ', 'HoSoTuyenSinh', $id);
                $log = $db->insert_id;
                $lyDo = q($db, $lyDo);
                $db->query("UPDATE NhatKyHeThong SET duLieuMoi=$lyDo WHERE id=$log");
            } else {
                nhatKy($db, 'Cập nhật hồ sơ', 'HoSoTuyenSinh', $id);
            }
            $db->commit();
            return true;
        } catch (Throwable $e) {
            $db->rollback();
            throw $e;
        } finally {
            $ketNoi->dongketnoi($db);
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
        if ($ngay >= DongHoHeThong::hienTai()->format('Y-m-d')) {
            return 'Ngày sinh phải trước ngày hiện tại';
        }
        return '';
    }

    // Kiểm tra một dòng học sinh, trả nguyên nhân lỗi hoặc Hợp lệ.
    // Kiểm tra một dòng nhập: thông tin cá nhân, điều kiện dự thi, trường THCS và hồ sơ trùng kỳ.
    public function kiemTraDong($db, $ky, $r)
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
        $t = q($db, $tr);
        $c = q($db, $cccd);
        // Kiểm tra trường có tồn tại và đang hoạt động.
        $sql = "SELECT maTruong FROM TruongTHCS WHERE maTruong=$t AND trangThai='Hoạt động'";
        $ketQua = $db->query($sql);
        if ($ketQua->num_rows == 0) {
            return 'Trường THCS không hợp lệ';
        }
        // Mỗi học sinh chỉ có một hồ sơ trong một kỳ.
        if ($ky !== '') {
            $k = q($db, $ky);
            $sql = "SELECT h.maHoSo FROM HoSoTuyenSinh h
                    JOIN ThiSinh s ON s.maThiSinh=h.maThiSinh
                    WHERE s.CCCD=$c AND h.maKyTuyenSinh=$k";
            if ($db->query($sql)->num_rows > 0) {
                return 'Đã có hồ sơ';
            }
        }
        // Nếu đã có thí sinh ở kỳ khác, thông tin cá nhân phải khớp.
        $sql = "SELECT hoTen,ngaySinh,gioiTinh FROM ThiSinh WHERE CCCD=$c";
        $ketQua = $db->query($sql);
        $ts = $ketQua->fetch_assoc();
        if ($ts && ($ts['hoTen'] != $ten || $ts['ngaySinh'] != $ngay || $ts['gioiTinh'] != $gt)) {
            return 'Thông tin thí sinh không khớp hồ sơ cũ';
        }
        return 'Hợp lệ';
    }
    // Duyệt danh sách để xem trước, chưa ghi dữ liệu thật.
    // DEMO UC03 — Xem trước: kiểm tra từng dòng và dùng $seen để phát hiện CCCD trùng trong file.
    public function kiemTraDanhSachNhap($ky, $rows)
    {
        $ketNoi = new clsKetNoi();
        $db = $ketNoi->moketnoi();
        $seen = array();
        $out = array();
        foreach ($rows as $r) {
            $s = $this->kiemTraDong($db, $ky, $r);
            if ($s === 'Hợp lệ' && isset($seen[$r[1]])) {
                $s = 'Trùng trong file';
            }
            if ($s === 'Hợp lệ') {
                $seen[$r[1]] = true;
            }
            $out[] = $s;
        }
        $ketNoi->dongketnoi($db);
        return $out;
    }
    // Tạo hồ sơ từng học sinh; lỗi một dòng không làm mất các dòng đã lưu.
    // DEMO UC03 — Tạo hoặc dùng lại ThiSinh theo CCCD, rồi thêm HoSoTuyenSinh. Mỗi dòng là một giao dịch riêng.
    public function taoHoSoTuDanhSach($ky, $rows, $file)
    {
        $ketNoi = new clsKetNoi();
        $db = $ketNoi->moketnoi();
        $k = q($db, $ky);
        $f = q($db, $file);
        $a = q($db, $_SESSION['maTaiKhoan']);
        $n = count($rows);
        $gioNhap = gioHeThongSQL($db);
        $db->query("INSERT INTO DotNhapExcel(maKyTuyenSinh,maTaiKhoan,loaiNhap,tenFile,tongDong,ngayNhap) VALUES($k,$a,'Hồ sơ',$f,$n,$gioNhap)");
        $dot = $db->insert_id;
        $ok = 0;
        $errors = array();
        foreach ($rows as $idx => $r) {
            $db->begin_transaction();
            try {
                // Kiểm tra lại vì dữ liệu trong hệ thống có thể thay đổi sau bước xem trước.
                $s = $this->kiemTraDong($db, $ky, $r);
                if ($s !== 'Hợp lệ') {
                    throw new Exception($s);
                }
                $ten = $r[0];
                $cccd = $r[1];
                $ngay = $r[2];
                $gt = $r[3];
                $tr = $r[4];
                $c = q($db, $cccd);
                $t = q($db, $ten);
                $d = q($db, $ngay);
                $tr = q($db, $tr);
                $gt = (int)$gt;
                $sql = "SELECT maThiSinh, hoTen, ngaySinh, gioiTinh
                        FROM ThiSinh WHERE CCCD=$c FOR UPDATE";
                $ketQua = $db->query($sql);
                $ts = $ketQua->fetch_assoc();
                if ($ts) {
                    if ($ts['hoTen'] !== $ten || $ts['ngaySinh'] !== $ngay || (int)$ts['gioiTinh'] !== $gt) {
                        throw new Exception('Thông tin thí sinh không khớp hồ sơ cũ');
                    }
                    $id = q($db, $ts['maThiSinh']);
                } else {
                    [$maTS, $soTS] = maTuanTuTheoSo($db, 'ThiSinh', 'maThiSinh', 'soThiSinh', 'TS');
                    $id = q($db, $maTS);
                    $db->query("INSERT INTO ThiSinh(maThiSinh,soThiSinh,hoTen,CCCD,ngaySinh,gioiTinh) VALUES($id,$soTS,$t,$c,$d,$gt)");
                }
                [$hs, $soHS] = maTuanTuTheoSo($db, 'HoSoTuyenSinh', 'maHoSo', 'soHoSo', 'HS');
                $h = q($db, $hs);
                $gioLap = gioHeThongSQL($db);
                $db->query("INSERT INTO HoSoTuyenSinh(maHoSo,soHoSo,maThiSinh,maKyTuyenSinh,maTruong,trangThai,ngayLap) VALUES($h,$soHS,$id,$k,$tr,'Đã lập',$gioLap)");
                nhatKy($db, 'Tạo hồ sơ', 'HoSoTuyenSinh', $hs);
                $db->commit();
                $ok++;
            } catch (Throwable $e) {
                $db->rollback();
                $line = $idx + 2;
                $msg = $e->getMessage();
                if ($e instanceof mysqli_sql_exception) {
                    $msg = 'Không thể lưu dòng dữ liệu';
                }
                $errors[] = "Dòng $line: $msg";
                $m = q($db, $msg);
                $db->query("INSERT INTO LoiNhapExcel(maDotNhap,soDong,noiDungLoi) VALUES($dot,$line,$m)");
            }
        }
        $db->query("UPDATE DotNhapExcel SET soDongThanhCong=$ok WHERE id=$dot");
        $ketNoi->dongketnoi($db);
        return array($ok, $errors);
    }
    // Lấy danh mục trường THCS cho ô lọc.
    public function layDanhMucTHCS()
    {
        $ketNoi = new clsKetNoi();
        $db = $ketNoi->moketnoi();
        $sql = "SELECT * FROM TruongTHCS ORDER BY tenTruong";
        $re = $db->query($sql);
        $ketNoi->dongketnoi($db);
        return $re;
    }
}
