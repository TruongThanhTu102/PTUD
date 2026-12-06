<?php
include_once("ketnoi.php");
// UC12: số chỉ tiêu là số nguyên dương và tối đa bằng sức chứa của trường.
class clsMCT
{
    // Lấy sức chứa và chỉ tiêu hiện có theo từng trường.
    public function selectAllCT($ky)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $ky);
        $sql = "SELECT t.maTruong,t.tenTruong,s.sucChua,c.soLuongChiTieu,k.ngayBatDauXetTuyen,(NOW()<k.ngayBatDauXetTuyen AND k.trangThaiCongBoKetQua=0) duocSua FROM TruongTHPT t
                       JOIN KhaNangTiepNhan s ON s.maTruong=t.maTruong
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=s.maKyTuyenSinh
                       LEFT JOIN ChiTieuTuyenSinh c ON c.maTruong=t.maTruong AND c.maKyTuyenSinh=s.maKyTuyenSinh
                       WHERE s.maKyTuyenSinh=$k AND t.trangThai='Hoạt động'
                       ORDER BY t.tenTruong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Kiểm tra điều kiện rồi cập nhật dữ liệu; transaction giữ dữ liệu cũ nếu lỗi.
    public function mupdate($ky, $truong, $sl)
    {
        if ((!is_string($sl) && !is_int($sl)) || filter_var($sl, FILTER_VALIDATE_INT) === false || $sl <= 0) {
            throw new Exception('Chỉ tiêu không hợp lệ.');
        }
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $k = q($con, $ky);
        $t = q($con, $truong);
        $sl = (int)$sl;
        $con->begin_transaction();
        try {
            $r = $con->query("SELECT s.sucChua,(NOW()<k.ngayBatDauXetTuyen AND k.trangThaiCongBoKetQua=0) duocSua FROM KhaNangTiepNhan s
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=s.maKyTuyenSinh
                       JOIN TruongTHPT t ON t.maTruong=s.maTruong
                       WHERE s.maKyTuyenSinh=$k AND s.maTruong=$t AND t.trangThai='Hoạt động' FOR UPDATE")->fetch_assoc();
            if (!$r) {
                throw new Exception('Không có khả năng tiếp nhận của trường.');
            }
            // Chỉ cho sửa trước khi bắt đầu xét tuyển và khi kỳ chưa công bố kết quả.
            if (!$r['duocSua']) {
                throw new Exception('Đã khóa thay đổi chỉ tiêu.');
            }
            $max = (int)$r['sucChua'];
            if ($sl > $max) {
                throw new Exception('Chỉ tiêu tối đa: ' . $max);
            }
            $old = $con->query("SELECT maChiTieu FROM ChiTieuTuyenSinh WHERE maKyTuyenSinh=$k AND maTruong=$t FOR UPDATE")->fetch_assoc();
            $han = $con->query("SELECT NOW()<ngayBatDauXetTuyen AS duocSua
                FROM KyTuyenSinh WHERE maKyTuyenSinh=$k")->fetch_assoc();
            if (!$han['duocSua']) {
                throw new Exception('Đã khóa thay đổi chỉ tiêu.');
            }
            if ($old) {
                $id = $old['maChiTieu'];
                $con->query("UPDATE ChiTieuTuyenSinh SET soLuongChiTieu=$sl,khaNangTiepNhan=$max WHERE maKyTuyenSinh=$k AND maTruong=$t");
            } else {
                $id = maMoi('CT');
                $i = q($con, $id);
                $con->query("INSERT INTO ChiTieuTuyenSinh(maChiTieu,maKyTuyenSinh,maTruong,soLuongChiTieu,khaNangTiepNhan) VALUES($i,$k,$t,$sl,$max)");
            }
            if ($old) {
                nhatKy($con, 'Cập nhật chỉ tiêu', 'ChiTieuTuyenSinh', $id);
            } else {
                nhatKy($con, 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', $id);
            }
            $con->commit();
            if ($old) {
                return 'Cập nhật chỉ tiêu thành công.';
            }
            return 'Phân bổ chỉ tiêu thành công.';
        } catch (Throwable $e) {
            $con->rollback();
            throw $e;
        } finally {
            $p->dongketnoi($con);
        }
    }
}
