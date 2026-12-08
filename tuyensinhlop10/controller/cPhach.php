<?php
include_once("model/mPhach.php");
class clsCPhach
{
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        $p = new clsMPhach();
        return $p->save($page, $data, $ky);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllPhach($maKy, $maMon = '')
    {
        $p = new clsMPhach();
        return $p->selectAllPhach($maKy, $maMon);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getMonThi($maKy)
    {
        $p = new clsMPhach();
        return $p->selectMonThi($maKy);
    }
    public function getPhachTheoSo($maKy, $maPhach)
    {
        $p = new clsMPhach();
        return $p->selectPhachTheoSo($maKy, $maPhach);
    }

    public function xemTruoc($maKy, $maMon): array
    {
        return (new clsMPhach())->xemTruoc($maKy, $maMon);
    }

    public function lyDoKhongTheTaoPhach($maKy, $maMon): string
    {
        return (new clsMPhach())->lyDoKhongTheTaoPhach($maKy, $maMon);
    }
}
