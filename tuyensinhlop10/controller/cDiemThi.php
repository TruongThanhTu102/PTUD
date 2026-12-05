<?php
include_once("model/mDiemThi.php");
class clsCDiemThi
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMDiemThi();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllDiemThi($maKy)
    {
        $p = new clsMDiemThi();
        return $p->selectAllDiemThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDiemThi($maKy)
    {
        $p = new clsMDiemThi();
        return $p->selectDiemThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getPhongThi($maKy)
    {
        $p = new clsMDiemThi();
        return $p->selectPhongThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getTruongTHPT()
    {
        $p = new clsMDiemThi();
        return $p->selectTruongTHPT();
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getMonThi($maKy)
    {
        $p = new clsMDiemThi();
        return $p->selectMonThi($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getHoSoDuThi($maKy)
    {
        $p = new clsMDiemThi();
        return $p->selectHoSoDuThi($maKy);
    }
    public function readCSV($file)
    {
        $p = new clsMDiemThi();
        return $p->readCSV($file);
    }
    public function processCSV($ky, $rows, $preview = true)
    {
        $p = new clsMDiemThi();
        return $p->processCSV($ky, $rows, $preview);
    }
}
