<?php
include_once("model/mDiemPhucKhao.php");
class clsCDiemPhucKhao
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMDiemPhucKhao();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDonChoCham($maKy, $maNhanSu)
    {
        $p = new clsMDiemPhucKhao();
        return $p->selectDonChoCham($maKy, $maNhanSu);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllDon($maKy, $maNhanSu)
    {
        $p = new clsMDiemPhucKhao();
        return $p->selectAllDon($maKy, $maNhanSu);
    }
}
