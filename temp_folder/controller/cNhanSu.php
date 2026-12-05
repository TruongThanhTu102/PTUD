<?php
include_once("model/mNhanSu.php");
class clsCNhanSu
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMNhanSu();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllNS($ky = '')
    {
        $p = new clsMNhanSu();
        return $p->selectAllNS($ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getID($ma, $ky = '')
    {
        $p = new clsMNhanSu();
        return $p->selectID($ma, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDonVi()
    {
        $p = new clsMNhanSu();
        return $p->selectDonVi();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getChuyenMon()
    {
        $p = new clsMNhanSu();
        return $p->selectChuyenMon();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getChucVu()
    {
        $p = new clsMNhanSu();
        return $p->selectChucVu();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDSNhanSu()
    {
        $p = new clsMNhanSu();
        return $p->selectDSNhanSu();
    }
}
