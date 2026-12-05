<?php
include_once("ketnoi.php");
// UC14 – Xử lý dữ liệu của chức năng này.
class clsMCongBo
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
                case 'congbo':
                    $row = $c->query("SELECT * FROM KyTuyenSinh WHERE maKyTuyenSinh=$k FOR UPDATE")->fetch_assoc();
                    if (!$row) {
                        throw new Exception('Kỳ không tồn tại.');
                    }
                    if ($act === 'publishscore') {
                        if ($row['trangThaiCongBoDiem']) {
                            throw new Exception('Điểm thi đã được công bố.');
                        }
                        $lich = $c->query("SELECT MAX(DATE_ADD(TIMESTAMP(ngayThi,gioBatDau),
                            INTERVAL thoiGianLamBai MINUTE)) AS ketThuc FROM LichThi WHERE maKyTuyenSinh=$k")->fetch_assoc();
                        if (!$lich['ketThuc'] || strtotime($lich['ketThuc']) > time()) {
                            throw new Exception('Chưa kết thúc các buổi thi của kỳ.');
                        }
                        if (!$c->query("SELECT maBaiThi FROM BaiThi WHERE maKyTuyenSinh=$k LIMIT 1")->num_rows ||
                            $c->query("SELECT maBaiThi FROM BaiThi WHERE maKyTuyenSinh=$k
                                AND trangThai<>'Vắng thi' AND (trangThai<>'Đã chấm' OR diemSo IS NULL) LIMIT 1")->num_rows ||
                            $c->query("SELECT h.maHoSo FROM HoSoTuyenSinh h
                                JOIN LichThi l ON l.maKyTuyenSinh=h.maKyTuyenSinh
                                LEFT JOIN BaiThi b ON b.maHoSo=h.maHoSo AND b.maMonThi=l.maMonThi AND b.maKyTuyenSinh=l.maKyTuyenSinh
                                WHERE h.maKyTuyenSinh=$k AND h.daDuThi=1 AND h.trangThai<>'Đã hủy'
                                  AND b.maBaiThi IS NULL LIMIT 1")->num_rows) {
                            throw new Exception('Chưa có đủ bài thi hoặc còn bài thi chưa chấm.');
                        }
                        $c->query("UPDATE KyTuyenSinh SET trangThaiCongBoDiem=1,ngayCongBoDiem=NOW() WHERE maKyTuyenSinh=$k");
                        break;
                    }
                    if ($row['trangThaiCongBoKetQua']) {
                        throw new Exception('Đã công bố kết quả.');
                    }
                    // Chỉ cho phép cập nhật thủ công kết quả, điểm chuẩn hoặc trạng thái kiểm tra khi đủ điều kiện.
                    if (in_array($act, ['result', 'cutoff', 'check'], true)) {
                        if (!$row['trangThaiCongBoDiem'] || strtotime($row['ngayBatDauXetTuyen']) > time()) {
                            throw new Exception('Chưa đến giai đoạn xét tuyển hoặc điểm chưa công bố.');
                        }
                        if ($c->query("SELECT d.maYeuCau FROM DonPhucKhao d JOIN BaiThi b USING(maBaiThi) WHERE b.maKyTuyenSinh=$k AND d.trangThai NOT IN ('Đã hoàn thành','Từ chối')")->num_rows) {
                            throw new Exception('Còn yêu cầu phúc khảo chưa hoàn thành.');
                        }
                    }
                    if ($act === 'result') {
                        if (!is_numeric($data['score']) || $data['score'] < 0 || !in_array($data['result'], ['Đậu', 'Không đậu'], true)) {
                            throw new Exception('Kết quả không hợp lệ.');
                        }
                        $n = $c->query("SELECT * FROM NguyenVong WHERE maNguyenVong=$id AND maKyTuyenSinh=$k")->fetch_assoc();
                        if (!$n) {
                            throw new Exception('Nguyện vọng không hợp lệ.');
                        }
                        $hs = q($c, $n['maHoSo']);
                        $new = q($c, maMoi('KQ'));
                        if ($data['result'] === 'Đậu' && $c->query("SELECT maKetQua FROM KetQuaXetTuyen WHERE maHoSo=$hs AND ketQua='Đậu' AND maNguyenVong<>$id")->num_rows) {
                            throw new Exception('Hồ sơ đã có nguyện vọng trúng tuyển.');
                        }
                        $c->query("INSERT INTO KetQuaXetTuyen(maKetQua,maNguyenVong,maHoSo,tongDiem,ketQua) VALUES($new,$id,$hs,{$v['score']},{$v['result']}) ON DUPLICATE KEY UPDATE tongDiem=VALUES(tongDiem),ketQua=VALUES(ketQua),daKiemTra=0");
                        break;
                    }
                    if ($act === 'cutoff') {
                        if (!is_numeric($data['score'] ?? null) || $data['score'] < 0 || $data['score'] > 999.99 ||
                            !in_array($data['rank'] ?? null, ['1', '2', '3'], true)) {
                            throw new Exception('Điểm chuẩn không hợp lệ.');
                        }
                        if (!$c->query("SELECT maTruong FROM ChiTieuTuyenSinh WHERE maKyTuyenSinh=$k
                            AND maTruong=$id AND trangThai='Đang áp dụng'")->num_rows) {
                            throw new Exception('Trường chưa có chỉ tiêu trong kỳ tuyển sinh.');
                        }
                        $c->query("INSERT INTO DiemChuan VALUES($k,$id,{$v['rank']},{$v['score']}) ON DUPLICATE KEY UPDATE diemChuan=VALUES(diemChuan)");
                        break;
                    }
                    if ($act === 'check') {
                        $c->query("UPDATE KetQuaXetTuyen q
                       JOIN NguyenVong n USING(maNguyenVong)
                       SET q.daKiemTra=1
                       WHERE n.maKyTuyenSinh=$k AND q.maKetQua=$id");
                        break;
                    }
                    if ($act !== 'publish') {
                        throw new Exception('Thao tác công bố không hợp lệ.');
                    }
                    if (!$row['trangThaiCongBoDiem'] || strtotime($row['ngayBatDauXetTuyen']) > time() ||
                        strtotime($row['ngayKetThucPhucKhao']) >= time()) {
                        throw new Exception('Chỉ công bố kết quả sau khi đã công bố điểm, hết hạn phúc khảo và đến giai đoạn xét tuyển.');
                    }
                    if (!$c->query("SELECT maNguyenVong FROM NguyenVong WHERE maKyTuyenSinh=$k")->num_rows) {
                        throw new Exception('Kết quả xét tuyển chưa đầy đủ.');
                    }
                    $ketQuaTinh = $this->tinhKetQuaTuDiemThi($c, $ky);
                    foreach ($ketQuaTinh as $ketQua) {
                        if (!$ketQua['duDiemThi']) {
                            throw new Exception('Điểm thi chưa đầy đủ để tính kết quả xét tuyển.');
                        }
                        if (!$ketQua['duDiemChuan']) {
                            throw new Exception('Chưa có điểm chuẩn cho tất cả nguyện vọng.');
                        }
                    }
                    $c->query("UPDATE KetQuaXetTuyen q
                               JOIN NguyenVong n USING(maNguyenVong)
                               SET q.ketQua='Không đậu',q.daKiemTra=1
                               WHERE n.maKyTuyenSinh=$k");
                    foreach ($ketQuaTinh as $ketQua) {
                        $maKetQua = q($c, maMoi('KQ'));
                        $maNguyenVong = q($c, $ketQua['maNguyenVong']);
                        $maHoSo = q($c, $ketQua['maHoSo']);
                        $tongDiem = q($c, number_format($ketQua['tongDiem'], 2, '.', ''));
                        $ketQuaSql = q($c, $ketQua['ketQua']);
                        $c->query("INSERT INTO KetQuaXetTuyen(maKetQua,maNguyenVong,maHoSo,tongDiem,ketQua,daKiemTra)
                                   VALUES($maKetQua,$maNguyenVong,$maHoSo,$tongDiem,$ketQuaSql,1)
                                   ON DUPLICATE KEY UPDATE tongDiem=VALUES(tongDiem),ketQua=VALUES(ketQua),daKiemTra=1");
                    }
                    if ($c->query("SELECT h.maHoSo FROM HoSoTuyenSinh h WHERE h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy' AND h.trangThaiDuThi='Dự thi' AND h.daDuThi=1 AND NOT EXISTS(SELECT 1 FROM NguyenVong n WHERE n.maHoSo=h.maHoSo)")->num_rows) {
                        throw new Exception('Kết quả xét tuyển chưa đầy đủ.');
                    }
                    if ($c->query("SELECT n.maNguyenVong FROM NguyenVong n
                       LEFT JOIN KetQuaXetTuyen q USING(maNguyenVong)
                       WHERE n.maKyTuyenSinh=$k AND q.maKetQua IS NULL")->num_rows) {
                        throw new Exception('Kết quả xét tuyển chưa đầy đủ.');
                    }
                    if ($c->query("SELECT n.maNguyenVong FROM NguyenVong n
                       JOIN KetQuaXetTuyen q USING(maNguyenVong)
                       LEFT JOIN DiemChuan d ON d.maKyTuyenSinh=n.maKyTuyenSinh AND d.maTruong=n.maTruong AND d.thuTuNguyenVong=n.thuTuNguyenVong
                       WHERE n.maKyTuyenSinh=$k AND (q.daKiemTra=0 OR d.diemChuan IS NULL)")->num_rows) {
                        throw new Exception('Còn kết quả chưa được kiểm tra hoặc thiếu điểm chuẩn.');
                    }
                    if ($c->query("SELECT d.maYeuCau FROM DonPhucKhao d
                       JOIN BaiThi b USING(maBaiThi)
                       WHERE b.maKyTuyenSinh=$k AND d.trangThai NOT IN ('Đã hoàn thành','Từ chối')")->num_rows) {
                        throw new Exception('Còn yêu cầu phúc khảo chưa hoàn thành.');
                    }
                    if ($c->query("SELECT c.maChiTieu FROM v_ChiTieu c WHERE c.maKyTuyenSinh=$k AND c.soDaTuyen>c.soLuongChiTieu")->num_rows) {
                        throw new Exception('Vượt chỉ tiêu.');
                    }
                    $c->query("UPDATE KetQuaXetTuyen q JOIN NguyenVong n USING(maNguyenVong) SET q.trangThai='Đã công bố' WHERE n.maKyTuyenSinh=$k");
                    $c->query("UPDATE KyTuyenSinh SET trangThaiCongBoKetQua=1,ngayCongBoKetQua=NOW() WHERE maKyTuyenSinh=$k");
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
    private function tinhKetQuaTuDiemThi($con, $maKy)
    {
        $k = q($con, $maKy);
        $sql = "SELECT n.maNguyenVong,n.maHoSo,n.maTruong,n.thuTuNguyenVong,
                       h.diemUuTien,h.trangThai AS trangThaiHoSo,h.trangThaiDuThi,
                       s.soThiSinh,s.hoTen,t.tenTruong,d.diemChuan,
                       COUNT(DISTINCT l.maMonThi) AS soMonThi,
                       COUNT(DISTINCT CASE
                           WHEN b.maBaiThi IS NOT NULL
                            AND (b.trangThai='Vắng thi' OR (b.trangThai='Đã chấm' AND b.diemSo IS NOT NULL))
                           THEN l.maMonThi END) AS soMonHoanTat,
                       COALESCE(SUM(CASE
                           WHEN b.trangThai='Đã chấm' AND b.diemSo IS NOT NULL THEN b.diemSo
                           ELSE 0 END),0) AS tongDiemThi,
                       COALESCE(SUM(CASE WHEN b.trangThai='Vắng thi' THEN 1 ELSE 0 END),0) AS soMonVang,
                       q.maKetQua,q.tongDiem AS tongDiemDaLuu,q.ketQua AS ketQuaDaLuu,
                       q.trangThai AS trangThaiDaLuu,k.trangThaiCongBoKetQua
                FROM NguyenVong n
                JOIN HoSoTuyenSinh h ON h.maHoSo=n.maHoSo
                JOIN ThiSinh s ON s.maThiSinh=h.maThiSinh
                JOIN TruongTHPT t ON t.maTruong=n.maTruong
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh=n.maKyTuyenSinh
                LEFT JOIN LichThi l ON l.maKyTuyenSinh=n.maKyTuyenSinh
                LEFT JOIN BaiThi b ON b.maHoSo=n.maHoSo
                    AND b.maKyTuyenSinh=n.maKyTuyenSinh AND b.maMonThi=l.maMonThi
                LEFT JOIN DiemChuan d ON d.maKyTuyenSinh=n.maKyTuyenSinh
                    AND d.maTruong=n.maTruong AND d.thuTuNguyenVong=n.thuTuNguyenVong
                LEFT JOIN KetQuaXetTuyen q ON q.maNguyenVong=n.maNguyenVong
                WHERE n.maKyTuyenSinh=$k
                GROUP BY n.maNguyenVong,n.maHoSo,n.maTruong,n.thuTuNguyenVong,
                         h.diemUuTien,h.trangThai,h.trangThaiDuThi,
                         s.soThiSinh,s.hoTen,t.tenTruong,d.diemChuan,
                         q.maKetQua,q.tongDiem,q.ketQua,q.trangThai,k.trangThaiCongBoKetQua
                ORDER BY n.maHoSo,n.thuTuNguyenVong";
        $result = $con->query($sql);
        $byHoSo = [];
        while ($row = $result->fetch_assoc()) {
            $byHoSo[$row['maHoSo']][] = $row;
        }

        $rows = [];
        foreach ($byHoSo as $nguyenVongs) {
            $dauTien = $nguyenVongs[0];
            $duDiemThi = (int)$dauTien['soMonThi'] > 0
                && (int)$dauTien['soMonThi'] === (int)$dauTien['soMonHoanTat'];
            $tongDiem = $duDiemThi
                ? round((float)$dauTien['tongDiemThi'] + (float)$dauTien['diemUuTien'], 2)
                : null;
            $duDiemChuan = true;
            foreach ($nguyenVongs as $nguyenVong) {
                if ($nguyenVong['diemChuan'] === null) {
                    $duDiemChuan = false;
                    break;
                }
            }

            $nguyenVongTrungTuyen = null;
            if ($duDiemThi && $duDiemChuan
                && $dauTien['trangThaiHoSo'] !== 'Đã hủy'
                && $dauTien['trangThaiDuThi'] === 'Dự thi'
                && (int)$dauTien['soMonVang'] === 0) {
                foreach ($nguyenVongs as $nguyenVong) {
                    if ($tongDiem >= (float)$nguyenVong['diemChuan']) {
                        $nguyenVongTrungTuyen = $nguyenVong['maNguyenVong'];
                        break;
                    }
                }
            }

            foreach ($nguyenVongs as $nguyenVong) {
                $tinhKetQua = $duDiemThi && $duDiemChuan;
                $rows[] = [
                    'maNguyenVong' => $nguyenVong['maNguyenVong'],
                    'maHoSo' => $nguyenVong['maHoSo'],
                    'soThiSinh' => $nguyenVong['soThiSinh'],
                    'hoTen' => $nguyenVong['hoTen'],
                    'tenTruong' => $nguyenVong['tenTruong'],
                    'thuTuNguyenVong' => $nguyenVong['thuTuNguyenVong'],
                    'tongDiem' => $nguyenVong['trangThaiCongBoKetQua'] ? $nguyenVong['tongDiemDaLuu'] : $tongDiem,
                    'ketQua' => $nguyenVong['trangThaiCongBoKetQua'] ? $nguyenVong['ketQuaDaLuu'] : ($tinhKetQua
                        ? ($nguyenVongTrungTuyen === $nguyenVong['maNguyenVong'] ? 'Đậu' : 'Không đậu')
                        : null),
                    'diemChuan' => $nguyenVong['diemChuan'],
                    'trangThai' => $nguyenVong['trangThaiDaLuu'] ?? 'Chưa công bố',
                    'maKetQua' => $nguyenVong['maKetQua'],
                    'duDiemThi' => $duDiemThi,
                    'duDiemChuan' => $duDiemChuan,
                ];
            }
        }
        return $rows;
    }

    // Lấy các kỳ thuộc phạm vi quản lý.
    public function selectKy($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT *
                FROM KyTuyenSinh
                WHERE maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllKQ($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        try {
            return $this->tinhKetQuaTuDiemThi($con, $maKy);
        } finally {
            $p->dongketnoi($con);
        }
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectNguyenVong($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT n.maNguyenVong,h.soHoSo,t.tenTruong AS ten
                FROM NguyenVong n
                JOIN HoSoTuyenSinh h ON h.maHoSo=n.maHoSo
                JOIN TruongTHPT t ON t.maTruong=n.maTruong
                WHERE n.maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectTruong($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT t.maTruong,t.tenTruong,
                       MAX(CASE WHEN d.thuTuNguyenVong=1 THEN d.diemChuan END) AS nv1,
                       MAX(CASE WHEN d.thuTuNguyenVong=2 THEN d.diemChuan END) AS nv2,
                       MAX(CASE WHEN d.thuTuNguyenVong=3 THEN d.diemChuan END) AS nv3
                FROM TruongTHPT t
                JOIN ChiTieuTuyenSinh c USING(maTruong)
                LEFT JOIN DiemChuan d ON d.maKyTuyenSinh=c.maKyTuyenSinh AND d.maTruong=t.maTruong
                WHERE c.maKyTuyenSinh=$k AND c.trangThai='Đang áp dụng'
                GROUP BY t.maTruong,t.tenTruong
                ORDER BY t.tenTruong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Đọc kết quả đã được công bố của chính thí sinh, không tính lại điểm.
    public function selectKetQua($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT q.maKetQua,h.soHoSo,q.ketQua AS ten
                FROM KetQuaXetTuyen q
                JOIN NguyenVong n USING(maNguyenVong)
                JOIN HoSoTuyenSinh h ON h.maHoSo=n.maHoSo
                WHERE n.maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
