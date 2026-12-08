<?php
include_once("model/mKetQuaXetTuyen.php");
// UC09: chuyển mã thí sinh và kỳ được chọn sang Model để đọc kết quả.
class clsCKQXT
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKetQua($ts, $ky)
    {
        $p = new clsMKQXT();
        return $p->selectKetQua($ts, $ky);
    }
}
