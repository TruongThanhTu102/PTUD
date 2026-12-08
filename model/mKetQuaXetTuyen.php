<?php
include_once("ketnoi.php");
// UC09: lấy kết quả theo từng nguyện vọng, kèm tổng điểm và điểm chuẩn.
class clsMKQXT
{
    // Đọc kết quả đã được công bố của chính thí sinh, không tính lại điểm.
    // DEMO UC09 — Ghép Nguyện vọng, Kết quả xét tuyển và Điểm chuẩn theo mã thí sinh và kỳ.
    public function selectKetQua($ts, $ky)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $s = q($con, $ts);
        $k = q($con, $ky);
        // LEFT JOIN giữ lại hồ sơ hoặc nguyện vọng thiếu dữ liệu để View hiển thị đúng lý do.
        $sql = "SELECT h.maHoSo,h.soHoSo,h.soBaoDanh,h.trangThaiDuThi,t.hoTen,k.tenKyTuyenSinh,k.trangThaiCongBoKetQua,n.maNguyenVong,n.thuTuNguyenVong,tr.tenTruong,q.tongDiem,q.ketQua,d.diemChuan FROM HoSoTuyenSinh h
                       JOIN ThiSinh t ON t.maThiSinh=h.maThiSinh
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=h.maKyTuyenSinh
                       LEFT JOIN KyTuyenSinh kTruoc ON kTruoc.namTuyenSinh=k.namTuyenSinh-1
                       LEFT JOIN NguyenVong n ON n.maHoSo=h.maHoSo
                       LEFT JOIN TruongTHPT tr ON tr.maTruong=n.maTruong
                       LEFT JOIN KetQuaXetTuyen q ON q.maNguyenVong=n.maNguyenVong AND k.trangThaiCongBoKetQua=1 AND q.trangThai='Đã công bố' AND q.daKiemTra=1
                       LEFT JOIN DiemChuan d ON d.maKyTuyenSinh=kTruoc.maKyTuyenSinh AND d.maTruong=n.maTruong
                           AND d.thuTuNguyenVong=n.thuTuNguyenVong AND k.trangThaiCongBoKetQua=1
                       WHERE h.maThiSinh=$s AND h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy'
                       ORDER BY n.thuTuNguyenVong";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
}
