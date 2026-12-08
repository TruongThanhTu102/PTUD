<?php
include_once("ketnoi.php");
// UC13 – Xử lý dữ liệu của chức năng này.
class clsMDiemThi
{
    public function readCSV($file)
    {
        if (!isset($file['error'], $file['size'], $file['name'], $file['tmp_name']) ||
            $file['error'] !== UPLOAD_ERR_OK || $file['size'] > 3000000 ||
            !is_string($file['name']) || !is_string($file['tmp_name'])) {
            throw new Exception('File không hợp lệ hoặc vượt quá 3 MB.');
        }
        if (strtolower(pathinfo($file['name'], PATHINFO_EXTENSION)) !== 'csv') {
            throw new Exception('Chỉ nhận file .csv.');
        }
        $f = fopen($file['tmp_name'], 'r');
        if (!$f) throw new Exception('Không thể đọc file CSV.');
        try {
            $header = fgetcsv($f, 0, ',', '"', '');
            if ($header) {
                $header[0] = preg_replace('/^\xEF\xBB\xBF/', '', $header[0]);
                $header = array_map('trim', $header);
            }
            if ($header !== ['maDiemThi', 'maTruong', 'soPhongThi']) {
                throw new Exception('File không đúng cấu trúc mẫu CSV.');
            }
            $rows = [];
            while (($row = fgetcsv($f, 0, ',', '"', '')) !== false) {
                $row = array_map(static function ($value) {
                    return trim((string)$value);
                }, $row);
                if (count($row) === 1 && $row[0] === '') continue;
                if (count($row) !== 3) {
                    throw new Exception('Dòng ' . (count($rows) + 2) . ' phải có đúng 3 cột.');
                }
                if ($row[0] === '' || $row[1] === '' || $row[2] === '') {
                    throw new Exception('Dòng ' . (count($rows) + 2) . ' không được để trống dữ liệu.');
                }
                $rows[] = $row;
                if (count($rows) > 1000) throw new Exception('File vượt quá 1000 dòng dữ liệu.');
            }
            if (!$rows) throw new Exception('File không có dữ liệu.');
            return $rows;
        } finally {
            fclose($f);
        }
    }

