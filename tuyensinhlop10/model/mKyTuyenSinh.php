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
                        if (!filter_var($data['minutes'], FILTER_VALIDATE_INT) || $data['minutes'] <= 0) {
                            throw new Exception('Thời gian làm bài phải dương.');
                        }
                        $c->query("INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai) VALUES($k,{$v['subject']},{$v['date']},{$v['time']},{$v['session']},{$v['minutes']}) ON DUPLICATE KEY UPDATE ngayThi=VALUES(ngayThi),gioBatDau=VALUES(gioBatDau),buoiThi=VALUES(buoiThi),thoiGianLamBai=VALUES(thoiGianLamBai)");
                        break;
                    }
                    $fields = ['ngayBatDau', 'ngayKetThuc', 'ngayBatDauDangKy', 'ngayKetThucDangKy', 'ngayBatDauDieuChinh', 'ngayKetThucDieuChinh', 'ngayBatDauThi', 'ngayKetThucThi', 'ngayBatDauPhucKhao', 'ngayKetThucPhucKhao', 'ngayBatDauXetTuyen', 'ngayKetThucXetTuyen'];
                    $order = array_slice($fields, 2);
                    $prev = 0;
                    foreach ($order as $f) {
                        $n = strtotime($data[$f] ?? '');
                        if (!$n || $n < $prev) {
                            throw new Exception('Các mốc thời gian không đúng trình tự.');
                        }
                        $prev = $n;
                    }
                    if (strtotime($data['ngayBatDau']) > strtotime($data[$order[0]]) || strtotime($data['ngayKetThuc'] . ' 23:59:59') < $prev) {
                        throw new Exception('Mốc nghiệp vụ nằm ngoài kỳ.');
                    }
                    $year = filter_var($data['year'], FILTER_VALIDATE_INT);
                    if (!$year || $year < 2000 || $year > 2100 || !trim($data['name'])) {
                        throw new Exception('Thông tin kỳ không hợp lệ.');
                    }
                    $id = $data['id'] ? q($c, $data['id']) : q($c, maMoi('KY'));
                    $nh = q($c, $year . '-' . ($year + 1));
                    $state = q($c, date('Y-m-d') < $data['ngayBatDau'] ? 'Chưa diễn ra' : (date('Y-m-d') > $data['ngayKetThuc'] ? 'Đã kết thúc' : 'Đang diễn ra'));
                    $values = [];
                    $updates = [];
                    foreach ($fields as $f) {
                        $values[] = $v[$f];
                        $updates[] = "$f=VALUES($f)";
                    }
                    if ($c->query("SELECT maKyTuyenSinh FROM KyTuyenSinh WHERE maKyTuyenSinh=$id AND trangThaiCongBoKetQua=1")->num_rows) {
                        throw new Exception('Kỳ đã công bố kết quả.');
                    }
                    $c->query("INSERT INTO KyTuyenSinh(maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,trangThai," . implode(',', $fields) . ") VALUES($id,{$v['name']},$year,$nh,$state," . implode(',', $values) . ") ON DUPLICATE KEY UPDATE tenKyTuyenSinh=VALUES(tenKyTuyenSinh),namTuyenSinh=VALUES(namTuyenSinh),namHoc=VALUES(namHoc),trangThai=VALUES(trangThai)," . implode(',', $updates));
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
        $sql = 'SELECT maKyTuyenSinh,tenKyTuyenSinh,namHoc,trangThai FROM KyTuyenSinh';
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
