<?php
include_once("model/mTraCuuDiem.php");
class clsCTraCuuDiem
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMTraCuuDiem();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKy($maKy)
    {
        $p = new clsMTraCuuDiem();
        return $p->selectKy($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllDiem($maThiSinh, $maKy)
    {
        $p = new clsMTraCuuDiem();
        return $p->selectAllDiem($maThiSinh, $maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTongDiem($maThiSinh, $maKy)
    {
        $p = new clsMTraCuuDiem();
        return $p->selectTongDiem($maThiSinh, $maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getHoSo($maThiSinh, $maKy)
    {
        $p = new clsMTraCuuDiem();
        return $p->selectHoSo($maThiSinh, $maKy);
    }
}
