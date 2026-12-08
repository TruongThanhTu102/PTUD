<?php
include_once("model/mTruong.php");
class clsCTruong
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMTruong();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getID($ma, $loaiTruong, $ky = '')
    {
        $p = new clsMTruong();
        return $p->selectID($ma, $loaiTruong, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllTruong($loaiTruong, $tuKhoa = '', $ky = '')
    {
        $p = new clsMTruong();
        return $p->selectAllTruong($loaiTruong, $tuKhoa, $ky);
    }
}
