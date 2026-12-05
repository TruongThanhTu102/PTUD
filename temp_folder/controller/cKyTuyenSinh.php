<?php
include_once("model/mKyTuyenSinh.php");
class clsCKyTuyenSinh
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMKyTuyenSinh();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getID($maKy)
    {
        $p = new clsMKyTuyenSinh();
        return $p->selectID($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllKy()
    {
        $p = new clsMKyTuyenSinh();
        return $p->selectAllKy();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getLichThi($maKy)
    {
        $p = new clsMKyTuyenSinh();
        return $p->selectLichThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getMonThi()
    {
        $p = new clsMKyTuyenSinh();
        return $p->selectMonThi();
    }
}
