-- Dữ liệu kiểm thử độc lập cho UC18 - Nhập điểm thi.
-- Chạy tệp này sau khi đã nhập sql/tuyensinh_lop10_demo.sql.
-- Có thể chạy sau du_lieu_test_uc14.sql; hai fixture không dùng chung mã hoặc kỳ.
--
-- Tài khoản kiểm thử: NSCHAM1 / Demo123!
-- Kỳ cần chọn: năm học 2028-2029 (mã KYUC18).
-- Môn/phòng được phân công: Toán / PTUC18A.
--
-- Các tình huống có thể kiểm thử:
--   1. Nhập đồng thời 8.25, 7.50, 9.00 cho ba số phách UC1801-UC1803.
--   2. Nhập điểm ngoài khoảng 0-10 hoặc quá 2 chữ số thập phân: không được lưu.
--   3. Gửi biểu mẫu không có điểm: hệ thống báo "Chưa nhập điểm."
--   4. PTUC18X và bài BTUC18X nằm ngoài phạm vi của tài khoản NSCHAM1.
--   5. Bấm "Xóa dữ liệu test và đặt lại UC18" để xóa điểm và kiểm thử lại.
--
-- Tất cả mã mới có tiền tố UC18 và chỉ thuộc KYUC18. Nút đặt lại trên giao
-- diện đưa bốn bài test về Chưa chấm, không sửa KY2024-KY2027, KYUC14 hoặc
-- bất kỳ kết quả/điểm nào của UC khác; không cần nhập lại tệp SQL.

USE tuyensinh_lop10_demo;

START TRANSACTION;

-- Đặt lại đúng phạm vi do fixture quản lý nếu đã từng thay đổi khi kiểm thử.
DELETE FROM PhamViCham WHERE maPhanCong='PCUC18';

INSERT INTO KyTuyenSinh (
    maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,
    ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,
    ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,
    ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,
    trangThaiCongBoDiem,ngayCongBoDiem,trangThaiCongBoKetQua,ngayCongBoKetQua,
    duKienCongBoDiem,duKienCongBoKetQua,trangThai
) VALUES (
    'KYUC18','Năm học 2028 - 2029 - Test UC18',2028,'2028-2029',
    '2028-04-01','2028-07-31','2028-04-01 07:00:00','2028-04-30 17:00:00',
    '2028-05-02 07:00:00','2028-05-07 17:00:00','2028-06-06','2028-06-07',
    '2028-06-18 07:00:00','2028-06-23 17:00:00','2028-06-27 07:00:00','2028-07-05 17:00:00',
    0,NULL,0,NULL,'2028-06-17 08:00:00','2028-07-05 16:00:00','Đang diễn ra'
) ON DUPLICATE KEY UPDATE
    tenKyTuyenSinh=VALUES(tenKyTuyenSinh),namHoc=VALUES(namHoc),
    ngayBatDau=VALUES(ngayBatDau),ngayKetThuc=VALUES(ngayKetThuc),
    ngayBatDauDangKy=VALUES(ngayBatDauDangKy),ngayKetThucDangKy=VALUES(ngayKetThucDangKy),
    ngayBatDauDieuChinh=VALUES(ngayBatDauDieuChinh),ngayKetThucDieuChinh=VALUES(ngayKetThucDieuChinh),
    ngayBatDauThi=VALUES(ngayBatDauThi),ngayKetThucThi=VALUES(ngayKetThucThi),
    ngayBatDauPhucKhao=VALUES(ngayBatDauPhucKhao),ngayKetThucPhucKhao=VALUES(ngayKetThucPhucKhao),
    ngayBatDauXetTuyen=VALUES(ngayBatDauXetTuyen),ngayKetThucXetTuyen=VALUES(ngayKetThucXetTuyen),
    trangThaiCongBoDiem=0,ngayCongBoDiem=NULL,
    trangThaiCongBoKetQua=0,ngayCongBoKetQua=NULL,
    duKienCongBoDiem=VALUES(duKienCongBoDiem),duKienCongBoKetQua=VALUES(duKienCongBoKetQua),
    trangThai='Đang diễn ra';

INSERT INTO DiemThi
    (maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi,trangThai)
VALUES
    ('DTUC18','KYUC18','THPT011','Điểm thi kiểm thử UC18','Dữ liệu kiểm thử độc lập UC18',2,'Hoạt động')
ON DUPLICATE KEY UPDATE
    tenDiemThi=VALUES(tenDiemThi),diaChi=VALUES(diaChi),
    soPhongThi=VALUES(soPhongThi),trangThai=VALUES(trangThai);

INSERT INTO PhongThi
    (maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi,soLuongThiSinh,sucChua,trangThai)
VALUES
    ('PTUC18A','DTUC18','KYUC18','Phòng được phân công UC18',3,24,'Hoạt động'),
    ('PTUC18X','DTUC18','KYUC18','Phòng ngoài phạm vi UC18',1,24,'Hoạt động')
