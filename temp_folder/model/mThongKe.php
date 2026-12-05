<?php
include_once('ketnoi.php');
// UC16 – Truy vấn dữ liệu, không thay đổi dữ liệu.
class clsMThongKe
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky)
    {
        throw new Exception('Chức năng chỉ xem dữ liệu.');
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectTongHop($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT *
                FROM v_BaoCaoThongKe
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectTheoTruong($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $where = '';
        if ($_SESSION['maVaiTro'] == 'THPT') {
            $school = q($con, $_SESSION['maTruong']);
            $where = " AND c.maTruong=$school";
        }
        $sql = "SELECT t.tenTruong,c.soLuongChiTieu,c.soDaTuyen,(SELECT COUNT(*)
                FROM NguyenVong n
                WHERE n.maKyTuyenSinh=c.maKyTuyenSinh AND n.maTruong=c.maTruong) soNguyenVong
                FROM v_ChiTieu c
                JOIN TruongTHPT t USING(maTruong)
                WHERE c.maKyTuyenSinh=$k$where";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
