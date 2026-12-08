<?php
// Điều hướng nghiệp vụ nhập Excel đến đúng Model.
include_once("mTruong.php");
include_once("mHoiDong.php");
include_once("mNhanSu.php");
class clsMHT
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky, $con = null)
    {
        switch ($page) {
            case "truong":
                $p = new clsMTruong();
                return $p->save($page, $data, $ky, $con);
            case "rade":
            case "coithi":
            case "chamthi":
            case "hdpk":
                $p = new clsMHoiDong();
                return $p->save($page, $data, $ky, $con);
            case "nhansu":
                $p = new clsMNhanSu();
                return $p->save($page, $data, $ky, $con);
        }
        throw new Exception("Chức năng nhập không hợp lệ.");
    }
}
