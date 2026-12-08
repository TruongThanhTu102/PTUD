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
        $hienTai = gioHeThongSQL($con);
        $sql = "SELECT t.maTruong,t.tenTruong,s.sucChua,c.soLuongChiTieu,k.ngayBatDauXetTuyen,($hienTai<k.ngayBatDauXetTuyen AND k.trangThaiCongBoKetQua=0) duocSua FROM TruongTHPT t
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=$k
                       LEFT JOIN KhaNangTiepNhan s ON s.maTruong=t.maTruong AND s.maKyTuyenSinh=k.maKyTuyenSinh
                       LEFT JOIN ChiTieuTuyenSinh c ON c.maTruong=t.maTruong AND c.maKyTuyenSinh=k.maKyTuyenSinh
                       WHERE t.trangThai='Hoạt động' AND " . dieuKienTruongTheoKy($con, 'THPT', $ky, 't') . "
                       ORDER BY t.tenTruong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Kiểm tra điều kiện rồi cập nhật dữ liệu; transaction giữ dữ liệu cũ nếu lỗi.
    // DEMO UC12 — Chỉ tiêu là số nguyên dương, tối đa bằng sức chứa. Chỉ lưu trước xét tuyển và trước công bố kết quả.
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
            // Khóa kỳ trước khi đọc sức chứa, cùng thứ tự với chức năng sửa trường.
            if (!$con->query("SELECT maKyTuyenSinh FROM KyTuyenSinh WHERE maKyTuyenSinh=$k FOR UPDATE")->num_rows) {
                throw new Exception('Kỳ tuyển sinh không hợp lệ.');
            }
            // Dùng sức chứa trong cơ sở dữ liệu để kiểm tra chỉ tiêu trước khi lưu.
            $hienTai = gioHeThongSQL($con);
            $r = $con->query("SELECT s.sucChua,($hienTai<k.ngayBatDauXetTuyen AND k.trangThaiCongBoKetQua=0) duocSua FROM KhaNangTiepNhan s
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=s.maKyTuyenSinh
                       JOIN TruongTHPT t ON t.maTruong=s.maTruong
                       WHERE s.maKyTuyenSinh=$k AND s.maTruong=$t AND t.trangThai='Hoạt động' FOR UPDATE")->fetch_assoc();
            if (!$r) {
                throw new Exception('Trường chưa thiết lập khả năng tiếp nhận trong kỳ hoặc đã ngừng hoạt động.');
            }
            // Chỉ cho sửa trước khi bắt đầu xét tuyển và khi kỳ chưa công bố kết quả.
            if (!$r['duocSua']) {
                throw new Exception('Đã khóa thay đổi chỉ tiêu.');
            }
            $max = (int)$r['sucChua'];
            if ($sl > $max) {
                throw new Exception('Chỉ tiêu tối đa: ' . $max);
            }
            // DEMO UC12 — Tìm chỉ tiêu theo trường và kỳ. Có bản ghi thì UPDATE, lần đầu thì INSERT.
            $old = $con->query("SELECT maChiTieu FROM ChiTieuTuyenSinh WHERE maKyTuyenSinh=$k AND maTruong=$t FOR UPDATE")->fetch_assoc();
            // Kiểm tra lại nếu thời hạn có thể đã qua trong lúc chờ lấy bản ghi chỉ tiêu.
            $hienTai = gioHeThongSQL($con);
            $han = $con->query("SELECT $hienTai<ngayBatDauXetTuyen AS duocSua
                FROM KyTuyenSinh WHERE maKyTuyenSinh=$k")->fetch_assoc();
            if (!$han['duocSua']) {
                throw new Exception('Đã khóa thay đổi chỉ tiêu.');
            }
            if ($old) {
                $id = $old['maChiTieu'];
                $con->query("UPDATE ChiTieuTuyenSinh SET soLuongChiTieu=$sl,khaNangTiepNhan=$max WHERE maKyTuyenSinh=$k AND maTruong=$t");
                $hanhDong = 'Cập nhật chỉ tiêu';
            } else {
                $id = maTuanTu($con, 'ChiTieuTuyenSinh', 'maChiTieu', 'CT');
                $i = q($con, $id);
                $con->query("INSERT INTO ChiTieuTuyenSinh(maChiTieu,maKyTuyenSinh,maTruong,soLuongChiTieu,khaNangTiepNhan) VALUES($i,$k,$t,$sl,$max)");
                $hanhDong = 'Phân bổ chỉ tiêu';
            }
            nhatKy($con, $hanhDong, 'ChiTieuTuyenSinh', $id);
            $con->commit();
            return $hanhDong . ' thành công.';
        } catch (Throwable $e) {
            $con->rollback();
            throw $e;
        } finally {
            $p->dongketnoi($con);
        }
    }
}
