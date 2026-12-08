<?php
include_once("ketnoi.php");
// UC04 – Xử lý dữ liệu của chức năng này.
class clsMHoSoThiSinh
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
            $ts = q($c, ($_SESSION['maThiSinh'] ?? ''));
            $v = [];
            foreach ($data as $key => $value) if (is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'hoso_ts':
                    if (!filter_var($data['email'], FILTER_VALIDATE_EMAIL) || !preg_match('/^\d{9,15}$/', $data['phone'])) {
                        throw new Exception('Email hoặc số điện thoại không hợp lệ.');
                    }
                    $c->query("UPDATE ThiSinh SET email={$v['email']},soDienThoai={$v['phone']},diaChi={$v['address']} WHERE maThiSinh=$ts");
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
    public function selectThiSinh($maThiSinh)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $ts = q($con, $maThiSinh);
        $sql = "SELECT *
                FROM ThiSinh
                WHERE maThiSinh=$ts";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectHoSo($maThiSinh)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $ts = q($con, $maThiSinh);
        $homNay = q($con, DongHoHeThong::hienTai()->format('Y-m-d'));
        $sql = "SELECT h.maHoSo,h.soHoSo,k.tenKyTuyenSinh,s.tenTruong,h.thongTinHocTap,h.doiTuongUuTien,h.khuVucTuyenSinh,h.trangThaiUuTien,h.trangThai
                FROM HoSoTuyenSinh h
                JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                LEFT JOIN TruongTHCS s ON s.maTruong=h.maTruong
                WHERE h.maThiSinh=$ts
                ORDER BY (h.trangThai<>'Đã hủy') DESC, ($homNay BETWEEN k.ngayBatDau AND k.ngayKetThuc) DESC, k.namTuyenSinh DESC, h.ngayLap DESC";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
