<?php
include_once("ketnoi.php");
// UC10 – Xử lý dữ liệu của chức năng này.
class clsMKyTuyenSinh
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
                case 'kythi':
                    if ($act === 'lich') {
                        $this->luuLichThi($c, $k, $data);
                        break;
                    }
                    $fields = ['ngayBatDau', 'ngayKetThuc', 'ngayBatDauDangKy', 'ngayKetThucDangKy', 'ngayBatDauDieuChinh', 'ngayKetThucDieuChinh', 'ngayBatDauThi', 'ngayKetThucThi', 'ngayBatDauPhucKhao', 'ngayKetThucPhucKhao', 'ngayBatDauXetTuyen', 'ngayKetThucXetTuyen'];
                    foreach ($fields as $f) {
                        if (!is_string($data[$f] ?? null) || !$this->mocHopLe($data[$f], in_array($f, ['ngayBatDau','ngayKetThuc','ngayBatDauThi','ngayKetThucThi'], true))) {
                            throw new Exception('Nhập đầy đủ các mốc thời gian hợp lệ.');
                        }
                    }
                    $order = array_slice($fields, 2);
                    $prev = 0;
                    foreach ($order as $f) {
                        $n = strtotime($data[$f]);
                        if (!$n || $n < $prev) {
                            throw new Exception('Các mốc thời gian không đúng trình tự.');
                        }
                        $prev = $n;
                    }
                    if (strtotime($data['ngayBatDau']) > strtotime($data[$order[0]]) || strtotime($data['ngayKetThuc'] . ' 23:59:59') < $prev) {
                        throw new Exception('Mốc nghiệp vụ nằm ngoài kỳ.');
                    }
                    $year = filter_var($data['year'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 2000, 'max_range' => 2100]]);
                    if ($year === false) throw new Exception('Năm tuyển sinh phải từ 2000 đến 2100.');
                    $ma = $data['id'] ?? '';
                    if (!is_string($ma)) throw new Exception('Mã kỳ không hợp lệ.');
                    $id = q($c, $ma === '' ? 'KY' . $year : $ma);
                    $tenNamHoc = nhanNamHoc(['namTuyenSinh' => $year]);
                    $ten = q($c, $tenNamHoc);
                    $nh = q($c, $year . '-' . ($year + 1));
                    $homNay = DongHoHeThong::hienTai()->format('Y-m-d');
                    $state = q($c, $homNay < $data['ngayBatDau'] ? 'Chưa diễn ra' : ($homNay > $data['ngayKetThuc'] ? 'Đã kết thúc' : 'Đang diễn ra'));
                    $values = [];
                    $updates = [];
                    foreach ($fields as $f) {
                        $values[] = $v[$f];
                        $updates[] = "$f={$v[$f]}";
                    }
                    $kyCu = null;
                    if ($ma !== '') {
                        $kyCu = $c->query("SELECT namTuyenSinh,trangThaiCongBoDiem,trangThaiCongBoKetQua
                            FROM KyTuyenSinh WHERE maKyTuyenSinh=$id FOR UPDATE")->fetch_assoc();
                        if (!$kyCu) throw new Exception('Kỳ tuyển sinh không tồn tại.');
                        if ((int)$kyCu['namTuyenSinh'] !== $year) throw new Exception('Năm tuyển sinh đã được xác định khi tạo kỳ.');
                    }
                    if ($kyCu && $kyCu['trangThaiCongBoKetQua']) {
                        throw new Exception('Kỳ đã công bố kết quả.');
                    }
                    // Mốc dự kiến lưu riêng. Chỉ UC14 mới ghi thời gian công bố thực tế.
                    foreach (['duKienCongBoDiem', 'duKienCongBoKetQua'] as $f) {
                        if (!array_key_exists($f, $data) || ($f === 'duKienCongBoDiem' && !empty($kyCu['trangThaiCongBoDiem']))) {
                            continue;
                        }
                        $moc = $data[$f];
                        if (!is_string($moc) || ($moc !== '' && !$this->mocHopLe($moc, false))) {
                            throw new Exception('Thời gian dự kiến công bố không hợp lệ.');
                        }
                        $giaTri = $moc === '' ? 'NULL' : q($c, str_replace('T', ' ', $moc));
                        $fields[] = $f;
                        $values[] = $giaTri;
                        $updates[] = "$f=$giaTri";
                    }
                    if ($kyCu && $c->query("SELECT 1 FROM LichThi WHERE maKyTuyenSinh=$id
                        AND (ngayThi<{$v['ngayBatDauThi']} OR DATE(DATE_ADD(TIMESTAMP(ngayThi,gioBatDau),
                            INTERVAL thoiGianLamBai MINUTE))>{$v['ngayKetThucThi']}) LIMIT 1")->num_rows) {
                        throw new Exception('Khoảng ngày thi mới phải chứa các buổi thi đã thiết lập.');
                    }
                    if ($kyCu) {
                        $c->query("UPDATE KyTuyenSinh SET tenKyTuyenSinh=$ten,namHoc=$nh,trangThai=$state," .
                            implode(',', $updates) . " WHERE maKyTuyenSinh=$id");
                    } else {
                        $trungNam = "$tenNamHoc đã có kỳ tuyển sinh.";
                        if ($c->query("SELECT 1 FROM KyTuyenSinh WHERE namTuyenSinh=$year LIMIT 1")->num_rows) {
                            throw new Exception($trungNam);
                        }
                        try {
                            $c->query("INSERT INTO KyTuyenSinh(maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,trangThai," .
                                implode(',', $fields) . ") VALUES($id,$ten,$year,$nh,$state," . implode(',', $values) . ")");
                        } catch (mysqli_sql_exception $e) {
                            if ($e->getCode() === 1062) throw new Exception($trungNam);
                            throw $e;
                        }
                    }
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
    private function mocHopLe(string $value, bool $dateOnly): bool
    {
        $value = str_replace(' ', 'T', $value);
        $format = $dateOnly ? 'Y-m-d' : (strlen($value) === 16 ? 'Y-m-d\TH:i' : 'Y-m-d\TH:i:s');
        $date = DateTimeImmutable::createFromFormat('!' . $format, $value);
        return $date && $date->format($format) === $value;
    }

    private function luuLichThi($c, $ky, array $data): void
    {
        $minutes = filter_var($data['minutes'] ?? null, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1, 'max_range' => 1440]]);
        $day = $data['date'] ?? '';
        $hour = $data['time'] ?? '';
        $session = $data['session'] ?? '';
        if (!$minutes || !is_string($day) || !$this->mocHopLe($day, true) || !is_string($hour) ||
            !preg_match('/^(?:[01][0-9]|2[0-3]):[0-5][0-9](?::[0-5][0-9])?$/D', $hour) ||
            !in_array($session, ['Sáng', 'Chiều'], true)) {
            throw new Exception('Ngày, giờ, buổi thi hoặc thời lượng làm bài không hợp lệ.');
        }
        $hour = strlen($hour) === 5 ? $hour . ':00' : $hour;
        $range = $c->query("SELECT ngayBatDauThi,ngayKetThucThi,trangThaiCongBoDiem FROM KyTuyenSinh
            WHERE maKyTuyenSinh=$ky FOR UPDATE")->fetch_assoc();
        if (!$range || $range['trangThaiCongBoDiem']) throw new Exception('Kỳ không có lịch thi có thể cập nhật.');
        $end = strtotime($day . ' ' . $hour) + $minutes * 60;
        if ($day < $range['ngayBatDauThi'] || date('Y-m-d', $end) > $range['ngayKetThucThi']) {
            throw new Exception('Lịch thi phải nằm trong khoảng ngày thi của kỳ.');
        }
        $mon = q($c, $data['subject'] ?? '');
        if (!$c->query("SELECT 1 FROM MonThi WHERE maMonThi=$mon")->num_rows) throw new Exception('Chọn môn thi hợp lệ.');
        $dateSql = q($c, $day);
        $hourSql = q($c, $hour);
        $endSql = q($c, date('Y-m-d H:i:s', $end));
        $buoi = q($c, $session);
        $old = $c->query("SELECT ngayThi,gioBatDau,buoiThi,thoiGianLamBai FROM LichThi
            WHERE maKyTuyenSinh=$ky AND maMonThi=$mon")->fetch_assoc();
        if ($old && $old['ngayThi'] === $day && $old['gioBatDau'] === $hour &&
            $old['buoiThi'] === $session && (int)$old['thoiGianLamBai'] === $minutes) return;
        if ($c->query("SELECT 1 FROM LichThi WHERE maKyTuyenSinh=$ky AND maMonThi<>$mon
            AND TIMESTAMP(ngayThi,gioBatDau)<$endSql
            AND DATE_ADD(TIMESTAMP(ngayThi,gioBatDau),INTERVAL thoiGianLamBai MINUTE)>TIMESTAMP($dateSql,$hourSql) LIMIT 1")->num_rows) {
            throw new Exception('Thời gian bị trùng với lịch môn thi khác.');
        }
        if ($old && ($c->query("SELECT 1 FROM PhanCong p JOIN HoiDong h USING(maHoiDong)
            WHERE p.maKyTuyenSinh=$ky AND p.maMonThi=$mon AND h.loaiHoiDong='Coi thi' AND p.trangThai<>'Đã hủy' LIMIT 1")->num_rows ||
            $c->query("SELECT 1 FROM BaiThi WHERE maKyTuyenSinh=$ky AND maMonThi=$mon AND
                (maPhach IS NOT NULL OR trangThai<>'Chưa chấm') LIMIT 1")->num_rows)) {
            throw new Exception('Lịch thi đã có danh sách coi thi hoặc bài đã xử lý.');
        }
        $c->query("INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai)
            VALUES($ky,$mon,$dateSql,$hourSql,$buoi,$minutes) ON DUPLICATE KEY UPDATE
            ngayThi=VALUES(ngayThi),gioBatDau=VALUES(gioBatDau),buoiThi=VALUES(buoiThi),thoiGianLamBai=VALUES(thoiGianLamBai)");
        if ($old) $c->query("UPDATE BaiThi SET ngayThi=$dateSql WHERE maKyTuyenSinh=$ky AND maMonThi=$mon");
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectID($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT *
                FROM KyTuyenSinh
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllKy()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $trangThai = trangThaiKySQL($con, 'k');
        $sql = "SELECT maKyTuyenSinh,namTuyenSinh,namHoc,$trangThai AS trangThai FROM KyTuyenSinh k ORDER BY namTuyenSinh DESC";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectLichThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT l.*,m.tenMonThi
                FROM LichThi l
                JOIN MonThi m USING(maMonThi)
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Lấy thông tin môn thi từ database.
    public function selectMonThi()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = 'SELECT * FROM MonThi';
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
