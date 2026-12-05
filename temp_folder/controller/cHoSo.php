<?php
include_once("model/mHoSo.php");
class clsCHS
{
    // Đọc file CSV và kiểm tra đúng mẫu trước khi trả mảng dữ liệu.
    public function docCSV($file)
    {
        $p = new clsMHS();
        return $p->docCSV($file);
    }

    // Lấy danh sách hồ sơ theo kỳ và điều kiện tìm kiếm.
    public function getAllHS($ky, $ten = '', $tr = '', $id = '')
    {
        $p = new clsMHS();
        return $p->selectAllHS($ky, $ten, $tr, $id);
    }
    // Gọi Model để sửa hoặc xóa hồ sơ.
    public function update($ky, $id, $data, $xoa = false)
    {
        $p = new clsMHS();
        return $p->mupdate($ky, $id, $data, $xoa);
    }
    // Duyệt danh sách để xem trước, chưa ghi dữ liệu thật.
    public function preview($ky, $rows)
    {
        $p = new clsMHS();
        return $p->preview($ky, $rows);
    }
    // Gọi Model tạo hồ sơ từ danh sách đã kiểm tra.
    public function insert($ky, $rows, $file)
    {
        $p = new clsMHS();
        return $p->insertHS($ky, $rows, $file);
    }
    // Lấy danh sách trường THCS.
    public function getTruongTHCS()
    {
        $p = new clsMHS();
        return $p->selectTruongTHCS();
    }
}
