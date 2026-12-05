<?php
include_once("model/mKetQuaXetTuyen.php");
class clsCKQXT
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKetQua($ts, $ky)
    {
        $p = new clsMKQXT();
        return $p->selectKetQua($ts, $ky);
    }
}
