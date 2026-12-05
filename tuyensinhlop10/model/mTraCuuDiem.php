<?php
include_once('ketnoi.php');
// UC07 – Truy vấn dữ liệu, không thay đổi dữ liệu.
class clsMTraCuuDiem
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky)
    {
        throw new Exception('Chức năng chỉ xem dữ liệu.');
    }
    // Lấy các kỳ thuộc phạm vi quản lý.
    public function selectKy($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT trangThaiCongBoDiem
                FROM KyTuyenSinh
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllDiem($maThiSinh, $maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $ts = q($con, $maThiSinh);
        $k = q($con, $maKy);
        $sql = "SELECT v.soBaoDanh,m.tenMonThi,v.diemSo,v.trangThai
                FROM v_DiemThiCongBo v
                JOIN MonThi m USING(maMonThi)
                WHERE v.maThiSinh=$ts AND v.maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectTongDiem($maThiSinh, $maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $ts = q($con, $maThiSinh);
        $k = q($con, $maKy);
        $sql = "SELECT SUM(diemSo) tong
                FROM v_DiemThiCongBo
                WHERE maThiSinh=$ts AND maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectHoSo($maThiSinh, $maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $ts = q($con, $maThiSinh);
        $k = q($con, $maKy);
        $sql = "SELECT maHoSo FROM HoSoTuyenSinh WHERE maThiSinh=$ts AND maKyTuyenSinh=$k AND trangThai<>'Đã hủy'";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
