<?php
include_once("ketnoi.php");
// UC05, UC06 – Xử lý dữ liệu của chức năng này.
class clsMNguyenVong
{
    public const TOI_DA_NGUYEN_VONG = 3;

    public static function phienBanDanhSach(array $rows): string
    {
        return hash('sha256', json_encode(array_map(static fn($nv) => [
            $nv['maNguyenVong'], $nv['maTruong'], (int)$nv['thuTuNguyenVong'], $nv['trangThai'],
        ], $rows), JSON_THROW_ON_ERROR));
    }

    public static function themNguyenVong($danhSach, $maTruong, $thuTu)
    {
        if (!is_string($maTruong) || trim($maTruong) === '') {
            throw new Exception('Chọn trường THPT.');
        }
        $maTruong = trim($maTruong);
        foreach ($danhSach as $daChon) {
            if (strcasecmp($daChon, $maTruong) === 0) {
                throw new Exception('Nguyện vọng đã tồn tại.');
            }
        }
        $viTri = filter_var($thuTu, FILTER_VALIDATE_INT, [
            'options' => ['min_range' => 1, 'max_range' => self::TOI_DA_NGUYEN_VONG],
        ]);
        if ($viTri === false || isset($danhSach[$viTri])) {
            throw new Exception('Thứ tự ưu tiên không hợp lệ hoặc đã được sử dụng. Vui lòng chọn lại.');
        }
        $danhSach[$viTri] = $maTruong;
        ksort($danhSach, SORT_NUMERIC);
        return $danhSach;
    }