ON DUPLICATE KEY UPDATE
    tenPhongThi=VALUES(tenPhongThi),soLuongThiSinh=VALUES(soLuongThiSinh),
    sucChua=VALUES(sucChua),trangThai=VALUES(trangThai);

INSERT INTO LichThi
    (maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai,heSo)
VALUES
    ('KYUC18','TOAN','2028-06-06','07:30:00','Sáng',120,1.00)
ON DUPLICATE KEY UPDATE
    ngayThi=VALUES(ngayThi),gioBatDau=VALUES(gioBatDau),
    buoiThi=VALUES(buoiThi),thoiGianLamBai=VALUES(thoiGianLamBai),heSo=VALUES(heSo);

INSERT INTO ThiSinh
    (maThiSinh,hoTen,ngaySinh,gioiTinh,CCCD,diaChi,soDienThoai,email)
VALUES
    ('TSUC1801','Nguyễn Minh An','2013-01-12',1,'918000000001','Dữ liệu test UC18','0900180001','uc18.ts01@example.com'),
    ('TSUC1802','Trần Ngọc Hà','2013-03-18',0,'918000000002','Dữ liệu test UC18','0900180002','uc18.ts02@example.com'),
    ('TSUC1803','Lê Quốc Bảo','2013-05-24',1,'918000000003','Dữ liệu test UC18','0900180003','uc18.ts03@example.com'),
    ('TSUC18X','Phạm Thùy Linh','2013-07-30',0,'918000000004','Dữ liệu ngoài phạm vi UC18','0900180004','uc18.tsx@example.com')
ON DUPLICATE KEY UPDATE
    hoTen=VALUES(hoTen),ngaySinh=VALUES(ngaySinh),gioiTinh=VALUES(gioiTinh),
    CCCD=VALUES(CCCD),diaChi=VALUES(diaChi),soDienThoai=VALUES(soDienThoai),email=VALUES(email);

