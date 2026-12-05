<?php
include_once("model/mNhapDiem.php");
class clsCNhapDiem
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMNhapDiem();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getBaiThi($maKy, $maNhanSu)
    {
        $p = new clsMNhapDiem();
        return $p->selectBaiThi($maKy, $maNhanSu);
    }
}
