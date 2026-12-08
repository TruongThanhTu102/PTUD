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
    public function getMonThi($maKy, $maNhanSu)
    {
        $p = new clsMNhapDiem();
        return $p->selectMonThi($maKy, $maNhanSu);
    }
    public function getKy($maNhanSu)
    {
        return (new clsMNhapDiem())->selectKy($maNhanSu);
    }
    public function getPhongThi($maKy, $maNhanSu, $maMonThi)
    {
        $p = new clsMNhapDiem();
        return $p->selectPhongThi($maKy, $maNhanSu, $maMonThi);
    }
    public function getBaiThi($maKy, $maNhanSu, $maMonThi, $maPhongThi)
    {
        $p = new clsMNhapDiem();
        return $p->selectBaiThi($maKy, $maNhanSu, $maMonThi, $maPhongThi);
    }
}
