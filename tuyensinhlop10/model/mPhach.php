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
                    $maMon = is_string($data['subject'] ?? null) ? trim($data['subject']) : '';
                    if ($maMon === '' || !isset($v['subject'])) throw new Exception('Chọn môn thi.');
                    $subject = $v['subject'];
                    $loi = $this->loiTaoPhach($c, $k, $subject, true);
                    if ($loi !== '') {
                        throw new Exception($loi);
                    }
                    $ids = array_column($this->baiCanTaoPhach($c, $k, $subject, true), 'maBaiThi');
                    if (!$ids) {
                        throw new Exception('Không còn bài thi chưa chấm cần tạo số phách.');
                    }
                    $tienTo = $this->tienToPhach($c, $k, $maMon);
                    $draft = $data['draft'] ?? $this->sinhPhach($c, $k, $subject, $ids, $maMon);
                    if (array_keys($draft) !== $ids) {
                        throw new Exception('Danh sách bài thi đã thay đổi. Vui lòng tạo lại bản xem trước.');
                    }
                    $daSuDung = $this->phachDaDung($c, $k, $subject);
                    $pattern = '/^' . preg_quote($tienTo, '/') . '[0-9]{3,}$/D';
                    foreach ($draft as $maBai => $soPhach) {
                        if (!is_string($soPhach) || strlen($soPhach) > 20 || !preg_match($pattern, $soPhach) || isset($daSuDung[strtoupper($soPhach)])) {
                            throw new Exception('Số phách không đúng định dạng hoặc đã được sử dụng. Vui lòng tạo lại bản xem trước.');
                        }
                        $daSuDung[strtoupper($soPhach)] = true;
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

    private function loiTaoPhach($con, $ky, $mon, bool $khoa = false): string
    {
        $hienTai = gioHeThongSQL($con);
        $sql = "SELECT k.trangThaiCongBoDiem, l.maMonThi,
                       ($hienTai >= DATE_ADD(TIMESTAMP(l.ngayThi,l.gioBatDau),
                           INTERVAL l.thoiGianLamBai MINUTE)) AS daKetThuc
                FROM KyTuyenSinh k
                LEFT JOIN LichThi l ON l.maKyTuyenSinh=k.maKyTuyenSinh AND l.maMonThi=$mon
                WHERE k.maKyTuyenSinh=$ky";
        $row = $con->query($sql . ($khoa ? ' FOR UPDATE' : ''))->fetch_assoc();
        if (!$row || $row['maMonThi'] === null) {
            return 'Không tìm thấy lịch thi của môn trong kỳ đã chọn.';
        }
        if ($row['trangThaiCongBoDiem']) {
            return 'Điểm thi của kỳ đã công bố. Không thể tạo số phách.';
        }
        if (!$row['daKetThuc']) {
            return 'Buổi thi của môn đã chọn chưa kết thúc.';
        }
        return '';
    }

    public function lyDoKhongTheTaoPhach($maKy, $maMon): string
    {
        $con = (new clsKetNoi())->moketnoi();
        try {
            return $this->loiTaoPhach($con, q($con, $maKy), q($con, $maMon));
        } finally {
            $con->close();
        }
    }

    private function baiCanTaoPhach($c, $ky, $mon, $lock = false): array
    {
        $sql = "SELECT b.maBaiThi FROM BaiThi b JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                WHERE b.maKyTuyenSinh=$ky AND b.maMonThi=$mon AND b.maPhach IS NULL
                  AND b.trangThai='Chưa chấm' AND k.trangThaiCongBoDiem=0 ORDER BY b.maBaiThi";
        return $c->query($sql . ($lock ? ' FOR UPDATE' : ''))->fetch_all(MYSQLI_ASSOC);
    }

    private function phachDaDung($c, $ky, $mon): array
    {
        $rows = $c->query("SELECT maPhach FROM BaiThi WHERE maKyTuyenSinh=$ky AND maMonThi=$mon AND maPhach IS NOT NULL");
        return array_fill_keys(array_map('strtoupper', array_column($rows->fetch_all(MYSQLI_ASSOC), 'maPhach')), true);
    }

    private function tienToPhach($c, string $kySql, string $maMon): string
    {
        $row = $c->query("SELECT namTuyenSinh FROM KyTuyenSinh WHERE maKyTuyenSinh=$kySql")->fetch_assoc();
        if ($row && isset($row['namTuyenSinh'])) {
            $nam2 = sprintf('%02d', ((int)$row['namTuyenSinh']) % 100);
        } elseif (preg_match('/(\d{2})$/', trim($kySql, "'"), $m)) {
            $nam2 = $m[1];
        } else {
            $nam2 = date('y');
        }
        $monCode = strtoupper(preg_replace('/[^A-Za-z0-9]/', '', trim($maMon)));
        return 'P' . $nam2 . $monCode;
    }

    private function sinhPhach($c, $ky, $mon, array $ids, string $maMon): array
    {
        $tienTo = $this->tienToPhach($c, $ky, $maMon);
        $used = $this->phachDaDung($c, $ky, $mon);
        $maxSo = 0;
        $prefixPattern = '/^' . preg_quote($tienTo, '/') . '([0-9]+)$/';
        foreach (array_keys($used) as $existing) {
            if (preg_match($prefixPattern, (string)$existing, $m)) {
                $maxSo = max($maxSo, (int)$m[1]);
            }
        }
        $pool = [];
        $so = $maxSo + 1;
        $total = count($ids);
        while (count($pool) < $total) {
            $phach = $tienTo . str_pad((string)$so, 3, '0', STR_PAD_LEFT);
            $so++;
            if (isset($used[$phach])) {
                continue;
            }
            $used[$phach] = true;
            $pool[] = $phach;
        }
        for ($i = $total - 1; $i > 0; $i--) {
            $j = random_int(0, $i);
            [$pool[$i], $pool[$j]] = [$pool[$j], $pool[$i]];
        }
        $draft = [];
        foreach (array_values($ids) as $idx => $id) {
            $draft[$id] = $pool[$idx];
        }
        return $draft;
    }

    public function xemTruoc($maKy, $maMon): array
    {
        $con = (new clsKetNoi())->moketnoi();
        try {
            $ky = q($con, $maKy);
            $mon = q($con, $maMon);
            $loi = $this->loiTaoPhach($con, $ky, $mon);
            if ($loi !== '') {
                throw new Exception($loi);
            }
            return $this->sinhPhach($con, $ky, $mon, array_column($this->baiCanTaoPhach($con, $ky, $mon), 'maBaiThi'), (string)$maMon);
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
