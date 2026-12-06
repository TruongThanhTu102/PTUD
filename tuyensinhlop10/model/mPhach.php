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
                    if (!isset($v['subject'])) throw new Exception('Chọn môn thi.');
                    $subject = $v['subject'];
                    $ids = array_column($this->baiCanTaoPhach($c, $k, $subject, true), 'maBaiThi');
                    if (!$ids) {
                        throw new Exception('Không có bài cần tạo phách.');
                    }
                    $draft = $data['draft'] ?? $this->sinhPhach($c, $k, $subject, $ids);
                    if (array_keys($draft) !== $ids) {
                        throw new Exception('Danh sách bài thi đã thay đổi. Vui lòng tạo lại bản xem trước.');
                    }
                    $daSuDung = $this->phachDaDung($c, $k, $subject);
                    foreach ($draft as $maBai => $soPhach) {
                        if (!is_string($soPhach) || !preg_match('/^P[0-9A-F]{16}$/D', $soPhach) || isset($daSuDung[$soPhach])) {
                            throw new Exception('Số phách đã được sử dụng. Vui lòng tạo lại bản xem trước.');
                        }
                        $daSuDung[$soPhach] = true;
                        $id = q($c, $maBai);
                        $ph = q($c, $soPhach);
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
    private function baiCanTaoPhach($c, $ky, $mon, $lock = false): array
    {
        $sql = "SELECT b.maBaiThi FROM BaiThi b JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                WHERE b.maKyTuyenSinh=$ky AND b.maMonThi=$mon AND b.maPhach IS NULL
                  AND b.trangThai<>'Vắng thi' AND k.trangThaiCongBoDiem=0 ORDER BY b.maBaiThi";
        return $c->query($sql . ($lock ? ' FOR UPDATE' : ''))->fetch_all(MYSQLI_ASSOC);
    }

    private function phachDaDung($c, $ky, $mon): array
    {
        $rows = $c->query("SELECT maPhach FROM BaiThi WHERE maKyTuyenSinh=$ky AND maMonThi=$mon AND maPhach IS NOT NULL");
        return array_fill_keys(array_map('strtoupper', array_column($rows->fetch_all(MYSQLI_ASSOC), 'maPhach')), true);
    }

    private function sinhPhach($c, $ky, $mon, array $ids): array
    {
        $used = $this->phachDaDung($c, $ky, $mon);
        $draft = [];
        foreach ($ids as $id) {
            do {
                $phach = maMoi('P');
            } while (isset($used[$phach]));
            $used[$phach] = true;
            $draft[$id] = $phach;
        }
        return $draft;
    }

    public function xemTruoc($maKy, $maMon): array
    {
        $con = (new clsKetNoi())->moketnoi();
        try {
            $ky = q($con, $maKy);
            $mon = q($con, $maMon);
            return $this->sinhPhach($con, $ky, $mon, array_column($this->baiCanTaoPhach($con, $ky, $mon), 'maBaiThi'));
        } finally {
            $con->close();
        }
    }

    public function selectAllPhach($maKy, $maMon = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $where = $maMon === '' ? '' : ' AND b.maMonThi=' . q($con, $maMon);
        $sql = "SELECT b.maBaiThi,b.maMonThi,m.tenMonThi,b.maPhach,b.trangThai
                FROM BaiThi b JOIN MonThi m USING(maMonThi)
                WHERE b.maKyTuyenSinh=$k$where ORDER BY m.tenMonThi,b.maBaiThi";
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
        $sql = "SELECT b.maBaiThi,b.maMonThi,m.tenMonThi,b.maPhach,b.trangThai
                FROM BaiThi b JOIN MonThi m USING(maMonThi)
                WHERE b.maKyTuyenSinh=$k AND b.maPhach=$phach ORDER BY m.tenMonThi";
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
