<?php
include_once("ketnoi.php");
// UC23: xử lý đơn do UC08 tạo. Việc cập nhật điểm thuộc UC19.
class clsMQLPK
{
    // Giới hạn yêu cầu theo kỳ, môn và hội đồng của tài khoản.
    private function scope($con, $ns, bool $docLichSu = false)
    {
        if ($ns === null || $ns === '') return '0=1';
        $trangThaiKy = trangThaiKySQL($con, 'ky');
        $s = q($con, $ns);
        $hoiDongHopLe = $docLichSu ? "(hd.trangThai='Đang hoạt động' OR EXISTS (
            SELECT 1 FROM KyTuyenSinh ky WHERE ky.maKyTuyenSinh=p.maKyTuyenSinh AND $trangThaiKy='Đã kết thúc'
        ))" : "hd.trangThai='Đang hoạt động'";
        // Khi đơn đã có người chấm, chỉ hội đồng được phân công mới được xem.
        return "EXISTS (
                    SELECT 1 FROM PhanCong p
                    JOIN HoiDong hd ON hd.maHoiDong=p.maHoiDong
                    JOIN NhanSu nn ON nn.maNhanSu=p.maNhanSu
                    WHERE p.maNhanSu=$s AND p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi
                      AND hd.loaiHoiDong='Phúc khảo' AND $hoiDongHopLe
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
        $trangThaiKy = trangThaiKySQL($con, 'k');
        $s = q($con, $ns);
        $sql = "SELECT DISTINCT k.* FROM KyTuyenSinh k
                       JOIN PhanCong p ON p.maKyTuyenSinh=k.maKyTuyenSinh
                       JOIN HoiDong hd ON hd.maHoiDong=p.maHoiDong
                       WHERE p.maNhanSu=$s AND p.trangThai<>'Đã hủy' AND hd.loaiHoiDong='Phúc khảo'
                         AND (hd.trangThai='Đang hoạt động' OR $trangThaiKy='Đã kết thúc')
                       ORDER BY k.namTuyenSinh DESC";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Lọc yêu cầu phúc khảo theo kỳ, môn, trạng thái hoặc mã yêu cầu.
    // DEMO UC23 — Lọc theo kỳ, môn, trạng thái hoặc mã đơn. scope() giới hạn theo phân công của tài khoản.
    public function selectAllPK($ns, $ky, $mon = '', $tt = '', $id = '')
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $ky);
        $m = q($con, $mon);
        $t = q($con, $tt);
        $i = q($con, $id);
        $trangThaiKy = trangThaiKySQL($con, 'ky');
        $scope = $this->scope($con, $ns, true);
        $sql = "SELECT d.*,b.maPhach,b.maMonThi,b.maKyTuyenSinh,COALESCE(d.diemLucDangKy,b.diemSo) diemCongBo,mt.tenMonThi,
                       ($trangThaiKy='Đã kết thúc' OR ky.trangThaiCongBoKetQua=1) AS chiXem
                       FROM DonPhucKhao d
                       JOIN BaiThi b ON b.maBaiThi=d.maBaiThi
                       JOIN KyTuyenSinh ky ON ky.maKyTuyenSinh=b.maKyTuyenSinh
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
        $phuTrach = $ns === null ? '' : " AND EXISTS (SELECT 1 FROM PhanCong a
                       WHERE a.maNhanSu=$s AND a.maHoiDong=p.maHoiDong AND a.maMonThi=p.maMonThi AND a.trangThai<>'Đã hủy')";
        return "SELECT p.maPhanCong,p.maNhanSu,p.maHoiDong,n.hoTen FROM PhanCong p
                       JOIN NhanSu n ON n.maNhanSu=p.maNhanSu
                       JOIN ChuyenMon cm ON cm.maChuyenMon=n.maChuyenMon
                       JOIN MonThi mt ON mt.maMonThi=p.maMonThi
                       JOIN HoiDong hd ON hd.maHoiDong=p.maHoiDong
                       WHERE p.maKyTuyenSinh=$k AND p.maMonThi=$m AND hd.loaiHoiDong='Phúc khảo' AND hd.trangThai='Đang hoạt động' AND n.trangThaiHoatDong='Đang hoạt động' AND cm.tenChuyenMon=mt.tenMonThi AND p.trangThai<>'Đã hủy'$phuTrach";
    }
    // Tìm một cặp phân công cùng hội đồng trong năm học và môn thi đã chọn.
    public function chonCapNhapTheoPhach(mysqli $con, string $ky, string $mon, string $ns1, string $ns2, string $hoiDong): array
    {
        $ma1 = q($con, $ns1);
        $ma2 = q($con, $ns2);
        $sql = $this->nguoiChamSQL($con, null, $ky, $mon) . " AND p.maNhanSu IN ($ma1,$ma2)";
        if ($hoiDong !== '') $sql .= ' AND p.maHoiDong=' . q($con, $hoiDong);
        $sql .= ' ORDER BY p.maHoiDong,p.maPhanCong FOR UPDATE';
        $capTheoHoiDong = [];
        $key1 = strtoupper($ns1);
        $key2 = strtoupper($ns2);
        foreach ($con->query($sql) as $pc) {
            $maHD = $pc['maHoiDong'];
            $capTheoHoiDong[$maHD][strtoupper($pc['maNhanSu'])] = $pc['maPhanCong'];
            if (isset($capTheoHoiDong[$maHD][$key1], $capTheoHoiDong[$maHD][$key2])) {
                return [$capTheoHoiDong[$maHD][$key1], $capTheoHoiDong[$maHD][$key2]];
            }
        }
        throw new Exception('Hai cán bộ phải được phân công đúng môn, cùng hội đồng phúc khảo của năm học đã chọn.');
    }
    // Lấy danh sách người chấm đủ điều kiện.
    public function selectNguoi($ns, $ky, $mon)
    {
        if ($ns === null || $ns === '') {
            throw new Exception('Bạn không có quyền xem danh sách người chấm của toàn kỳ.');
        }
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
        $scope = $this->scope($con, $ns, true);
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
    public function mupdate($ns, $ky, $id, $pc1 = null, $pc2 = null, $conn = null, $act = 'assign')
    {
        $nhapTheoPhach = $ns === null && $conn !== null && ($_SESSION['maVaiTro'] ?? '') === 'SO';
        if (!$nhapTheoPhach && (!$ns || !in_array($act, ['receive', 'assign'], true))) {
            throw new Exception('Thao tác phúc khảo không hợp lệ.');
        }
        if (in_array($act, ['assign', 'replace'], true)
            && (!is_string($pc1) || trim($pc1) === '' || !is_string($pc2) || trim($pc2) === '')) {
            throw new Exception('Vui lòng chọn đủ 02 người chấm phúc khảo.');
        }
        $p = new clsKetNoi();
        $con = $conn ?? $p->moketnoi();
        $i = q($con, $id);
        $k = q($con, $ky);
        $scope = $nhapTheoPhach ? '1=1' : $this->scope($con, $ns);
        $trangThaiKy = trangThaiKySQL($con, 'k');
        if (!$conn) $con->begin_transaction();
        try {
            $r = $con->query("SELECT d.trangThai,b.maMonThi,($trangThaiKy='Đã kết thúc' OR k.trangThaiCongBoKetQua=1) AS chiXem FROM DonPhucKhao d
                       JOIN BaiThi b ON b.maBaiThi=d.maBaiThi
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                       WHERE d.maYeuCau=$i AND b.maKyTuyenSinh=$k AND $scope FOR UPDATE")->fetch_assoc();
            if (!$r) {
                throw new Exception('Yêu cầu ngoài phạm vi quản lý.');
            }
            // DEMO UC23 — Kỳ đã kết thúc hoặc đã công bố kết quả thì chỉ cho xem.
            if ($r['chiXem']) {
                throw new Exception('Phúc khảo của năm học này đã khóa.');
            }
            if ($act === 'remove') {
                if ($r['trangThai'] !== 'Đang chấm') throw new Exception('Chỉ xóa phân công của đơn đang chấm.');
                $this->xoaCapChuaCham($con, $i);
                $con->query("UPDATE DonPhucKhao SET trangThai='Đã tiếp nhận' WHERE maYeuCau=$i");
                nhatKy($con, 'Xóa phân công phúc khảo', 'DonPhucKhao', $id);
            } elseif ($act === 'receive') {
                // Tiếp nhận: chuyển đơn từ Đã gửi sang Đã tiếp nhận.
                // DEMO UC23 — Tiếp nhận: chỉ đơn Đã gửi mới chuyển sang Đã tiếp nhận.
                if ($r['trangThai'] !== 'Đã gửi') {
                    throw new Exception('Yêu cầu không còn chờ xử lý.');
                }
                $con->query("UPDATE DonPhucKhao SET trangThai='Đã tiếp nhận' WHERE maYeuCau=$i");
                nhatKy($con, 'Tiếp nhận phúc khảo', 'DonPhucKhao', $id);
            } else {
                if ($r['trangThai'] !== ($act === 'replace' ? 'Đang chấm' : 'Đã tiếp nhận')) {
                    throw new Exception($act === 'replace' ? 'Chỉ sửa phân công của đơn đang chấm.' : 'Chỉ phân công đơn đã tiếp nhận.');
                }
                if ($pc1 == $pc2) {
                    throw new Exception('Phải chọn 02 người chấm khác nhau.');
                }
                $ds = $con->query($this->nguoiChamSQL($con, $ns, $ky, $r['maMonThi']) . ' FOR UPDATE');
                // Form gửi mã phân công. Từ mã đó lấy mã nhân sự và hội đồng để đối chiếu.
                $nguoiCham1 = null;
                $nguoiCham2 = null;
                while ($nguoiCham = $ds->fetch_assoc()) {
                    if ($nguoiCham['maPhanCong'] == $pc1) {
                        $nguoiCham1 = $nguoiCham;
                    }
                    if ($nguoiCham['maPhanCong'] == $pc2) {
                        $nguoiCham2 = $nguoiCham;
                    }
                }
                // Hai mã phân công có thể thuộc cùng một người, nên kiểm tra thêm mã nhân sự.
                if ($nguoiCham1 && $nguoiCham2 && $nguoiCham1['maNhanSu'] === $nguoiCham2['maNhanSu']) {
                    throw new Exception('Phải chọn 02 người chấm khác nhau.');
                }
                // Cả hai phải có trong danh sách đủ điều kiện của môn và cùng hội đồng.
                if (!$nguoiCham1 || !$nguoiCham2 || $nguoiCham1['maHoiDong'] !== $nguoiCham2['maHoiDong']) {
                    throw new Exception('Hai người chấm phải khác nhau, hợp lệ và cùng hội đồng.');
                }
                if ($act === 'replace') $this->xoaCapChuaCham($con, $i);
                // DEMO UC23 — Hai bản ghi PhanCongPhucKhao và trạng thái Đang chấm được lưu trong cùng một giao dịch.
                $ns1 = q($con, $nguoiCham1['maNhanSu']);
                $ns2 = q($con, $nguoiCham2['maNhanSu']);
                $pc1 = q($con, $nguoiCham1['maPhanCong']);
                $pc2 = q($con, $nguoiCham2['maPhanCong']);
                $gioPhanCong = gioHeThongSQL($con);
                $con->query("INSERT INTO PhanCongPhucKhao(maYeuCau,viTri,maNhanSu,maPhanCong,ngayPhanCong)
                             VALUES($i,1,$ns1,$pc1,$gioPhanCong)");
                $con->query("INSERT INTO PhanCongPhucKhao(maYeuCau,viTri,maNhanSu,maPhanCong,ngayPhanCong)
                             VALUES($i,2,$ns2,$pc2,$gioPhanCong)");
                $con->query("UPDATE DonPhucKhao SET trangThai='Đang chấm' WHERE maYeuCau=$i");
                nhatKy($con, 'Phân công phúc khảo', 'DonPhucKhao', $id);
            }
            if (!$conn) $con->commit();
        } catch (Throwable $e) {
            if (!$conn) $con->rollback();
            throw $e;
        } finally {
            if (!$conn) $p->dongketnoi($con);
        }
    }

    private function xoaCapChuaCham($con, $id): void
    {
        if ($con->query("SELECT 1 FROM PhanCongPhucKhao WHERE maYeuCau=$id AND diemCham IS NOT NULL LIMIT 1 FOR UPDATE")->num_rows ||
            $con->query("SELECT 1 FROM KetQuaPhucKhao WHERE maYeuCauPhucKhao=$id LIMIT 1 FOR UPDATE")->num_rows) {
            throw new Exception('Bài phúc khảo đã có điểm.');
        }
        $con->query("DELETE FROM PhanCongPhucKhao WHERE maYeuCau=$id");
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
