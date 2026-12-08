<?php
include_once("model/mThongKe.php");
class clsCThongKe
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMThongKe();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTongHop($maKy)
    {
        $p = new clsMThongKe();
        return $p->selectTongHop($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTheoTruong($maKy)
    {
        $p = new clsMThongKe();
        return $p->selectTheoTruong($maKy);
    }
    public function getPhoDiem($maKy, $maTruong = '')
    {
        return (new clsMThongKe())->selectPhoDiem($maKy, $maTruong);
    }
}
