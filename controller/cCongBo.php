<?php
include_once("model/mCongBo.php");
class clsCCongBo
{
    private bool $coQuyen;

    public function __construct($vaiTro, array $quyen)
    {
        $this->coQuyen = $vaiTro === 'SO' && in_array('UC14', $quyen, true);
    }

    public function coQuyenCongBo(): bool
    {
        return $this->coQuyen;
    }

    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function save($page, $data, $ky)
    {
        if (!$this->coQuyen) {
            throw new Exception('Bạn không có quyền công bố.');
        }
        if (in_array($data['act'] ?? '', ['publishscore', 'publish', 'resettest'], true)
            && ($ky === '' || ($data['kyCongBo'] ?? null) !== $ky || ($_GET['ky'] ?? null) !== $ky)) {
            throw new Exception('Kỳ tuyển sinh không hợp lệ. Vui lòng chọn lại kỳ cần thao tác.');
        }
        $p = new clsMCongBo();
        return $p->save($page, $data, $ky);
    }

    public function kiemTraCongBo($maKy, $ky, $ketQua)
    {
        $p = new clsMCongBo();
        return $p->kiemTraCongBo($maKy, $ky, $ketQua);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKy($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectKy($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getAllKQ($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectAllKQ($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getNguyenVong($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectNguyenVong($maKy);
    }
    // Gọi phương thức Model tương ứng và trả kết quả về View.
    public function getKetQua($maKy)
    {
        $p = new clsMCongBo();
        return $p->selectKetQua($maKy);
    }
}
