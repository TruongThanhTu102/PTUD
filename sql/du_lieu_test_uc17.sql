-- Dữ liệu kiểm thử độc lập cho UC17 - Quản lý phách.
-- Chạy tệp này sau khi đã nhập sql/tuyensinh_lop10_demo.sql.
-- Có thể chạy cùng du_lieu_test_uc14.sql và du_lieu_test_uc18.sql vì toàn bộ
-- mã nghiệp vụ của fixture này dùng tiền tố UC17 và chỉ thuộc KYUC17.
--
-- Tài khoản kiểm thử có sẵn: NSPHACH / Demo123!
-- Kỳ cần chọn: năm học 2029-2030 (mã KYUC17).
--
-- Các tình huống kiểm thử:
--   1. Môn Toán có 3 bài chưa có phách; tạo trước, kiểm tra rồi lưu.
--   2. P29TOAN009 đã tồn tại; phách mới phải duy nhất và bắt đầu từ số 010.
--   3. BTUC1705 vắng thi nên không được đưa vào danh sách tạo phách.
--   4. Môn Văn có 2 bài chưa có phách để kiểm thử lần tạo thứ hai.
--   5. Môn Anh chỉ có bài đã tạo phách, không hiển thị nút tạo số phách.
--   6. Tra cứu P29TOAN009 trả về BTUC1704 mà không lộ thông tin thí sinh.
--
-- Có thể nhập lại tệp này để đưa riêng dữ liệu UC17 về trạng thái ban đầu.

USE tuyensinh_lop10_demo;

START TRANSACTION;

INSERT INTO KyTuyenSinh (
    maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,
    ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,
    ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,
    ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,
    trangThaiCongBoDiem,ngayCongBoDiem,trangThaiCongBoKetQua,ngayCongBoKetQua,
    duKienCongBoDiem,duKienCongBoKetQua,trangThai
) VALUES (
    'KYUC17','Năm học 2029 - 2030 - Test UC17',2029,'2029-2030',
    '2029-04-01','2029-07-31','2029-04-01 07:00:00','2029-04-30 17:00:00',
    '2029-05-02 07:00:00','2029-05-07 17:00:00','2029-06-06','2029-06-07',
    '2029-06-18 07:00:00','2029-06-23 17:00:00','2029-06-27 07:00:00','2029-07-05 17:00:00',
    0,NULL,0,NULL,'2029-06-17 08:00:00','2029-07-05 16:00:00','Chưa diễn ra'
) ON DUPLICATE KEY UPDATE
    tenKyTuyenSinh=VALUES(tenKyTuyenSinh),namTuyenSinh=VALUES(namTuyenSinh),namHoc=VALUES(namHoc),
    ngayBatDau=VALUES(ngayBatDau),ngayKetThuc=VALUES(ngayKetThuc),
    ngayBatDauDangKy=VALUES(ngayBatDauDangKy),ngayKetThucDangKy=VALUES(ngayKetThucDangKy),
    ngayBatDauDieuChinh=VALUES(ngayBatDauDieuChinh),ngayKetThucDieuChinh=VALUES(ngayKetThucDieuChinh),
    ngayBatDauThi=VALUES(ngayBatDauThi),ngayKetThucThi=VALUES(ngayKetThucThi),
    ngayBatDauPhucKhao=VALUES(ngayBatDauPhucKhao),ngayKetThucPhucKhao=VALUES(ngayKetThucPhucKhao),
    ngayBatDauXetTuyen=VALUES(ngayBatDauXetTuyen),ngayKetThucXetTuyen=VALUES(ngayKetThucXetTuyen),
    trangThaiCongBoDiem=0,ngayCongBoDiem=NULL,
    trangThaiCongBoKetQua=0,ngayCongBoKetQua=NULL,
    duKienCongBoDiem=VALUES(duKienCongBoDiem),duKienCongBoKetQua=VALUES(duKienCongBoKetQua),
    trangThai='Chưa diễn ra';

INSERT INTO DiemThi
    (maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi,trangThai)
VALUES
    ('DTUC17','KYUC17','THPT012','Điểm thi kiểm thử UC17','Dữ liệu kiểm thử độc lập UC17',1,'Hoạt động')
