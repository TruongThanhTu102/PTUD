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
                    $type = q($c, ['rade' => 'Ra đề', 'coithi' => 'Coi thi', 'chamthi' => 'Chấm thi', 'hdpk' => 'Phúc khảo'][$page]);
                    if ($act === 'pair') {
                        throw new Exception('Phân công từng bài phúc khảo thuộc UC23.');
                    }
                    if ($act === 'council') {
                        $id = q($c, maMoi('HD'));
                        $c->query("INSERT INTO HoiDong(maHoiDong,maKyTuyenSinh,tenHoiDong,loaiHoiDong,ngayThanhLap) VALUES($id,$k,{$v['name']},$type,CURDATE())");
                        break;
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
                    $room = ($data['room'] ?? '') !== '' ? $v['room'] : 'NULL';
                    $site = 'NULL';
                    if (in_array($page, ['coithi', 'chamthi'])) {
                        if ($room === 'NULL') {
                            throw new Exception('Chọn phòng thi.');
                        }
                        $r = $c->query("SELECT maDiemThi FROM PhongThi WHERE maPhongThi=$room AND maKyTuyenSinh=$k")->fetch_assoc();
                        if (!$r) {
                            throw new Exception('Phòng thi không hợp lệ.');
                        }
                        $site = q($c, $r['maDiemThi']);
                    }
                    if ($page === 'coithi') {
                        $lich = $c->query("SELECT maMonThi FROM LichThi
                       WHERE maKyTuyenSinh=$k AND maMonThi={$v['subject']} AND DATE_ADD(TIMESTAMP(ngayThi,gioBatDau), INTERVAL thoiGianLamBai MINUTE)<=NOW()");
                        if (!$lich->num_rows) {
                            throw new Exception('Buổi thi chưa kết thúc hoặc không tồn tại.');
                        }
                        $gv = $c->query("SELECT maNhanSu FROM NhanSu WHERE maNhanSu={$v['staff']} AND trangThaiHoatDong='Đang hoạt động'");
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
                    if ($c->query("SELECT maPhanCong FROM PhanCong
                       WHERE maHoiDong={$v['council']} AND maNhanSu={$v['staff']} AND maMonThi={$v['subject']} AND maPhongThi <=> $room AND trangThai<>'Đã hủy' AND maPhanCong<>$id")->num_rows) {
                        throw new Exception('Phân công đã tồn tại.');
                    }
                    if ($act === 'update') {
                        if (!$c->query("SELECT p.maPhanCong FROM PhanCong p
                       JOIN HoiDong h USING(maHoiDong)
                       WHERE p.maPhanCong=$id AND p.maKyTuyenSinh=$k AND h.loaiHoiDong=$type AND p.trangThai<>'Đã hủy'")->num_rows) {
                            throw new Exception('Phân công không tồn tại.');
                        }
                        if ($c->query("SELECT maYeuCau FROM PhanCongPhucKhao WHERE maPhanCong=$id")->num_rows) {
                            throw new Exception('Phân công đã gắn bài phúc khảo.');
                        }
                        $c->query("DELETE FROM PhamViCham WHERE maPhanCong=$id");
                        $c->query("UPDATE PhanCong
                       SET maHoiDong={$v['council']},maNhanSu={$v['staff']},maMonThi={$v['subject']},maPhongThi=$room,maDiemThi=$site,vaiTro={$v['role']}
                       WHERE maPhanCong=$id");
                    } else {
                        $id = q($c, maMoi('PC'));
                        $c->query("INSERT INTO PhanCong(maPhanCong,maHoiDong,maKyTuyenSinh,maNhanSu,maMonThi,maPhongThi,maDiemThi,vaiTro) VALUES($id,{$v['council']},$k,{$v['staff']},{$v['subject']},$room,$site,{$v['role']})");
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
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllHD($maKy, $loaiHoiDong)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $loai = q($con, $loaiHoiDong);
        $sql = "SELECT *
                FROM HoiDong
                WHERE maKyTuyenSinh=$k AND loaiHoiDong=$loai";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectPhanCong($maKy, $loaiHoiDong, $maMonThi = '', $chiDangHoatDong = false)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $loai = q($con, $loaiHoiDong);
        $mon = $maMonThi !== '' ? ' AND p.maMonThi=' . q($con, $maMonThi) : '';
        $trangThai = $chiDangHoatDong ? " AND p.trangThai<>'Đã hủy'" : '';
        $sql = "SELECT p.*,h.tenHoiDong,n.hoTen,n.maChuyenMon,m.tenMonThi,r.tenPhongThi
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                JOIN NhanSu n USING(maNhanSu)
                JOIN MonThi m USING(maMonThi)
                LEFT JOIN PhongThi r ON r.maPhongThi=p.maPhongThi AND r.maKyTuyenSinh=p.maKyTuyenSinh
                WHERE p.maKyTuyenSinh=$k AND h.loaiHoiDong=$loai$mon$trangThai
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
        $sql = "SELECT DISTINCT p.maNhanSu,n.hoTen,p.maMonThi,m.tenMonThi,p.maPhongThi,r.tenPhongThi
                FROM PhanCong p
                JOIN HoiDong h USING(maHoiDong)
                JOIN NhanSu n USING(maNhanSu)
                JOIN MonThi m USING(maMonThi)
                LEFT JOIN PhongThi r ON r.maPhongThi=p.maPhongThi AND r.maKyTuyenSinh=p.maKyTuyenSinh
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
        $sql = "SELECT *
                FROM NhanSu
                WHERE trangThaiHoatDong='Đang hoạt động'";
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
        $sql = "SELECT r.*,d.tenDiemThi
                FROM PhongThi r
                JOIN DiemThi d ON d.maDiemThi=r.maDiemThi AND d.maKyTuyenSinh=r.maKyTuyenSinh
                WHERE r.maKyTuyenSinh=$k
                ORDER BY d.tenDiemThi,r.tenPhongThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectBaiThi($maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $maKy);
        $sql = "SELECT maBaiThi,CONCAT(maMonThi,' / ',COALESCE(maPhach,'Chưa có phách')) ten
                FROM BaiThi
                WHERE maKyTuyenSinh=$k";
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
