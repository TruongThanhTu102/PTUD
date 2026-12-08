<?php
include_once("ketnoi.php");
// UC15, UC20, UC21, UC24 – Xử lý dữ liệu của chức năng này.
class clsMHoiDong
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
                case 'rade':
                case 'coithi':
                case 'chamthi':
                case 'hdpk':
                    $types = ['rade' => ['Ra đề','HDRD'], 'coithi' => ['Coi thi','HDCT'],
                        'chamthi' => ['Chấm thi','HDCH'], 'hdpk' => ['Phúc khảo','HDPK']];
                    [$label, $prefix] = $types[$page];
                    $type = q($c, $label);
                    $kyTuyenSinh = $c->query("SELECT namTuyenSinh,namHoc FROM KyTuyenSinh WHERE maKyTuyenSinh=$k FOR UPDATE")->fetch_assoc();
                    if (!$kyTuyenSinh) {
                        throw new Exception('Chọn kỳ tuyển sinh hợp lệ.');
                    }
                    if ($act === 'pair') {
                        throw new Exception('Phân công từng bài phúc khảo thuộc UC23.');
                    }
                    if ($act === 'council') {
                        throw new Exception('Hội đồng được thiết lập khi lưu phân công theo năm học.');
                    }
                    if ($act === 'scope') {
                        if ($page !== 'chamthi') {
                            throw new Exception('Sai chức năng.');
                        }
                        $c->query("INSERT INTO PhamViCham SELECT p.maPhanCong,b.maBaiThi FROM PhanCong p
                       JOIN HoiDong h USING(maHoiDong)
                       JOIN BaiThi b ON b.maKyTuyenSinh=p.maKyTuyenSinh AND b.maMonThi=p.maMonThi
                       WHERE p.maPhanCong=$id AND p.maKyTuyenSinh=$k AND h.loaiHoiDong=$type
                         AND h.trangThai='Đang hoạt động' AND p.trangThai<>'Đã hủy'
                         AND b.maBaiThi={$v['paper']} AND (p.maPhongThi IS NULL OR p.maPhongThi=b.maPhongThi)");
                        if (!$c->affected_rows) {
                            throw new Exception('Phạm vi không hợp lệ.');
                        }
                        break;
                    }
                    if ($act === 'cancel') {
                        if ($c->query("SELECT maYeuCau FROM PhanCongPhucKhao WHERE maPhanCong=$id")->num_rows) {
                            throw new Exception('Phân công đang được sử dụng trong phúc khảo.');
                        }
                        $c->query("UPDATE PhanCong p
                       JOIN HoiDong h USING(maHoiDong)
                       SET p.trangThai='Đã hủy'
                       WHERE p.maPhanCong=$id AND p.maKyTuyenSinh=$k AND h.loaiHoiDong=$type");
                        if (!$c->affected_rows) {
                            throw new Exception('Không tìm thấy phân công hoặc đã hủy.');
                        }
                        break;
                    }
                    if (!in_array($act, ['assign', 'update'], true) ||
                        !isset($v['staff'], $v['subject'], $v['role']) ||
                        trim($data['role']) === '' || doDai(trim($data['role'])) > 100) {
                        throw new Exception($page === 'chamthi' ? 'Chọn giáo viên, môn chấm và nhập vai trò hợp lệ.' :
                            'Chọn cán bộ, môn thi và nhập vai trò hợp lệ.');
                    }
                    $phanCongCu = null;
                    if ($act === 'update') {
                        $phanCongCu = $c->query("SELECT p.maHoiDong,p.maNhanSu,p.maMonThi,p.maPhongThi FROM PhanCong p
                           JOIN HoiDong h USING(maHoiDong)
                           WHERE p.maPhanCong=$id AND p.maKyTuyenSinh=$k AND h.loaiHoiDong=$type AND p.trangThai<>'Đã hủy'")->fetch_assoc();
                        if (!$phanCongCu) throw new Exception('Phân công không tồn tại.');
                    }
                    if ($page !== 'coithi' && !$c->query("SELECT 1 FROM LichThi WHERE maKyTuyenSinh=$k AND maMonThi={$v['subject']}")->num_rows) {
                        throw new Exception('Môn thi chưa có lịch trong năm học đã chọn.');
                    }
                    $v['council'] = q($c, $phanCongCu['maHoiDong'] ??
                        $this->layHoacTaoHoiDong($c, $k, $label, $prefix, $kyTuyenSinh));
                    $maPhong = is_string($data['room'] ?? null) ? trim($data['room']) : '';
                    $room = $maPhong !== '' ? $v['room'] : 'NULL';
                    $site = 'NULL';
                    if (in_array($page, ['coithi', 'chamthi'])) {
                        if ($room === 'NULL') {
                            throw new Exception('Chọn phòng thi.');
                        }
                        $r = $c->query("SELECT maDiemThi FROM PhongThi WHERE maPhongThi=$room AND maKyTuyenSinh=$k AND trangThai='Hoạt động'")->fetch_assoc();
                        if (!$r) {
                            throw new Exception('Phòng thi không hợp lệ.');
                        }
                        $site = q($c, $r['maDiemThi']);
                    }
                    if ($page === 'coithi') {
                        $hienTai = gioHeThongSQL($c);
                        $lich = $c->query("SELECT TIMESTAMP(ngayThi,gioBatDau) AS batDau,
                            DATE_ADD(TIMESTAMP(ngayThi,gioBatDau),INTERVAL thoiGianLamBai MINUTE) AS ketThuc
                            FROM LichThi WHERE maKyTuyenSinh=$k AND maMonThi={$v['subject']}
                            AND DATE_ADD(TIMESTAMP(ngayThi,gioBatDau),INTERVAL thoiGianLamBai MINUTE)<=$hienTai")->fetch_assoc();
                        if (!$lich) {
                            throw new Exception('Buổi thi chưa kết thúc hoặc không tồn tại.');
                        }
                        $gv = $c->query("SELECT maNhanSu FROM NhanSu WHERE maNhanSu={$v['staff']} AND trangThaiHoatDong='Đang hoạt động' FOR UPDATE");
                        if (!$gv->num_rows) {
                            throw new Exception('Nhân sự không hợp lệ.');
                        }
                    }
                    if (!$c->query("SELECT maHoiDong FROM HoiDong
                       WHERE maHoiDong={$v['council']} AND maKyTuyenSinh=$k AND loaiHoiDong=$type AND trangThai='Đang hoạt động'")->num_rows) {
                        throw new Exception('Hội đồng không hợp lệ.');
                    }
                    if (!$c->query("SELECT n.maNhanSu FROM NhanSu n
                       JOIN ChuyenMon cm USING(maChuyenMon)
                       JOIN MonThi m ON m.tenMonThi=cm.tenChuyenMon
                       WHERE n.maNhanSu={$v['staff']} AND n.trangThaiHoatDong='Đang hoạt động' AND m.maMonThi={$v['subject']}")->num_rows && $page !== 'coithi') {
                        throw new Exception('Chuyên môn không phù hợp.');
                    }
                    $giuPhanCong = $phanCongCu && strcasecmp($phanCongCu['maNhanSu'], trim($data['staff'])) === 0 &&
                        strcasecmp($phanCongCu['maMonThi'], trim($data['subject'])) === 0 &&
                        strcasecmp($phanCongCu['maPhongThi'] ?? '', $maPhong) === 0;
                    $phamViTrung = $giuPhanCong ? "maHoiDong={$v['council']}" :
                        "maKyTuyenSinh=$k AND maHoiDong IN (SELECT maHoiDong FROM HoiDong WHERE maKyTuyenSinh=$k AND loaiHoiDong=$type)";
                    $boQuaDongSua = $act === 'update' ? " AND maPhanCong<>$id" : '';
                    if ($c->query("SELECT maPhanCong FROM PhanCong
                       WHERE $phamViTrung AND maNhanSu={$v['staff']} AND maMonThi={$v['subject']} AND maPhongThi <=> $room AND trangThai<>'Đã hủy'$boQuaDongSua")->num_rows) {
                        throw new Exception('Phân công đã tồn tại.');
                    }
                    if ($page === 'coithi') {
                        $start = q($c, $lich['batDau']);
                        $end = q($c, $lich['ketThuc']);
                        if ($c->query("SELECT p.maPhanCong FROM PhanCong p JOIN HoiDong h USING(maHoiDong)
                            JOIN LichThi l ON l.maKyTuyenSinh=p.maKyTuyenSinh AND l.maMonThi=p.maMonThi
                            WHERE p.maNhanSu={$v['staff']} AND h.loaiHoiDong='Coi thi'
                              AND p.trangThai<>'Đã hủy'$boQuaDongSua
                              AND TIMESTAMP(l.ngayThi,l.gioBatDau)<$end
                              AND DATE_ADD(TIMESTAMP(l.ngayThi,l.gioBatDau),INTERVAL l.thoiGianLamBai MINUTE)>$start
                            LIMIT 1 FOR UPDATE")->num_rows) {
                            throw new Exception('Cán bộ đã có phân công coi thi trùng thời gian.');
                        }
                    }
                    if ($act === 'update') {
                        if ($c->query("SELECT maYeuCau FROM PhanCongPhucKhao WHERE maPhanCong=$id")->num_rows) {
                            throw new Exception('Phân công đã gắn bài phúc khảo.');
                        }
                        $c->query("DELETE FROM PhamViCham WHERE maPhanCong=$id");
                        $c->query("UPDATE PhanCong
                       SET maHoiDong={$v['council']},maNhanSu={$v['staff']},maMonThi={$v['subject']},maPhongThi=$room,maDiemThi=$site,vaiTro={$v['role']}
                       WHERE maPhanCong=$id");
                    } else {
                        $id = q($c, maTuanTu($c, 'PhanCong', 'maPhanCong', 'PC'));
                        $gioPhanCong = gioHeThongSQL($c);
                        $c->query("INSERT INTO PhanCong(maPhanCong,maHoiDong,maKyTuyenSinh,maNhanSu,maMonThi,maPhongThi,maDiemThi,vaiTro,ngayPhanCong) VALUES($id,{$v['council']},$k,{$v['staff']},{$v['subject']},$room,$site,{$v['role']},$gioPhanCong)");
                    }
                    if ($page === 'chamthi') {
                        $c->query("INSERT INTO PhamViCham SELECT $id,maBaiThi FROM BaiThi
                       WHERE maKyTuyenSinh=$k AND maMonThi={$v['subject']} AND maPhongThi=$room");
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
    // Kỳ tuyển sinh đã được khóa trong giao dịch đang lưu phân công.
    private function layHoacTaoHoiDong(mysqli $c, string $ky, string $loai, string $tienTo, array $kyTuyenSinh): string
    {
        $type = q($c, $loai);
        $row = $c->query("SELECT maHoiDong FROM HoiDong WHERE maKyTuyenSinh=$ky
            AND loaiHoiDong=$type AND trangThai='Đang hoạt động'
            ORDER BY ngayThanhLap,maHoiDong LIMIT 1")->fetch_assoc();
        if ($row) return $row['maHoiDong'];

        $ma = maTuanTu($c, 'HoiDong', 'maHoiDong', $tienTo);
        $id = q($c, $ma);
        $ten = q($c, 'Hội đồng ' . (function_exists('mb_strtolower') ? mb_strtolower($loai, 'UTF-8') : strtolower($loai)) . ' - ' . nhanNamHoc($kyTuyenSinh));
        $ngayThanhLap = q($c, DongHoHeThong::hienTai()->format('Y-m-d'));
        $c->query("INSERT INTO HoiDong(maHoiDong,maKyTuyenSinh,tenHoiDong,loaiHoiDong,ngayThanhLap)
            VALUES($id,$ky,$ten,$type,$ngayThanhLap)");
        return $ma;
    }

    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectPhanCong($maKy, $loaiHoiDong, $maMonThi = '', $chiDangHoatDong = false, array $filters = [])
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $loai = q($con, $loaiHoiDong);
        $mon = $maMonThi !== '' ? ' AND p.maMonThi=' . q($con, $maMonThi) : '';
        $trangThai = $chiDangHoatDong ? " AND p.trangThai<>'Đã hủy'" : '';
        $where = '';
        foreach (['site' => 'p.maDiemThi', 'room' => 'p.maPhongThi', 'session' => 'l.buoiThi', 'member' => 'p.maNhanSu'] as $filter => $column) {
            if (($filters[$filter] ?? '') !== '') $where .= ' AND ' . $column . '=' . q($con, $filters[$filter]);
        }
        $sql = "SELECT p.*,h.tenHoiDong,n.hoTen,n.maChuyenMon,m.tenMonThi,r.tenPhongThi,
                       d.tenDiemThi,l.ngayThi,l.gioBatDau,l.buoiThi,
                       (SELECT GROUP_CONCAT(b.maPhach ORDER BY b.maPhach SEPARATOR ', ')
                        FROM PhanCongPhucKhao x JOIN DonPhucKhao dk USING(maYeuCau) JOIN BaiThi b USING(maBaiThi)
                        WHERE x.maPhanCong=p.maPhanCong) AS soPhachDaPhanCong
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                JOIN NhanSu n USING(maNhanSu)
                JOIN MonThi m USING(maMonThi)
                LEFT JOIN PhongThi r ON r.maPhongThi=p.maPhongThi AND r.maKyTuyenSinh=p.maKyTuyenSinh
                LEFT JOIN DiemThi d ON d.maDiemThi=p.maDiemThi AND d.maKyTuyenSinh=p.maKyTuyenSinh
                LEFT JOIN LichThi l ON l.maMonThi=p.maMonThi AND l.maKyTuyenSinh=p.maKyTuyenSinh
                WHERE p.maKyTuyenSinh=$k AND h.loaiHoiDong=$loai$mon$trangThai$where
                ORDER BY n.hoTen,m.tenMonThi,r.tenPhongThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Lấy thông tin thành viên và các môn được phân công ra đề.
    public function selectPhanCongRaDeNhanSu($maKy, $maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $sql = "SELECT DISTINCT p.maNhanSu,n.hoTen,p.maMonThi,m.tenMonThi
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                JOIN NhanSu n USING(maNhanSu)
                JOIN MonThi m USING(maMonThi)
                WHERE p.maKyTuyenSinh=$k AND p.maNhanSu=$ns
                  AND h.loaiHoiDong='Ra đề' AND p.trangThai<>'Đã hủy'
                ORDER BY m.tenMonThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Lấy thông tin giáo viên chấm và các môn, phòng được phân công.
    public function selectPhanCongChamThiNhanSu($maKy, $maNhanSu)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $ns = q($con, $maNhanSu);
        $sql = "SELECT DISTINCT p.maNhanSu,n.hoTen,p.maMonThi,m.tenMonThi,p.maDiemThi,d.tenDiemThi,p.maPhongThi,r.tenPhongThi
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                JOIN NhanSu n USING(maNhanSu)
                JOIN MonThi m USING(maMonThi)
                LEFT JOIN PhongThi r ON r.maPhongThi=p.maPhongThi AND r.maKyTuyenSinh=p.maKyTuyenSinh
                LEFT JOIN DiemThi d ON d.maDiemThi=p.maDiemThi AND d.maKyTuyenSinh=p.maKyTuyenSinh
                WHERE p.maKyTuyenSinh=$k AND p.maNhanSu=$ns
                  AND h.loaiHoiDong='Chấm thi' AND p.trangThai<>'Đã hủy'
                ORDER BY m.tenMonThi,r.tenPhongThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectNhanSu()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = "SELECT n.*,cm.tenChuyenMon
                FROM NhanSu n
                LEFT JOIN ChuyenMon cm USING(maChuyenMon)
                WHERE n.trangThaiHoatDong='Đang hoạt động'";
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
        $sql = "SELECT DISTINCT m.*,cm.maChuyenMon
                FROM MonThi m
                JOIN LichThi l USING(maMonThi)
                LEFT JOIN ChuyenMon cm ON cm.tenChuyenMon=m.tenMonThi
                WHERE l.maKyTuyenSinh=$k
                ORDER BY m.tenMonThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectPhongThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT p.*,d.tenDiemThi FROM PhongThi p
                JOIN DiemThi d ON d.maDiemThi=p.maDiemThi AND d.maKyTuyenSinh=p.maKyTuyenSinh
                WHERE p.maKyTuyenSinh=$k ORDER BY d.tenDiemThi,p.tenPhongThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectBaiThi($maKy, $maPhanCong = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $scope = '';
        if ($maPhanCong !== '') {
            $pc = q($con, $maPhanCong);
            $scope = " AND EXISTS(SELECT 1 FROM PhanCong p JOIN HoiDong h USING(maHoiDong)
                            WHERE p.maPhanCong=$pc AND p.maKyTuyenSinh=b.maKyTuyenSinh
                              AND p.maMonThi=b.maMonThi AND (p.maPhongThi IS NULL OR p.maPhongThi=b.maPhongThi)
                              AND p.trangThai<>'Đã hủy' AND h.trangThai='Đang hoạt động' AND h.loaiHoiDong='Chấm thi')
                        AND NOT EXISTS(SELECT 1 FROM PhamViCham v
                            WHERE v.maPhanCong=$pc AND v.maBaiThi=b.maBaiThi)";
        }
        $sql = "SELECT b.maBaiThi,CONCAT(b.maMonThi,' / ',COALESCE(b.maPhach,'Chưa có phách')) ten
                FROM BaiThi b
                WHERE b.maKyTuyenSinh=$k$scope ORDER BY b.maMonThi,b.maBaiThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectPhanCongPK($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT d.maYeuCau,b.maPhach,b.maMonThi,n.hoTen,x.viTri
                FROM PhanCongPhucKhao x
                JOIN DonPhucKhao d USING(maYeuCau)
                JOIN BaiThi b USING(maBaiThi)
                JOIN NhanSu n USING(maNhanSu)
                WHERE b.maKyTuyenSinh=$k";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectDonPK($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT d.maYeuCau,CONCAT(b.maMonThi,' / ',b.maPhach) ten
                FROM DonPhucKhao d
                JOIN BaiThi b USING(maBaiThi)
                WHERE b.maKyTuyenSinh=$k AND d.trangThai IN ('Đã tiếp nhận','Đang chấm')";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