ON DUPLICATE KEY UPDATE
    tenDiemThi=VALUES(tenDiemThi),diaChi=VALUES(diaChi),
    soPhongThi=VALUES(soPhongThi),trangThai=VALUES(trangThai);

INSERT INTO PhongThi
    (maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi,soLuongThiSinh,sucChua,trangThai)
VALUES
    ('PTUC17A','DTUC17','KYUC17','Phòng kiểm thử tạo phách UC17',8,24,'Hoạt động')
ON DUPLICATE KEY UPDATE
    tenPhongThi=VALUES(tenPhongThi),soLuongThiSinh=VALUES(soLuongThiSinh),
    sucChua=VALUES(sucChua),trangThai=VALUES(trangThai);

INSERT INTO LichThi
    (maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai,heSo)
VALUES
    ('KYUC17','TOAN','2029-06-06','07:30:00','Sáng',120,1.00),
    ('KYUC17','VAN','2029-06-06','14:00:00','Chiều',120,1.00),
    ('KYUC17','ANH','2029-06-07','07:30:00','Sáng',90,1.00)
ON DUPLICATE KEY UPDATE
    ngayThi=VALUES(ngayThi),gioBatDau=VALUES(gioBatDau),
    buoiThi=VALUES(buoiThi),thoiGianLamBai=VALUES(thoiGianLamBai),heSo=VALUES(heSo);

INSERT INTO ThiSinh
    (maThiSinh,hoTen,ngaySinh,gioiTinh,CCCD,diaChi,soDienThoai,email)
VALUES
    ('TSUC1701','Nguyễn Hải Anh','2014-01-12',0,'917000000001','Dữ liệu test UC17','0900170001','uc17.ts01@example.com'),
    ('TSUC1702','Trần Minh Khoa','2014-02-18',1,'917000000002','Dữ liệu test UC17','0900170002','uc17.ts02@example.com'),
    ('TSUC1703','Lê Ngọc Mai','2014-03-24',0,'917000000003','Dữ liệu test UC17','0900170003','uc17.ts03@example.com'),
    ('TSUC1704','Phạm Quốc Bảo','2014-04-30',1,'917000000004','Dữ liệu test UC17','0900170004','uc17.ts04@example.com'),
    ('TSUC1705','Võ Thanh Hà','2014-05-16',0,'917000000005','Dữ liệu test UC17','0900170005','uc17.ts05@example.com'),
    ('TSUC1706','Đặng Hoàng Nam','2014-06-22',1,'917000000006','Dữ liệu test UC17','0900170006','uc17.ts06@example.com'),
    ('TSUC1707','Bùi Khánh Linh','2014-07-28',0,'917000000007','Dữ liệu test UC17','0900170007','uc17.ts07@example.com'),
    ('TSUC1708','Đỗ Đức Minh','2014-08-14',1,'917000000008','Dữ liệu test UC17','0900170008','uc17.ts08@example.com')
ON DUPLICATE KEY UPDATE
    hoTen=VALUES(hoTen),ngaySinh=VALUES(ngaySinh),gioiTinh=VALUES(gioiTinh),
    CCCD=VALUES(CCCD),diaChi=VALUES(diaChi),soDienThoai=VALUES(soDienThoai),email=VALUES(email);

