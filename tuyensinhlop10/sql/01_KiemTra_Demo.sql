-- Truy vấn chỉ đọc sau khi import 00_CaiDat_Demo.sql.
USE tuyensinh_lop10_demo;
SELECT a.tenDangNhap,n.hoTen,GROUP_CONCAT(q.maQuyen ORDER BY q.maQuyen) AS quyen
FROM TaiKhoan a JOIN NhanSu n USING(maNhanSu) LEFT JOIN TaiKhoanQuyen q USING(maTaiKhoan)
WHERE a.maVaiTro='ADMIN' GROUP BY a.tenDangNhap,n.hoTen;
SELECT maKyTuyenSinh,tenKyTuyenSinh,ngayBatDauDangKy,ngayKetThucDangKy,ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,trangThaiCongBoDiem,trangThaiCongBoKetQua FROM KyTuyenSinh ORDER BY namTuyenSinh;
SELECT d.maYeuCau,d.trangThai,b.maMonThi,d.diemLucDangKy,COUNT(p.viTri) AS soNguoiCham FROM DonPhucKhao d JOIN BaiThi b USING(maBaiThi) LEFT JOIN PhanCongPhucKhao p USING(maYeuCau) GROUP BY d.maYeuCau,d.trangThai,b.maMonThi,d.diemLucDangKy;
SELECT maKyTuyenSinh,COUNT(*) AS soTruong FROM KhaNangTiepNhan GROUP BY maKyTuyenSinh;
