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
        $sql = "SELECT v.*,k.trangThaiCongBoDiem,k.trangThaiCongBoKetQua,
                    (SELECT COALESCE(SUM(c.soLuongChiTieu),0) FROM ChiTieuTuyenSinh c
                     WHERE c.maKyTuyenSinh=$k AND c.trangThai='Đang áp dụng') AS tongChiTieu
                FROM v_BaoCaoThongKe v JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                WHERE v.maKyTuyenSinh=$k";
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
        $sql = "SELECT t.maTruong,t.tenTruong,c.soLuongChiTieu,
                    COUNT(DISTINCT h.maHoSo) AS soNguyenVong,
                    COUNT(DISTINCT CASE WHEN h.trangThaiDuThi='Dự thi' THEN h.maHoSo END) AS soDangKy,
                    COUNT(DISTINCT CASE WHEN h.daDuThi=1 THEN h.maHoSo END) AS soDuThi,
                    COUNT(DISTINCT CASE WHEN q.ketQua='Đậu' AND q.trangThai='Đã công bố'
                        AND k.trangThaiCongBoKetQua=1 THEN h.maHoSo END) AS soDaTuyen
                FROM ChiTieuTuyenSinh c
                JOIN TruongTHPT t USING(maTruong)
                JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                LEFT JOIN NguyenVong n ON n.maKyTuyenSinh=c.maKyTuyenSinh AND n.maTruong=c.maTruong
                LEFT JOIN HoSoTuyenSinh h ON h.maHoSo=n.maHoSo AND h.trangThai<>'Đã hủy'
                LEFT JOIN KetQuaXetTuyen q ON q.maNguyenVong=n.maNguyenVong
                WHERE c.maKyTuyenSinh=$k$where
                GROUP BY t.maTruong,t.tenTruong,c.soLuongChiTieu ORDER BY t.tenTruong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }

    public function selectPhoDiem($maKy, $maTruong = '')
    {
        $con = (new clsKetNoi())->moketnoi();
        try {
            $ky = q($con, $maKy);
            if ($_SESSION['maVaiTro'] === 'THPT') $maTruong = $_SESSION['maTruong'] ?? '';
            if ($_SESSION['maVaiTro'] === 'THPT' && $maTruong === '') return [];
            $where = '';
            if ($maTruong !== '') {
                $school = q($con, $maTruong);
                $where = " AND EXISTS(SELECT 1 FROM NguyenVong n WHERE n.maHoSo=h.maHoSo
                              AND n.maKyTuyenSinh=$ky AND n.maTruong=$school)";
            }
            return $con->query("SELECT m.tenMonThi,
                SUM(b.diemSo<5) AS duoi5, SUM(b.diemSo>=5 AND b.diemSo<7) AS tu5,
                SUM(b.diemSo>=7 AND b.diemSo<9) AS tu7, SUM(b.diemSo>=9) AS tu9
                FROM BaiThi b JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN HoSoTuyenSinh h ON h.maHoSo=b.maHoSo AND h.maKyTuyenSinh=b.maKyTuyenSinh
                JOIN MonThi m ON m.maMonThi=b.maMonThi
                WHERE b.maKyTuyenSinh=$ky AND k.trangThaiCongBoDiem=1 AND b.trangThai='Đã chấm'
                  AND b.diemSo IS NOT NULL AND h.trangThai<>'Đã hủy'$where
                GROUP BY m.maMonThi,m.tenMonThi ORDER BY m.tenMonThi")->fetch_all(MYSQLI_ASSOC);
        } finally {
            $con->close();
        }
    }
}
