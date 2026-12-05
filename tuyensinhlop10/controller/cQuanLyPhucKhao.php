<?php
include_once("model/mQuanLyPhucKhao.php");
class clsCQLPK
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKy($ns)
    {
        $p = new clsMQLPK();
        return $p->selectKy($ns);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllPK($ns, $ky, $mon = '', $tt = '', $id = '')
    {
        $p = new clsMQLPK();
        return $p->selectAllPK($ns, $ky, $mon, $tt, $id);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getNguoi($ns, $ky, $mon)
    {
        $p = new clsMQLPK();
        return $p->selectNguoi($ns, $ky, $mon);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getDaPC($ns, $ky, $id)
    {
        $p = new clsMQLPK();
        return $p->selectDaPC($ns, $ky, $id);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function update($ns, $ky, $id, $a = null, $b = null)
    {
        $p = new clsMQLPK();
        return $p->mupdate($ns, $ky, $id, $a, $b);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getMonThi()
    {
        $p = new clsMQLPK();
        return $p->selectMonThi();
    }
}
