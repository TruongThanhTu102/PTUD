<?php
include_once("model/mChiTieu.php");
// UC12: chuyển yêu cầu xem và lưu chỉ tiêu từ View sang mChiTieu.php.
class clsCCT
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllCT($ky)
    {
        $p = new clsMCT();
        return $p->selectAllCT($ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function update($ky, $tr, $sl)
    {
        $p = new clsMCT();
        return $p->mupdate($ky, $tr, $sl);
    }
}