    public function processCSV($ky, $rows, $preview = true)
    {
        if (!is_array($rows) || !$rows || count($rows) > 1000) {
            throw new Exception('Dữ liệu nhập CSV không hợp lệ.');
        }
        $c = (new clsKetNoi())->moketnoi();
        $c->begin_transaction();
        $status = [];
        $seenIds = [];
        $seenSchools = [];
        $ok = 0;
        try {
            foreach ($rows as $index => $row) {
                $c->query('SAVEPOINT dong');
                try {
                    if (!is_array($row) || count($row) !== 3 ||
                        !is_string($row[0] ?? null) || !is_string($row[1] ?? null) ||
                        !is_string($row[2] ?? null)) {
                        throw new Exception('Dữ liệu dòng không hợp lệ.');
                    }
                    $id = strtoupper(trim($row[0]));
                    $school = strtoupper(trim($row[1]));
                    if (isset($seenIds[$id])) {
                        throw new Exception('Mã điểm thi trùng với dòng ' . $seenIds[$id] . ' trong file.');
                    }
                    if (isset($seenSchools[$school])) {
                        throw new Exception('Trường THPT trùng với dòng ' . $seenSchools[$school] . ' trong file.');
                    }
                    $seenIds[$id] = $index + 2;
                    $seenSchools[$school] = $index + 2;
                    $this->save('diemthi', [
                        'act' => 'create',
                        'id' => $id,
                        'school' => $school,
                        'rooms' => $row[2],
                    ], $ky, $c);
                    $status[$index] = 'Hợp lệ';
                    $ok++;
                } catch (Throwable $e) {
                    $c->query('ROLLBACK TO SAVEPOINT dong');
                    $status[$index] = $e instanceof mysqli_sql_exception
                        ? 'Lỗi dữ liệu, trùng hoặc ràng buộc'
                        : $e->getMessage();
                }
            }
            if ($preview) {
                $c->rollback();
            } else {
                $c->commit();
            }
            return [$ok, $status];
        } catch (Throwable $e) {
            $c->rollback();
            throw $e;
        } finally {
            $c->close();
        }
    }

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
                case 'diemthi':
                    $kyRow = $c->query("SELECT trangThaiCongBoDiem FROM KyTuyenSinh WHERE maKyTuyenSinh=$k FOR UPDATE")->fetch_assoc();
                    if (!$kyRow) throw new Exception('Chọn kỳ tuyển sinh hợp lệ.');
                    if (!in_array($act, ['save', 'create', 'update'], true) ||
                        !is_string($data['id'] ?? null) || !preg_match('/^DT[A-Za-z0-9_-]{1,18}$/Di', trim($data['id']))) {
                        throw new Exception('Mã điểm thi phải bắt đầu bằng DT và có tối đa 20 ký tự.');
                    }
                    $school = $data['school'] ?? null;
                    if (!is_string($school) || trim($school) === '') {
                        throw new Exception('Vui lòng chọn trường THPT.');
                    }
                    $schoolId = q($c, trim($school));
                    $s = $c->query("SELECT * FROM TruongTHPT WHERE maTruong=$schoolId AND trangThai='Hoạt động'")->fetch_assoc();
                    if (!$s) {
                        throw new Exception('Trường THPT không hợp lệ.');
                    }
                    $rooms = filter_var($data['rooms'] ?? null, FILTER_VALIDATE_INT);
                    if ($rooms === false || $rooms < 1 || $rooms > 20) {
                        throw new Exception('Số phòng tại điểm thi phải từ 1 đến 20.');
                    }
                    $name = q($c, $s['tenTruong']);
                    $address = q($c, $s['diaChi']);
                    $cu = $c->query("SELECT * FROM DiemThi WHERE maDiemThi=$id FOR UPDATE")->fetch_assoc();
                    if ($cu && $cu['maKyTuyenSinh'] != $ky) {
                        throw new Exception('Mã điểm thi đã được sử dụng ở kỳ khác.');
                    }
                    if ($act === 'create' && $cu) throw new Exception('Điểm thi đã tồn tại.');
                    if ($act === 'update' && !$cu) throw new Exception('Không tìm thấy điểm thi cần cập nhật.');
                    $roomCount = $cu
                        ? (int)$c->query("SELECT COUNT(*) AS soPhong FROM PhongThi WHERE maDiemThi=$id AND maKyTuyenSinh=$k")->fetch_assoc()['soPhong']
                        : 0;
                    if ($rooms < $roomCount) {
                        throw new Exception('Không thể giảm số phòng thấp hơn số phòng đã tạo.');
                    }
                    $trung = $c->query("SELECT maDiemThi FROM DiemThi WHERE maKyTuyenSinh=$k AND maTruong=$schoolId AND maDiemThi<>$id");
                    if ($trung->num_rows) {
                        throw new Exception('Trường đã được thiết lập làm điểm thi trong kỳ.');
                    }
                    if ($cu) {
                        $c->query("UPDATE DiemThi
                       SET maTruong=$schoolId,tenDiemThi=$name,diaChi=$address,soPhongThi=$rooms
                       WHERE maDiemThi=$id AND maKyTuyenSinh=$k");
                    } else {
                       $c->query("INSERT INTO DiemThi(maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi) VALUES($id,$k,$schoolId,$name,$address,$rooms)");
                    }
                    $roomNumber = $roomCount + 1;
                    while ($roomCount < $rooms) {
                        $roomName = 'Phòng ' . $roomNumber;
                        $roomNameSql = q($c, $roomName);
                        if ($c->query("SELECT maPhongThi FROM PhongThi WHERE maDiemThi=$id AND maKyTuyenSinh=$k AND tenPhongThi=$roomNameSql")->num_rows) {
                            $roomNumber++;
                            continue;
                        }
                        $roomId = q($c, maTuanTu($c, 'PhongThi', 'maPhongThi', 'PT'));
                        $c->query("INSERT INTO PhongThi(maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi,sucChua) VALUES($roomId,$id,$k,$roomNameSql,24)");
                        $roomCount++;
                        $roomNumber++;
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
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllDiemThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT *
                FROM DiemThi
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectDiemThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT *
                FROM DiemThi
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectPhongThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT *
                FROM PhongThi
                WHERE maKyTuyenSinh=$k
                ORDER BY maDiemThi,
                         SUBSTRING_INDEX(tenPhongThi, ' ', 1),
                         CAST(SUBSTRING_INDEX(tenPhongThi, ' ', -1) AS UNSIGNED),
                         tenPhongThi";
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
}
