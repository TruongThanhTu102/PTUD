<?php
include_once("ketnoi.php");
// UC13 – Xử lý dữ liệu của chức năng này.
class clsMDiemThi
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
                case 'diemthi':
                    if ($act === 'room') {
                        $id = q($c, maMoi('PT'));
                        if (!filter_var($data['capacity'], FILTER_VALIDATE_INT) || $data['capacity'] < 1) {
                            throw new Exception('Sức chứa không hợp lệ.');
                        }
                        $c->query("INSERT INTO PhongThi(maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi,sucChua) VALUES($id,{$v['site']},$k,{$v['name']},{$v['capacity']})");
                        break;
                    }
                    if ($act === 'paper') {
                        $h = $c->query("SELECT maHoSo FROM HoSoTuyenSinh
                       WHERE maHoSo=$id AND maKyTuyenSinh=$k AND trangThaiDuThi='Dự thi' AND trangThai<>'Đã hủy' FOR UPDATE")->fetch_assoc();
                        if (!$h) {
                            throw new Exception('Hồ sơ không dự thi.');
                        }
                        $l = $c->query("SELECT ngayThi FROM LichThi WHERE maKyTuyenSinh=$k AND maMonThi={$v['subject']}")->fetch_assoc();
                        if (!$l) {
                            throw new Exception('Chưa có lịch thi.');
                        }
                        $date = q($c, $l['ngayThi']);
                        $b = q($c, maMoi('BT'));
                        $c->query("INSERT INTO BaiThi(maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi) VALUES($b,$id,$k,{$v['subject']},{$v['room']},$date)");
                        break;
                    }
                    $s = $c->query("SELECT * FROM TruongTHPT WHERE maTruong={$v['school']} AND trangThai='Hoạt động'")->fetch_assoc();
                    if (!$s || !filter_var($data['rooms'], FILTER_VALIDATE_INT) || $data['rooms'] < 1) {
                        throw new Exception('Trường hoặc số phòng không hợp lệ.');
                    }
                    $name = q($c, $s['tenTruong']);
                    $address = q($c, $s['diaChi']);
                    $cu = $c->query("SELECT * FROM DiemThi WHERE maDiemThi=$id FOR UPDATE")->fetch_assoc();
                    if ($cu && $cu['maKyTuyenSinh'] != $ky) {
                        throw new Exception('Mã điểm thi đã được sử dụng ở kỳ khác.');
                    }
                    $trung = $c->query("SELECT maDiemThi FROM DiemThi WHERE maKyTuyenSinh=$k AND maTruong={$v['school']} AND maDiemThi<>$id");
                    if ($trung->num_rows) {
                        throw new Exception('Trường đã được thiết lập làm điểm thi trong kỳ.');
                    }
                    if ($cu) {
                        $c->query("UPDATE DiemThi
                       SET maTruong={$v['school']},tenDiemThi=$name,diaChi=$address,soPhongThi={$v['rooms']}
                       WHERE maDiemThi=$id AND maKyTuyenSinh=$k");
                    } else {
                        $c->query("INSERT INTO DiemThi(maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi) VALUES($id,$k,{$v['school']},$name,$address,{$v['rooms']})");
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
                WHERE maKyTuyenSinh=$k";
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
    // Lấy thông tin môn thi từ database.
    public function selectMonThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT m.*
                FROM MonThi m
                JOIN LichThi l USING(maMonThi)
                WHERE l.maKyTuyenSinh=$k
                ORDER BY m.tenMonThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectHoSoDuThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT h.maHoSo,h.soHoSo,t.hoTen
                FROM HoSoTuyenSinh h
                JOIN ThiSinh t USING(maThiSinh)
                WHERE h.maKyTuyenSinh=$k AND h.trangThaiDuThi='Dự thi' AND h.trangThai<>'Đã hủy'";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
