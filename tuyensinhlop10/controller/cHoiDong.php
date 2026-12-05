<?php
include_once("model/mHoiDong.php");
class clsCHoiDong
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMHoiDong();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getPhanCong($maKy, $loaiHoiDong, $maMonThi = '', $chiDangHoatDong = false, array $filters = [])
    {
        $p = new clsMHoiDong();
        return $p->selectPhanCong($maKy, $loaiHoiDong, $maMonThi, $chiDangHoatDong, $filters);
    }
    // Lấy danh sách phân công ra đề của một nhân sự trong kỳ.
    public function getPhanCongRaDeNhanSu($maKy, $maNhanSu)
    {
        $p = new clsMHoiDong();
        return $p->selectPhanCongRaDeNhanSu($maKy, $maNhanSu);
    }
    // Lấy danh sách phân công chấm thi của một nhân sự trong kỳ.
    public function getPhanCongChamThiNhanSu($maKy, $maNhanSu)
    {
        $p = new clsMHoiDong();
        return $p->selectPhanCongChamThiNhanSu($maKy, $maNhanSu);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getNhanSu()
    {
        $p = new clsMHoiDong();
        return $p->selectNhanSu();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getMonThi($maKy)
    {
        $p = new clsMHoiDong();
        return $p->selectMonThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getPhongThi($maKy)
    {
        $p = new clsMHoiDong();
        return $p->selectPhongThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getBaiThi($maKy, $maPhanCong = '')
    {
        $p = new clsMHoiDong();
        return $p->selectBaiThi($maKy, $maPhanCong);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getPhanCongPK($maKy)
    {
        $p = new clsMHoiDong();
        return $p->selectPhanCongPK($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDonPK($maKy)
    {
        $p = new clsMHoiDong();
        return $p->selectDonPK($maKy);
    }
}