INSERT INTO HoSoTuyenSinh (
    maHoSo,maThiSinh,maKyTuyenSinh,maTruong,maPhongThi,soBaoDanh,
    ngayLap,trangThai,ketQuaXacNhan,ngayXacNhan,ghiChu,duDieuKien,
    thongTinHocTap,doiTuongUuTien,khuVucTuyenSinh,trangThaiUuTien,
    diemUuTien,trangThaiDuThi,daDuThi
) VALUES
    ('HSUC1701','TSUC1701','KYUC17','THCS004','PTUC17A','UC17001','2029-04-02 08:00:00','Đã lập','Đủ điều kiện','2029-04-02 08:00:00','Test UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1702','TSUC1702','KYUC17','THCS004','PTUC17A','UC17002','2029-04-02 08:05:00','Đã lập','Đủ điều kiện','2029-04-02 08:05:00','Test UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1703','TSUC1703','KYUC17','THCS004','PTUC17A','UC17003','2029-04-02 08:10:00','Đã lập','Đủ điều kiện','2029-04-02 08:10:00','Test UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1704','TSUC1704','KYUC17','THCS004','PTUC17A','UC17004','2029-04-02 08:15:00','Đã lập','Đủ điều kiện','2029-04-02 08:15:00','Bài đã có phách UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1705','TSUC1705','KYUC17','THCS004','PTUC17A','UC17005','2029-04-02 08:20:00','Đã lập','Đủ điều kiện','2029-04-02 08:20:00','Thí sinh vắng thi UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',0),
    ('HSUC1706','TSUC1706','KYUC17','THCS004','PTUC17A','UC17006','2029-04-02 08:25:00','Đã lập','Đủ điều kiện','2029-04-02 08:25:00','Test UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1707','TSUC1707','KYUC17','THCS004','PTUC17A','UC17007','2029-04-02 08:30:00','Đã lập','Đủ điều kiện','2029-04-02 08:30:00','Test UC17',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1708','TSUC1708','KYUC17','THCS004','PTUC17A','UC17008','2029-04-02 08:35:00','Đã lập','Đủ điều kiện','2029-04-02 08:35:00','Môn không còn bài cần tạo phách',1,'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1)
ON DUPLICATE KEY UPDATE
    maPhongThi=VALUES(maPhongThi),soBaoDanh=VALUES(soBaoDanh),
    trangThai='Đã lập',ketQuaXacNhan='Đủ điều kiện',duDieuKien=1,
    diemUuTien=VALUES(diemUuTien),trangThaiDuThi=VALUES(trangThaiDuThi),daDuThi=VALUES(daDuThi);

INSERT INTO BaiThi
    (maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi,maPhach,diemSo,trangThai)
VALUES
    ('BTUC1701','HSUC1701','KYUC17','TOAN','PTUC17A','2029-06-06',NULL,NULL,'Chưa chấm'),
    ('BTUC1702','HSUC1702','KYUC17','TOAN','PTUC17A','2029-06-06',NULL,NULL,'Chưa chấm'),
    ('BTUC1703','HSUC1703','KYUC17','TOAN','PTUC17A','2029-06-06',NULL,NULL,'Chưa chấm'),
    ('BTUC1704','HSUC1704','KYUC17','TOAN','PTUC17A','2029-06-06','P29TOAN009',NULL,'Chưa chấm'),
    ('BTUC1705','HSUC1705','KYUC17','TOAN','PTUC17A','2029-06-06',NULL,NULL,'Vắng thi'),
    ('BTUC1706','HSUC1706','KYUC17','VAN','PTUC17A','2029-06-06',NULL,NULL,'Chưa chấm'),
    ('BTUC1707','HSUC1707','KYUC17','VAN','PTUC17A','2029-06-06',NULL,NULL,'Chưa chấm'),
    ('BTUC1708','HSUC1708','KYUC17','ANH','PTUC17A','2029-06-07','P29ANH001',NULL,'Chưa chấm')
ON DUPLICATE KEY UPDATE
    maPhongThi=VALUES(maPhongThi),ngayThi=VALUES(ngayThi),maPhach=VALUES(maPhach),
    diemSo=NULL,trangThai=VALUES(trangThai);

COMMIT;

-- Trạng thái sẵn sàng mong đợi:
--   TOAN: 3 bài cần tạo phách, 1 bài đã có phách, 1 bài vắng thi.
--   VAN:  2 bài cần tạo phách.
--   ANH:  0 bài cần tạo phách, 1 bài đã có phách.
SELECT
    b.maMonThi,
    SUM(CASE WHEN b.maPhach IS NULL AND b.trangThai<>'Vắng thi' THEN 1 ELSE 0 END) AS soBaiCanTaoPhach,
    SUM(CASE WHEN b.maPhach IS NOT NULL THEN 1 ELSE 0 END) AS soBaiDaCoPhach,
    SUM(CASE WHEN b.trangThai='Vắng thi' THEN 1 ELSE 0 END) AS soBaiVangThi
FROM BaiThi b
WHERE b.maKyTuyenSinh='KYUC17'
GROUP BY b.maMonThi
ORDER BY b.maMonThi;
