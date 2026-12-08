<?php
include_once("model/mDangKyPhucKhao.php");
// UC08: chuyển yêu cầu xem môn thi và gửi đơn từ View sang mDangKyPhucKhao.php.
class clsCDKPK
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getMonThi($ts, $ky)
    {
        $p = new clsMDKPK();
        return $p->selectMonThi($ts, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function insert($ts, $ky, $mon, $lydo)
    {
        $p = new clsMDKPK();
        return $p->insertPK($ts, $ky, $mon, $lydo);
    }
}
