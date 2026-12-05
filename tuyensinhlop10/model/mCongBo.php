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
                        // Bài thi của hồ sơ đã hủy chỉ còn dùng để tra cứu lịch sử.
                        $baiThi = "SELECT b.maBaiThi FROM BaiThi b
                                   JOIN HoSoTuyenSinh hs ON hs.maHoSo=b.maHoSo
                                   WHERE b.maKyTuyenSinh=$k AND hs.trangThai<>'Đã hủy'";
                        if ($row['trangThaiCongBoDiem'] || !$c->query($baiThi)->num_rows ||
                            $c->query($baiThi . " AND b.trangThai<>'Vắng thi' AND b.diemSo IS NULL")->num_rows) {
                            throw new Exception('Điểm chưa đầy đủ hoặc đã công bố.');
                        }
                        $c->query("UPDATE KyTuyenSinh SET trangThaiCongBoDiem=1,ngayCongBoDiem=NOW() WHERE maKyTuyenSinh=$k");
                        break;
                    }
                    if ($row['trangThaiCongBoKetQua']) {
                        throw new Exception('Đã công bố kết quả.');
                    }
                    // Chỉ xử lý kết quả sau khi đến giai đoạn xét tuyển và đã công bố điểm.
                    if (in_array($act, ['result', 'cutoff', 'check'], true)) {
                        if (!$row['trangThaiCongBoDiem'] || strtotime($row['ngayBatDauXetTuyen']) > time()) {
                            throw new Exception('Chưa đến giai đoạn xét tuyển hoặc điểm chưa công bố.');
                        }
                        if ($c->query("SELECT d.maYeuCau FROM DonPhucKhao d JOIN BaiThi b USING(maBaiThi)
                                       JOIN HoSoTuyenSinh hs ON hs.maHoSo=b.maHoSo
                                       WHERE b.maKyTuyenSinh=$k AND hs.trangThai<>'Đã hủy'
                                         AND d.trangThai NOT IN ('Đã hoàn thành','Từ chối')")->num_rows) {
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
                        if (!is_numeric($data['score']) || $data['score'] < 0 || !in_array($data['rank'], ['1', '2', '3'], true)) {
                            throw new Exception('Điểm chuẩn không hợp lệ.');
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
                    if (date('Y-m-d H:i:s') < $row['ngayBatDauXetTuyen'] || !$row['trangThaiCongBoDiem']) {
                        throw new Exception('Chưa đến giai đoạn công bố.');
                    }
                    if (!$c->query("SELECT maNguyenVong FROM NguyenVong WHERE maKyTuyenSinh=$k")->num_rows || $c->query("SELECT n.maNguyenVong FROM NguyenVong n
                       LEFT JOIN KetQuaXetTuyen q USING(maNguyenVong)
                       LEFT JOIN DiemChuan d ON d.maKyTuyenSinh=n.maKyTuyenSinh AND d.maTruong=n.maTruong AND d.thuTuNguyenVong=n.thuTuNguyenVong
                       WHERE n.maKyTuyenSinh=$k AND (q.maKetQua IS NULL OR q.daKiemTra=0 OR d.diemChuan IS NULL)")->num_rows || $c->query("SELECT d.maYeuCau FROM DonPhucKhao d
                       JOIN BaiThi b USING(maBaiThi)
                       JOIN HoSoTuyenSinh hs ON hs.maHoSo=b.maHoSo
                       WHERE b.maKyTuyenSinh=$k AND hs.trangThai<>'Đã hủy'
                         AND d.trangThai NOT IN ('Đã hoàn thành','Từ chối')")->num_rows) {
                        throw new Exception('Kết quả chưa đầy đủ, chưa kiểm tra hoặc còn phúc khảo.');
                    }
                    if ($c->query("SELECT h.maHoSo FROM HoSoTuyenSinh h WHERE h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy' AND h.trangThaiDuThi='Dự thi' AND h.daDuThi=1 AND NOT EXISTS(SELECT 1 FROM NguyenVong n WHERE n.maHoSo=h.maHoSo)")->num_rows) {
                        throw new Exception('Còn thí sinh dự thi chưa có nguyện vọng xét tuyển.');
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
        $k = q($con, $maKy);
        $sql = "SELECT n.maNguyenVong,n.maHoSo,h.soHoSo,t.tenTruong,n.thuTuNguyenVong,q.maKetQua,q.tongDiem,q.ketQua,q.daKiemTra
                FROM NguyenVong n
                JOIN HoSoTuyenSinh h ON h.maHoSo=n.maHoSo
                JOIN TruongTHPT t ON t.maTruong=n.maTruong
                LEFT
                JOIN KetQuaXetTuyen q USING(maNguyenVong)
                WHERE n.maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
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
        $sql = "SELECT t.*
                FROM TruongTHPT t
                JOIN ChiTieuTuyenSinh c USING(maTruong)
                WHERE c.maKyTuyenSinh=$k";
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
