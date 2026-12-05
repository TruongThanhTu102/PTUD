<?php
include_once("ketnoi.php");
class clsMQLPK
{
    // Giới hạn yêu cầu theo kỳ, môn và hội đồng của tài khoản.
    private function scope($con, $ns)
    {
        $s = q($con, $ns);
        // Khi đơn đã có người chấm, chỉ hội đồng được phân công mới được xem.
        return "EXISTS (
                    SELECT 1 FROM PhanCong p
                    JOIN HoiDong hd ON hd.maHoiDong=p.maHoiDong
                    JOIN NhanSu nn ON nn.maNhanSu=p.maNhanSu
                    WHERE p.maNhanSu=$s AND p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi
                      AND hd.loaiHoiDong='Phúc khảo' AND hd.trangThai='Đang hoạt động'
                      AND p.trangThai<>'Đã hủy' AND nn.trangThaiHoatDong='Đang hoạt động'
                      AND (
                          NOT EXISTS (
                              SELECT 1 FROM PhanCongPhucKhao x WHERE x.maYeuCau=d.maYeuCau
                          )
                          OR EXISTS (
                              SELECT 1 FROM PhanCongPhucKhao x
                              JOIN PhanCong pc ON pc.maPhanCong=x.maPhanCong
                              WHERE x.maYeuCau=d.maYeuCau AND pc.maHoiDong=p.maHoiDong
                          )
                      )
                )";
    }
    // Lấy các kỳ thuộc phạm vi quản lý.
    public function selectKy($ns)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $s = q($con, $ns);
        $sql = "SELECT DISTINCT k.* FROM KyTuyenSinh k
                       JOIN PhanCong p ON p.maKyTuyenSinh=k.maKyTuyenSinh
                       JOIN HoiDong hd ON hd.maHoiDong=p.maHoiDong
                       WHERE p.maNhanSu=$s AND p.trangThai<>'Đã hủy' AND hd.loaiHoiDong='Phúc khảo' AND hd.trangThai='Đang hoạt động'
                       ORDER BY k.namTuyenSinh DESC";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Lọc yêu cầu phúc khảo theo kỳ, môn, trạng thái hoặc mã yêu cầu.
    public function selectAllPK($ns, $ky, $mon = '', $tt = '', $id = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $ky);
        $m = q($con, $mon);
        $t = q($con, $tt);
        $i = q($con, $id);
        $scope = $this->scope($con, $ns);
        $sql = "SELECT d.*,b.maPhach,b.maMonThi,b.maKyTuyenSinh,COALESCE(d.diemLucDangKy,b.diemSo) diemCongBo,mt.tenMonThi FROM DonPhucKhao d
                       JOIN BaiThi b ON b.maBaiThi=d.maBaiThi
                       JOIN MonThi mt ON mt.maMonThi=b.maMonThi
                       WHERE b.maKyTuyenSinh=$k AND ($m='' OR b.maMonThi=$m) AND ($t='' OR d.trangThai=$t) AND ($i='' OR d.maYeuCau=$i) AND $scope
                       ORDER BY d.ngayYeuCau DESC";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Tìm người đang hoạt động, đúng chuyên môn và thuộc hội đồng.
    private function nguoiChamSQL($con, $ns, $ky, $mon)
    {
        $s = q($con, $ns);
        $k = q($con, $ky);
        $m = q($con, $mon);
        return "SELECT p.maPhanCong,p.maNhanSu,p.maHoiDong,n.hoTen FROM PhanCong p
                       JOIN NhanSu n ON n.maNhanSu=p.maNhanSu
                       JOIN ChuyenMon cm ON cm.maChuyenMon=n.maChuyenMon
                       JOIN MonThi mt ON mt.maMonThi=p.maMonThi
                       JOIN HoiDong hd ON hd.maHoiDong=p.maHoiDong
                       WHERE p.maKyTuyenSinh=$k AND p.maMonThi=$m AND hd.loaiHoiDong='Phúc khảo' AND hd.trangThai='Đang hoạt động' AND n.trangThaiHoatDong='Đang hoạt động' AND cm.tenChuyenMon=mt.tenMonThi AND p.trangThai<>'Đã hủy' AND EXISTS (SELECT 1 FROM PhanCong a
                       WHERE a.maNhanSu=$s AND a.maHoiDong=p.maHoiDong AND a.maMonThi=p.maMonThi AND a.trangThai<>'Đã hủy')";
    }
    // Lấy danh sách người chấm đủ điều kiện.
    public function selectNguoi($ns, $ky, $mon)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $re = $con->query($this->nguoiChamSQL($con, $ns, $ky, $mon));
        $p->dongketnoi($con);
        return $re;
    }
    // Xem hai người đã được phân công.
    public function selectDaPC($ns, $ky, $id)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $i = q($con, $id);
        $k = q($con, $ky);
        $scope = $this->scope($con, $ns);
        $sql = "SELECT pc.viTri,n.hoTen FROM PhanCongPhucKhao pc
                       JOIN NhanSu n ON n.maNhanSu=pc.maNhanSu
                       JOIN DonPhucKhao d ON d.maYeuCau=pc.maYeuCau
                       JOIN BaiThi b ON b.maBaiThi=d.maBaiThi
                       WHERE d.maYeuCau=$i AND b.maKyTuyenSinh=$k AND $scope
                       ORDER BY pc.viTri";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Kiểm tra điều kiện rồi cập nhật dữ liệu; transaction giữ dữ liệu cũ nếu lỗi.
    public function mupdate($ns, $ky, $id, $pc1 = null, $pc2 = null)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $i = q($con, $id);
        $k = q($con, $ky);
        $scope = $this->scope($con, $ns);
        $con->begin_transaction();
        try {
            $r = $con->query("SELECT d.trangThai,b.maMonThi,k.trangThaiCongBoKetQua FROM DonPhucKhao d
                       JOIN BaiThi b ON b.maBaiThi=d.maBaiThi
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                       WHERE d.maYeuCau=$i AND b.maKyTuyenSinh=$k AND $scope FOR UPDATE")->fetch_assoc();
            if (!$r) {
                throw new Exception('Yêu cầu ngoài phạm vi quản lý.');
            }
            if ($r['trangThaiCongBoKetQua']) {
                throw new Exception('Kỳ tuyển sinh đã công bố kết quả, không thể thay đổi phúc khảo.');
            }
            if ($pc1 === null && $pc2 === null) {
                if ($r['trangThai'] !== 'Đã gửi') {
                    throw new Exception('Yêu cầu không còn chờ xử lý.');
                }
                $con->query("UPDATE DonPhucKhao SET trangThai='Đã tiếp nhận' WHERE maYeuCau=$i");
                nhatKy($con, 'Tiếp nhận phúc khảo', 'DonPhucKhao', $id);
            } else {
                if ($r['trangThai'] !== 'Đã tiếp nhận') {
                    throw new Exception('Chỉ phân công đơn đã tiếp nhận.');
                }
                if (!$pc1 || !$pc2) {
                    throw new Exception('Vui lòng chọn đủ 02 người chấm phúc khảo.');
                }
                if ($pc1 == $pc2) {
                    throw new Exception('Phải chọn 02 người chấm khác nhau.');
                }
                $ds = $con->query($this->nguoiChamSQL($con, $ns, $ky, $r['maMonThi']) . ' FOR UPDATE');
                // Tìm hai người chấm trong danh sách đủ điều kiện.
                $a = null;
                $b = null;
                while ($n = $ds->fetch_assoc()) {
                    if ($n['maPhanCong'] == $pc1) {
                        $a = $n;
                    }
                    if ($n['maPhanCong'] == $pc2) {
                        $b = $n;
                    }
                }
                if (!$a || !$b || $a['maNhanSu'] === $b['maNhanSu'] || $a['maHoiDong'] !== $b['maHoiDong']) {
                    throw new Exception('Hai người chấm phải khác nhau, hợp lệ và cùng hội đồng.');
                }
                // Lưu cả hai người chấm và chuyển trạng thái trong cùng một giao dịch.
                $ns1 = q($con, $a['maNhanSu']);
                $ns2 = q($con, $b['maNhanSu']);
                $pc1 = q($con, $a['maPhanCong']);
                $pc2 = q($con, $b['maPhanCong']);
                $con->query("INSERT INTO PhanCongPhucKhao(maYeuCau,viTri,maNhanSu,maPhanCong) VALUES($i,1,$ns1,$pc1)");
                $con->query("INSERT INTO PhanCongPhucKhao(maYeuCau,viTri,maNhanSu,maPhanCong) VALUES($i,2,$ns2,$pc2)");
                $con->query("UPDATE DonPhucKhao SET trangThai='Đang chấm' WHERE maYeuCau=$i");
                nhatKy($con, 'Phân công phúc khảo', 'DonPhucKhao', $id);
            }
            $con->commit();
        } catch (Throwable $e) {
            $con->rollback();
            throw $e;
        } finally {
            $p->dongketnoi($con);
        }
    }
    // Lấy thông tin môn thi từ database.
    public function selectMonThi()
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $sql = "SELECT * FROM MonThi ORDER BY tenMonThi";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
