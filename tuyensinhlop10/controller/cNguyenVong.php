<?php
include_once("model/mNguyenVong.php");
class clsCNguyenVong
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMNguyenVong();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getHoSo($maThiSinh, $maKy)
    {
        $p = new clsMNguyenVong();
        return $p->selectHoSo($maThiSinh, $maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllNV($maHoSo)
    {
        $p = new clsMNguyenVong();
        return $p->selectAllNV($maHoSo);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTruong($maKy)
    {
        $p = new clsMNguyenVong();
        return $p->selectTruong($maKy);
    }
}