    public function save($page, $data, $ky, $conn = null)
    {
        $p = new clsKetNoi();
        $c = $conn ?? $p->moketnoi();
        if (!$conn) {
            $c->begin_transaction();
        }
        try {
            $dangKy = $page === 'nguyenvong';
            if (!$dangKy && $page !== 'dieuchinh') {
                throw new Exception('Thao tác không hợp lệ.');
            }
            $h = $this->hoSoTheoKy($c, ($_SESSION['maThiSinh'] ?? ''), $ky, true)->fetch_assoc();
            $moc = $dangKy ? 'dangMoDangKy' : 'dangMoDieuChinh';
            if (!$h || !$h[$moc]) {
                throw new Exception('Không trong thời gian cho phép.');
            }

            $hs = q($c, $h['maHoSo']);
            $old = $c->query("SELECT maNguyenVong,maTruong,thuTuNguyenVong,trangThai,ngayDangKy FROM NguyenVong
                              WHERE maHoSo=$hs ORDER BY thuTuNguyenVong FOR UPDATE")->fetch_all(MYSQLI_ASSOC);
            $boSung = $dangKy && $h['trangThaiDuThi'] === 'Dự thi';
            $act = $data['act'] ?? 'save';
            if ($dangKy && !$boSung && ($h['trangThaiDuThi'] !== 'Chưa đăng ký' || $old)) {
                throw new Exception('Lựa chọn dự thi đã được ghi nhận.');
            }
            if (!$dangKy && (!$old || $h['trangThaiDuThi'] !== 'Dự thi')) {
                throw new Exception('Chưa có nguyện vọng.');
            }
            if (!$dangKy && isset($data['expected']) && $data['expected'] !== self::phienBanDanhSach($old)) {
                throw new Exception('Danh sách đã thay đổi. Vui lòng xem lại nguyện vọng hiện tại trước khi điều chỉnh.');
            }
            if (in_array('Đã chốt', array_column($old, 'trangThai'), true)) {
                throw new Exception('Nguyện vọng đã chốt.');
            }
            $k = q($c, $ky);
            if ($dangKy && in_array($act, ['edit', 'delete'], true)) {
                $id = $data['id'] ?? '';
                $viTri = array_search($id, array_column($old, 'maNguyenVong'), true);
                if (!$boSung || $viTri === false) {
                    throw new Exception($act === 'edit' ? 'Không tìm thấy nguyện vọng cần sửa.' : 'Không tìm thấy nguyện vọng cần xóa.');
                }
                if ($act === 'edit') {
                    $this->suaTruong($c, $hs, $k, $old, $viTri, $data['school'] ?? '');
                } else {
                    if (count($old) === 1 && ($h['daDuThi'] || $h['soBaoDanh'] !== null)) {
                        throw new Exception('Hồ sơ đã được cấp số báo danh hoặc đã dự thi. Vui lòng giữ ít nhất một nguyện vọng.');
                    }
                    $this->xoaNguyenVong($c, $hs, $old, $viTri);
                    if (count($old) === 1) {
                        $c->query("UPDATE HoSoTuyenSinh SET trangThaiDuThi='Chưa đăng ký' WHERE maHoSo=$hs");
                    }
                }
                nhatKy($c, 'nguyenvong - ' . $act, 'NguyenVong', $id);
                if (!$conn) {
                    $c->commit();
                }
                return true;
            }
            if ($boSung && count($old) >= self::TOI_DA_NGUYEN_VONG) {
                throw new Exception('Bạn đã đăng ký đủ 3 nguyện vọng.');
            }

            $choice = $dangKy ? ($data['choice'] ?? '') : 'Dự thi';
            if (!in_array($choice, ['Dự thi', 'Không dự thi'], true)) {
                throw new Exception('Chọn trạng thái dự thi.');
            }
            if ($boSung && $choice !== 'Dự thi') {
                throw new Exception('Bạn đã chọn Dự thi.');
            }
            $hienCo = $boSung ? array_column($old, 'maTruong', 'thuTuNguyenVong') : [];
            $danhSach = $hienCo;
            if ($choice === 'Dự thi') {
                $luaChon = $dangKy ? ($data['nguyenVong'] ?? []) : ($data['schools'] ?? []);
                if (!is_array($luaChon)) throw new Exception('Danh sách nguyện vọng không hợp lệ.');
                if ($boSung && !$luaChon) throw new Exception('Thêm nguyện vọng cần bổ sung trước khi xác nhận.');
                $isList = array_is_list($luaChon);
                foreach ($luaChon as $thuTu => $maTruong) {
                    if (!$dangKy && $maTruong === '') continue;
                    $viTri = ($dangKy || !$isList) ? $thuTu : count($danhSach) + 1;
                    $danhSach = self::themNguyenVong($danhSach, $maTruong, $viTri);
                }
                if (!$danhSach || array_keys($danhSach) !== range(1, count($danhSach))) {
                    throw new Exception('Chọn từ 1 đến 3 nguyện vọng với thứ tự ưu tiên liên tiếp, bắt đầu từ 1.');
                }
            }

            $nguyenVongMoi = array_diff_key($danhSach, $hienCo);
            $cuTheoTruong = [];
            if (!$dangKy) {
                foreach ($old as $nv) $cuTheoTruong[$nv['maTruong']] = $nv;
                $biThayDoi = array_filter($old, static fn($nv) =>
                    ($danhSach[$nv['thuTuNguyenVong']] ?? null) !== $nv['maTruong']);
                if ($biThayDoi) $this->kiemTraKetQua($c, $biThayDoi);
                // Giữ nguyên ID và ngày đăng ký của trường còn trong danh sách, kể cả khi chuyển thứ tự.
                $nguyenVongMoi = array_diff_assoc($danhSach, array_column($old, 'maTruong', 'thuTuNguyenVong'));
            }
            foreach ($nguyenVongMoi as $maTruong) {
                $this->kiemTraTruongNhanNguyenVong($c, $k, $maTruong);
            }
            if (!$dangKy) {
                foreach ($biThayDoi as $nv) {
                    $ma = q($c, $nv['maNguyenVong']);
                    $c->query("DELETE FROM NguyenVong WHERE maHoSo=$hs AND maNguyenVong=$ma");
                }
            }
            foreach ($nguyenVongMoi as $thuTu => $maTruong) {
                $cu = $cuTheoTruong[$maTruong] ?? null;
                $nv = q($c, $cu['maNguyenVong'] ?? maTuanTu($c, 'NguyenVong', 'maNguyenVong', 'NV'));
                $hienTai = gioHeThongSQL($c);
                $ngayDangKy = $cu ? q($c, $cu['ngayDangKy']) : $hienTai;
                $ngayCapNhat = $cu ? $hienTai : 'NULL';
                $s = q($c, $maTruong);
                $c->query("INSERT INTO NguyenVong(maNguyenVong,maHoSo,maKyTuyenSinh,maTruong,thuTuNguyenVong,ngayDangKy,ngayCapNhat)
                           VALUES($nv,$hs,$k,$s,$thuTu,$ngayDangKy,$ngayCapNhat)");
            }
            $choice = q($c, $choice);
            $c->query("UPDATE HoSoTuyenSinh SET trangThaiDuThi=$choice WHERE maHoSo=$hs");
            nhatKy($c, $page . ' - ' . ($boSung ? 'bosung' : $act), 'NghiepVu', $data['id'] ?? $ky);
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

    private function kiemTraTruongNhanNguyenVong($c, $ky, $maTruong)
    {
        $s = q($c, $maTruong);
        $truong = $c->query("SELECT ct.maTruong FROM ChiTieuTuyenSinh ct JOIN TruongTHPT t USING(maTruong)
                            WHERE ct.maKyTuyenSinh=$ky AND ct.maTruong=$s AND ct.trangThai='Đang áp dụng'
                            AND t.trangThai='Hoạt động' FOR UPDATE")->fetch_assoc();
        if (!$truong) {
            throw new Exception('Trường ' . $maTruong . ' hiện không nhận nguyện vọng trong kỳ này.');
        }
        return $truong['maTruong'];
    }

    private function suaTruong($c, $hs, $ky, $daLuu, $viTri, $maTruong)
    {
        $nv = $daLuu[$viTri];
        $thuTu = (int)$nv['thuTuNguyenVong'];
        $cacTruong = array_column($daLuu, 'maTruong', 'thuTuNguyenVong');
        unset($cacTruong[$thuTu]);
        $danhSach = self::themNguyenVong($cacTruong, $maTruong, $thuTu);
        $maTruong = $danhSach[$thuTu];
        if (strcasecmp($nv['maTruong'], $maTruong) === 0) return;

        $this->kiemTraKetQua($c, [$nv]);
        $s = q($c, $this->kiemTraTruongNhanNguyenVong($c, $ky, $maTruong));
        $ma = q($c, $nv['maNguyenVong']);
        $hienTai = gioHeThongSQL($c);
        $c->query("UPDATE NguyenVong SET maTruong=$s,ngayCapNhat=$hienTai WHERE maHoSo=$hs AND maNguyenVong=$ma");
    }

    private function xoaNguyenVong($c, $hs, $daLuu, $viTri)
    {
        $this->kiemTraKetQua($c, array_slice($daLuu, $viTri));
        $ma = q($c, $daLuu[$viTri]['maNguyenVong']);
        $thuTu = (int)$daLuu[$viTri]['thuTuNguyenVong'];
        $c->query("DELETE FROM NguyenVong WHERE maHoSo=$hs AND maNguyenVong=$ma");
        $hienTai = gioHeThongSQL($c);
        $c->query("UPDATE NguyenVong SET thuTuNguyenVong=thuTuNguyenVong-1,ngayCapNhat=$hienTai WHERE maHoSo=$hs AND thuTuNguyenVong>$thuTu
                   ORDER BY thuTuNguyenVong ASC");
    }

    private function kiemTraKetQua($c, $danhSach)
    {
        $cacMa = implode(',', array_map(fn($nv) => q($c, $nv['maNguyenVong']), $danhSach));
        if ($c->query("SELECT maKetQua FROM KetQuaXetTuyen WHERE maNguyenVong IN ($cacMa) LIMIT 1 FOR UPDATE")->num_rows) {
            throw new Exception('Nguyện vọng bị ảnh hưởng đã có kết quả xét tuyển.');
        }
    }

    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectHoSo($maThiSinh, $maKy)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        try {
            return $this->hoSoTheoKy($con, $maThiSinh, $maKy);
        } finally {
            $con->close();
        }
    }

    private function hoSoTheoKy($con, $maThiSinh, $maKy, $khoa = false)
    {
        $ts = q($con, $maThiSinh);
        $k = q($con, $maKy);
        $hienTai = gioHeThongSQL($con);
        $sql = "SELECT h.*,k.ngayBatDauDangKy,k.ngayKetThucDangKy,k.ngayBatDauDieuChinh,k.ngayKetThucDieuChinh,
                       ($hienTai BETWEEN k.ngayBatDauDangKy AND k.ngayKetThucDangKy) AS dangMoDangKy,
                       ($hienTai BETWEEN k.ngayBatDauDieuChinh AND k.ngayKetThucDieuChinh) AS dangMoDieuChinh
                FROM HoSoTuyenSinh h JOIN KyTuyenSinh k USING(maKyTuyenSinh)
                WHERE h.maThiSinh=$ts AND h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy'";
        return $con->query($sql . ($khoa ? ' FOR UPDATE' : ''));
    }
    // Truy vấn danh sách hoặc thông tin cần hiển thị.
    public function selectAllNV($maHoSo)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $hs = q($con, $maHoSo);
        $sql = "SELECT n.*,t.tenTruong
                FROM NguyenVong n
                JOIN TruongTHPT t USING(maTruong)
                WHERE maHoSo=$hs
                ORDER BY thuTuNguyenVong";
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
        $sql = "SELECT t.*,c.soLuongChiTieu
                FROM TruongTHPT t
                JOIN ChiTieuTuyenSinh c ON c.maTruong=t.maTruong AND c.maKyTuyenSinh=$k AND c.trangThai='Đang áp dụng'
                WHERE t.trangThai='Hoạt động'
                ORDER BY t.tenTruong,t.maTruong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
