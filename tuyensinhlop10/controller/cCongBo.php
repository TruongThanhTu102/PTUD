<?php
include_once("model/mCongBo.php");
class clsCCongBo
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMCongBo();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKy($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectKy($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllKQ($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectAllKQ($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getNguyenVong($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectNguyenVong($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTruong($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectTruong($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKetQua($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectKetQua($maKy);
    }
}
