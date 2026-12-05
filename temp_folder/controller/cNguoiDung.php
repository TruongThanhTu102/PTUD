<?php
include_once("model/mNguoiDung.php");
class clsCNguoiDung
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMNguoiDung();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllTK($ky = '', $loai = 'tatca')
    {
        $p = new clsMNguoiDung();
        return $p->selectAllTK($ky, $loai);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getVaiTro()
    {
        $p = new clsMNguoiDung();
        return $p->selectVaiTro();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getChuTaiKhoan($thiSinh = false, $ky = '')
    {
        $p = new clsMNguoiDung();
        return $p->selectChuTaiKhoan($thiSinh, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDSTaiKhoan()
    {
        $p = new clsMNguoiDung();
        return $p->selectDSTaiKhoan();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTruongTHPT()
    {
        $p = new clsMNguoiDung();
        return $p->selectTruongTHPT();
    }
    public function getTruongTHCS($maThiSinh, $ky = '')
    {
        $p = new clsMNguoiDung();
        return $p->selectTruongTHCS($maThiSinh, $ky);
    }
}
