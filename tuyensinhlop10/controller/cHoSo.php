<?php
require_once __DIR__ . '/../model/mHoSo.php';

// UC03: nhận thao tác tra cứu, nhập, sửa và hủy từ View rồi gọi mHoSo.php.
class clsCHS
{
    public const LY_DO_HUY = [
        'Chuyển địa phương',
        'Không còn nhu cầu dự tuyển',
        'Không đủ điều kiện dự tuyển',
        'Lập hồ sơ nhầm',
        'Khác',
    ];

    // Đọc Excel hoặc CSV theo mẫu hồ sơ tuyển sinh.
    public function docTepHoSo($file)
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->docTepHoSo($file);
    }

    // Lấy danh sách hồ sơ theo kỳ và điều kiện tìm kiếm.
    public function layDanhSachHoSo($ky, $ten = '', $maTruong = '')
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->layDanhSachHoSo($ky, $ten, $maTruong);
    }

    // Lấy một hồ sơ theo mã trong kỳ đang chọn.
    public function layHoSoTheoMa($ky, $maHoSo)
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->layDanhSachHoSo($ky, '', '', $maHoSo);
    }
    public function capNhatHoSo($ky, $maHoSo, $duLieu)
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->luuThayDoiHoSo($ky, $maHoSo, $duLieu);
    }

    public function huyHoSo($ky, $maHoSo, $lyDo)
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->luuThayDoiHoSo($ky, $maHoSo, ['lyDoHuy' => $lyDo], true);
    }
    // Duyệt danh sách để xem trước, chưa ghi dữ liệu thật.
    public function kiemTraDanhSachNhap($ky, $rows)
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->kiemTraDanhSachNhap($ky, $rows);
    }
    // Gọi Model tạo hồ sơ từ danh sách đã kiểm tra.
    public function taoHoSoTuDanhSach($ky, $rows, $file)
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->taoHoSoTuDanhSach($ky, $rows, $file);
    }
    // Lấy danh sách trường THCS.
    public function layDanhMucTHCS()
    {
        $modelHoSo = new clsMHS();
        return $modelHoSo->layDanhMucTHCS();
    }
}
