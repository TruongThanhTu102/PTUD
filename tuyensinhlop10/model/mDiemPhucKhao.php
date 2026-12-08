<?php
include_once("ketnoi.php");
// UC19 – Xử lý dữ liệu của chức năng này.
class clsMDiemPhucKhao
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
            $ns = q($c, ($_SESSION['maNhanSu'] ?? ''));
            $v = [];
            foreach ($data as $key => $value) if (is_string($value)) $v[$key] = q($c, trim($value));
            $id = $v['id'] ?? "''";
            $act = $data['act'] ?? 'save';
            switch ($page) {
                case 'diempk':
                    if (($data['confirmed'] ?? '') !== '1') {
                        throw new Exception('Cần xác nhận hai người chấm đã hoàn thành việc chấm.');
                    }
                    if (!is_numeric($data['score'] ?? null) || $data['score'] < 0 || $data['score'] > 10) {
                        throw new Exception('Điểm không hợp lệ.');
                    }
                    $thanhVien = $this->truyVanThanhVienHoiDong($c, $ns);
                    $capNhat = $this->dieuKienCapNhatDiem($c);
                    $r = $c->query("SELECT d.*,b.diemSo,p.maHoiDong FROM DonPhucKhao d
                       JOIN BaiThi b USING(maBaiThi)
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                       JOIN PhanCong p ON p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi
                       JOIN HoiDong h USING(maHoiDong)
                       WHERE d.maYeuCau=$id AND b.maKyTuyenSinh=$k AND $thanhVien AND $capNhat
                       LIMIT 1 FOR UPDATE")->fetch_assoc();
                    if (!$r) {
                        throw new Exception('Đơn này hiện không thể cập nhật điểm.');
                    }
                    $hd = q($c, $r['maHoiDong']);
                    $new = q($c, maTuanTu($c, 'KetQuaPhucKhao', 'maKetQuaPhucKhao', 'KPK'));
                    $old = q($c, $r['diemLucDangKy'] ?? $r['diemSo']);
                    $bt = q($c, $r['maBaiThi']);
                    $gioCapNhat = gioHeThongSQL($c);
                    $c->query("INSERT INTO KetQuaPhucKhao(maKetQuaPhucKhao,maYeuCauPhucKhao,diemTruocPhucKhao,diemSauPhucKhao,maNhanSu,maHoiDong,trangThai,ngayCapNhat) VALUES($new,$id,$old,{$v['score']},$ns,$hd,'Đã công bố',$gioCapNhat)");
                    $c->query("UPDATE BaiThi SET diemSo={$v['score']} WHERE maBaiThi=$bt");
                    $c->query("UPDATE DonPhucKhao SET trangThai='Đã hoàn thành' WHERE maYeuCau=$id");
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

    public function selectKyCoDon($maNhanSu): ?string
    {
        $con = (new clsKetNoi())->moketnoi();
        try {
            $ns = q($con, $maNhanSu);
            $phamVi = $this->phamViPhucKhao($con, $ns);
            $capNhat = $this->phamViPhucKhao($con, $ns, true);
            $row = $con->query("SELECT k.maKyTuyenSinh FROM DonPhucKhao d
                JOIN BaiThi b USING(maBaiThi)
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                WHERE $phamVi
                GROUP BY k.maKyTuyenSinh,k.namTuyenSinh
                ORDER BY MAX($capNhat) DESC,k.namTuyenSinh DESC,k.maKyTuyenSinh DESC LIMIT 1")->fetch_assoc();
            return $row['maKyTuyenSinh'] ?? null;
        } finally {
            $con->close();
        }
    }

    public function selectAllDon($maKy, $maNhanSu)
    {
        $con = (new clsKetNoi())->moketnoi();
        try {
            $ky = q($con, $maKy);
            $ns = q($con, $maNhanSu);
            $phamVi = $this->phamViPhucKhao($con, $ns);
            $capNhat = $this->phamViPhucKhao($con, $ns, true);
            return $con->query("SELECT d.maYeuCau,b.maPhach,m.tenMonThi,
                COALESCE(d.diemLucDangKy,kq.diemTruocPhucKhao,b.diemSo) AS diemLucDangKy,
                kq.diemSauPhucKhao,d.trangThai,$capNhat AS coTheCapNhat,
                (SELECT GROUP_CONCAT(n.hoTen ORDER BY x.viTri SEPARATOR ', ')
                 FROM PhanCongPhucKhao x JOIN NhanSu n USING(maNhanSu)
                 WHERE x.maYeuCau=d.maYeuCau) AS nguoiCham
                FROM DonPhucKhao d
                JOIN BaiThi b USING(maBaiThi)
                JOIN MonThi m ON m.maMonThi=b.maMonThi
                JOIN KyTuyenSinh k ON k.maKyTuyenSinh=b.maKyTuyenSinh
                LEFT JOIN KetQuaPhucKhao kq ON kq.maYeuCauPhucKhao=d.maYeuCau
                WHERE b.maKyTuyenSinh=$ky AND $phamVi
                ORDER BY coTheCapNhat DESC,d.ngayYeuCau DESC,d.maYeuCau");
        } finally {
            $con->close();
        }
    }

    private function truyVanThanhVienHoiDong($con, string $ns, bool $docLichSu = false): string
    {
        $trangThaiHoiDong = "h.trangThai='Đang hoạt động'";
        if ($docLichSu) {
            $trangThaiKy = trangThaiKySQL($con, 'k');
            $trangThaiHoiDong = "($trangThaiHoiDong OR ($trangThaiKy='Đã kết thúc' AND EXISTS (
                SELECT 1 FROM PhanCongPhucKhao x JOIN PhanCong pc ON pc.maPhanCong=x.maPhanCong
                WHERE x.maYeuCau=d.maYeuCau AND pc.maHoiDong=p.maHoiDong
            )))";
        }
        return "p.maNhanSu=$ns AND p.trangThai<>'Đã hủy'
            AND $trangThaiHoiDong AND h.loaiHoiDong='Phúc khảo'";
    }

    private function phamViPhucKhao($con, string $ns, bool $chiDonDuocCapNhat = false): string
    {
        $thanhVien = $this->truyVanThanhVienHoiDong($con, $ns, !$chiDonDuocCapNhat);
        $capNhat = $chiDonDuocCapNhat ? ' AND ' . $this->dieuKienCapNhatDiem($con) : '';
        return "EXISTS (SELECT 1 FROM PhanCong p JOIN HoiDong h USING(maHoiDong)
            WHERE p.maKyTuyenSinh=b.maKyTuyenSinh AND p.maMonThi=b.maMonThi AND $thanhVien$capNhat)";
    }

    private function dieuKienCapNhatDiem($con): string
    {
        $trangThaiKy = trangThaiKySQL($con, 'k');
        return "d.trangThai='Đang chấm' AND k.trangThaiCongBoKetQua=0 AND $trangThaiKy<>'Đã kết thúc'
            AND (SELECT COUNT(*) FROM PhanCongPhucKhao x
                JOIN PhanCong pc ON pc.maPhanCong=x.maPhanCong
                JOIN NhanSu n ON n.maNhanSu=x.maNhanSu
                WHERE x.maYeuCau=d.maYeuCau AND pc.maHoiDong=p.maHoiDong
                  AND pc.maNhanSu=x.maNhanSu AND pc.trangThai<>'Đã hủy'
                  AND n.trangThaiHoatDong='Đang hoạt động')=2";
    }
}
