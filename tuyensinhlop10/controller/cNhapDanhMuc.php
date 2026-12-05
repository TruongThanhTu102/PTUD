<?php
include_once("model/mNhapDanhMuc.php");
class clsCNDM
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function read($page, $file)
    {
        return(new clsMNDM())->read($page, $file);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function process($page, $ky, $rows, $preview)
    {
        return(new clsMNDM())->process($page, $ky, $rows, $preview);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function cot($page)
    {
        return(new clsMNDM())->cot($page);
    }
}
