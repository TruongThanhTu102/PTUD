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
    public function getID($ma, $loaiTruong)
    {
        $p = new clsMTruong();
        return $p->selectID($ma, $loaiTruong);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllTruong($loaiTruong, $tuKhoa = '')
    {
        $p = new clsMTruong();
        return $p->selectAllTruong($loaiTruong, $tuKhoa);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTruongTHPT()
    {
        $p = new clsMTruong();
        return $p->selectTruongTHPT();
    }
}
