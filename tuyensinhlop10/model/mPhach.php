<?php
include_once("ketnoi.php");
// UC17 – Xử lý dữ liệu của chức năng này.
class clsMPhach
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function save($page, $data, $ky, $conn = null)
    {
        $p = new clsKetNoi();
        $c = $conn ?? $p->moketnoi();
        if (!$conn) {
            $c->begin_transaction();
        }
        try {
            $k = q($c, $ky);
            $v = [];
            foreach ($data as $key => $value) if (is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'phach':
                    $rows = $c->query("SELECT b.maBaiThi FROM BaiThi b
                       JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                       WHERE b.maKyTuyenSinh=$k AND b.maMonThi={$v['subject']} AND b.maPhach IS NULL AND b.trangThai<>'Vắng thi' AND k.trangThaiCongBoDiem=0 FOR UPDATE");
                    if (!$rows->num_rows) {
                        throw new Exception('Không có bài cần tạo phách.');
                    }
                    while ($r = $rows->fetch_assoc()) {
                        $id = q($c, $r['maBaiThi']);
                        $ph = q($c, maMoi('P'));
                        $c->query("UPDATE BaiThi SET maPhach=$ph WHERE maBaiThi=$id");
                    }
                    break;
                default:
                    throw new Exception('Thao tác không hợp lệ.');
            }
            nhatKy($c, $page . ' - ' . $act, 'NghiepVu', $data['id'] ?? $ky);
            if (!$conn) {
                $c->commit();
            }
            return true;
        } catch (Throwable $e) {
            if (!$conn) {
                $c->rollback();
            }
            throw $e;
        } finally {
            if (!$conn) {
                $c->close();
            }
        }
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllPhach($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT maBaiThi,maMonThi,maPhach,trangThai
                FROM BaiThi
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Tra cứu bài thi theo số phách trong kỳ tuyển sinh đang chọn.
    public function selectPhachTheoSo($maKy, $maPhach)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $phach = q($con, trim($maPhach));
        $sql = "SELECT maBaiThi,maMonThi,maPhach,trangThai
                FROM BaiThi
                WHERE maKyTuyenSinh=$k
                  AND maPhach=$phach
                LIMIT 1";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Lấy thông tin môn thi từ database.
    public function selectMonThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT m.*
                FROM MonThi m
                JOIN LichThi l USING(maMonThi)
                WHERE l.maKyTuyenSinh=$k
                ORDER BY m.tenMonThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