INSERT INTO HoSoTuyenSinh (
    maHoSo,maThiSinh,maKyTuyenSinh,maTruong,maPhongThi,soBaoDanh,
    ngayLap,trangThai,ketQuaXacNhan,ngayXacNhan,ghiChu,duDieuKien,
    thongTinHocTap,doiTuongUuTien,khuVucTuyenSinh,trangThaiUuTien,
    diemUuTien,trangThaiDuThi,daDuThi
) VALUES
    ('HSUC1801','TSUC1801','KYUC18','THCS004','PTUC18A','UC18001',
     '2028-04-02 08:00:00','Đã lập','Đủ điều kiện','2028-04-02 08:00:00','Test UC18',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',0),
    ('HSUC1802','TSUC1802','KYUC18','THCS004','PTUC18A','UC18002',
     '2028-04-02 08:05:00','Đã lập','Đủ điều kiện','2028-04-02 08:05:00','Test UC18',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',0),
    ('HSUC1803','TSUC1803','KYUC18','THCS004','PTUC18A','UC18003',
     '2028-04-02 08:10:00','Đã lập','Đủ điều kiện','2028-04-02 08:10:00','Test UC18',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',0),
    ('HSUC18X','TSUC18X','KYUC18','THCS004','PTUC18X','UC18004',
     '2028-04-02 08:15:00','Đã lập','Đủ điều kiện','2028-04-02 08:15:00','Ngoài phạm vi tài khoản NSCHAM1',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',0)
ON DUPLICATE KEY UPDATE
    maPhongThi=VALUES(maPhongThi),soBaoDanh=VALUES(soBaoDanh),
    trangThai='Đã lập',ketQuaXacNhan='Đủ điều kiện',duDieuKien=1,
    diemUuTien=VALUES(diemUuTien),trangThaiDuThi='Dự thi',daDuThi=0;

INSERT INTO BaiThi
    (maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi,maPhach,diemSo,trangThai)
VALUES
    ('BTUC1801','HSUC1801','KYUC18','TOAN','PTUC18A','2028-06-06','UC1801',NULL,'Chưa chấm'),
    ('BTUC1802','HSUC1802','KYUC18','TOAN','PTUC18A','2028-06-06','UC1802',NULL,'Chưa chấm'),
    ('BTUC1803','HSUC1803','KYUC18','TOAN','PTUC18A','2028-06-06','UC1803',NULL,'Chưa chấm'),
    ('BTUC18X','HSUC18X','KYUC18','TOAN','PTUC18X','2028-06-06','UC18XX',NULL,'Chưa chấm')
ON DUPLICATE KEY UPDATE
    maPhongThi=VALUES(maPhongThi),ngayThi=VALUES(ngayThi),maPhach=VALUES(maPhach),
    diemSo=NULL,trangThai='Chưa chấm';

INSERT INTO NhanSu
    (maNhanSu,hoTen,ngaySinh,gioiTinh,CCCD,soDienThoai,email,diaChi,
     trangThaiHoatDong,maDonVi,maChucVu,maChuyenMon)
VALUES
    ('NSUC18','Giáo viên kiểm thử UC18','1988-08-18',1,'918100000001','0900181001',
     'uc18.cham@example.com','Dữ liệu test UC18','Đang hoạt động','DV003','CV004','CM01')
ON DUPLICATE KEY UPDATE
    hoTen=VALUES(hoTen),ngaySinh=VALUES(ngaySinh),gioiTinh=VALUES(gioiTinh),
    CCCD=VALUES(CCCD),soDienThoai=VALUES(soDienThoai),email=VALUES(email),
    diaChi=VALUES(diaChi),trangThaiHoatDong='Đang hoạt động',
    maDonVi=VALUES(maDonVi),maChucVu=VALUES(maChucVu),maChuyenMon=VALUES(maChuyenMon);

INSERT INTO TaiKhoan
    (maTaiKhoan,tenDangNhap,matKhau,trangThai,ngayTao,maVaiTro,maNhanSu,maThiSinh,maTruong,tenDangNhapCu)
VALUES
    ('TKUC18','NSCHAM1','$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.',
     'Hoạt động','2028-06-07 08:00:00','CHAM','NSUC18',NULL,NULL,NULL)
ON DUPLICATE KEY UPDATE
    tenDangNhap=VALUES(tenDangNhap),matKhau=VALUES(matKhau),trangThai='Hoạt động',
    maVaiTro='CHAM',maNhanSu='NSUC18',maThiSinh=NULL,maTruong=NULL,tenDangNhapCu=NULL;

INSERT INTO NhanSuKyTuyenSinh (maKyTuyenSinh,maNhanSu)
VALUES ('KYUC18','NSUC18')
ON DUPLICATE KEY UPDATE maNhanSu=VALUES(maNhanSu);

INSERT INTO HoiDong
    (maHoiDong,maKyTuyenSinh,tenHoiDong,loaiHoiDong,ngayThanhLap,trangThai)
VALUES
    ('HDCHUC18','KYUC18','Hội đồng chấm thi kiểm thử UC18','Chấm thi','2028-06-07','Đang hoạt động')
ON DUPLICATE KEY UPDATE
    tenHoiDong=VALUES(tenHoiDong),loaiHoiDong='Chấm thi',
    ngayThanhLap=VALUES(ngayThanhLap),trangThai='Đang hoạt động';

INSERT INTO PhanCong
    (maPhanCong,maHoiDong,maKyTuyenSinh,maNhanSu,maMonThi,maPhongThi,maDiemThi,
     vaiTro,nhiemVu,ngayPhanCong,trangThai,ghiChu)
VALUES
    ('PCUC18','HDCHUC18','KYUC18','NSUC18','TOAN','PTUC18A','DTUC18',
     'Cán bộ chấm thi','Nhập điểm ba bài thi theo số phách','2028-06-07 08:00:00','Đang thực hiện','Test UC18')
ON DUPLICATE KEY UPDATE
    maHoiDong=VALUES(maHoiDong),maNhanSu=VALUES(maNhanSu),maMonThi=VALUES(maMonThi),
    maPhongThi=VALUES(maPhongThi),maDiemThi=VALUES(maDiemThi),vaiTro=VALUES(vaiTro),
    nhiemVu=VALUES(nhiemVu),ngayPhanCong=VALUES(ngayPhanCong),
    trangThai='Đang thực hiện',ghiChu=VALUES(ghiChu);

INSERT INTO PhamViCham (maPhanCong,maBaiThi)
VALUES
    ('PCUC18','BTUC1801'),
    ('PCUC18','BTUC1802'),
    ('PCUC18','BTUC1803');

COMMIT;

-- Trạng thái sẵn sàng mong đợi: 3 bài thuộc phạm vi, 0 bài đã có điểm;
-- bài BTUC18X không xuất hiện khi đăng nhập bằng NSCHAM1.
SELECT
    k.maKyTuyenSinh,
    k.namHoc,
    tk.tenDangNhap,
    pc.maMonThi,
    pc.maPhongThi,
    COUNT(pv.maBaiThi) AS soBaiTrongPhamVi,
    SUM(CASE WHEN b.diemSo IS NOT NULL THEN 1 ELSE 0 END) AS soBaiDaCoDiem
FROM KyTuyenSinh k
JOIN PhanCong pc ON pc.maKyTuyenSinh=k.maKyTuyenSinh
JOIN TaiKhoan tk ON tk.maNhanSu=pc.maNhanSu
LEFT JOIN PhamViCham pv ON pv.maPhanCong=pc.maPhanCong
LEFT JOIN BaiThi b ON b.maBaiThi=pv.maBaiThi
WHERE k.maKyTuyenSinh='KYUC18' AND pc.maPhanCong='PCUC18'
GROUP BY k.maKyTuyenSinh,k.namHoc,tk.tenDangNhap,pc.maMonThi,pc.maPhongThi;
