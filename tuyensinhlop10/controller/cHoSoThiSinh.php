<?php
include_once("model/mHoSoThiSinh.php");
class clsCHoSoThiSinh
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMHoSoThiSinh();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getThiSinh($maThiSinh)
    {
        $p = new clsMHoSoThiSinh();
        return $p->selectThiSinh($maThiSinh);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getHoSo($maThiSinh)
    {
        $p = new clsMHoSoThiSinh();
        return $p->selectHoSo($maThiSinh);
    }
}
