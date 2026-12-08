-- Dữ liệu kiểm thử độc lập cho UC14 - Công bố kết quả xét tuyển.
-- Chạy tệp này sau khi đã nhập sql/tuyensinh_lop10_demo.sql.
--
-- Tài khoản thực hiện: NSSO / Demo123!
-- Kỳ cần chọn: năm học 2023-2024 (mã KYUC14).
-- Quy trình kiểm thử:
--   1. Chọn "Công bố điểm thi" và xác nhận.
--   2. Chọn "Công bố kết quả xét tuyển" và xác nhận.
--   3. Hệ thống phải công bố thành công 6 kết quả của 3 thí sinh.
--   4. Bấm "Xóa dữ liệu test và đặt lại UC14" để kiểm thử lại từ đầu.
--
-- Fixture dùng hai năm học cũ và toàn bộ mã riêng có tiền tố UC14 nên không
-- thay đổi KY2024-KY2027 đang được các UC khác sử dụng. Nút đặt lại trên
-- giao diện chỉ xóa kết quả phát sinh của KYUC14; không cần nhập lại tệp SQL.

USE tuyensinh_lop10_demo;

START TRANSACTION;

-- Xóa kết quả do lần chạy UC14 trước tạo ra; không đụng tới kết quả kỳ khác.
DELETE q
FROM KetQuaXetTuyen q
JOIN NguyenVong n ON n.maNguyenVong=q.maNguyenVong
WHERE n.maKyTuyenSinh='KYUC14';

-- Năm 2022-2023 chỉ làm nguồn điểm chuẩn của năm trước.
INSERT INTO KyTuyenSinh (
    maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,
    ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,
    ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,
    ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,
    trangThaiCongBoDiem,ngayCongBoDiem,trangThaiCongBoKetQua,ngayCongBoKetQua,
    duKienCongBoDiem,duKienCongBoKetQua,trangThai
) VALUES (
    'KYUC14PREV','Năm học 2022 - 2023 - Nguồn điểm chuẩn UC14',2022,'2022-2023',
    '2022-04-01','2022-07-31','2022-04-01 07:00:00','2022-04-30 17:00:00',
    '2022-05-02 07:00:00','2022-05-07 17:00:00','2022-06-01','2022-06-02',
    '2022-06-11 07:00:00','2022-06-15 17:00:00','2022-06-16 07:00:00','2022-06-20 17:00:00',
    1,'2022-06-10 08:00:00',1,'2022-06-21 08:00:00',
    '2022-06-10 08:00:00','2022-06-21 08:00:00','Đã kết thúc'
) ON DUPLICATE KEY UPDATE
    tenKyTuyenSinh=VALUES(tenKyTuyenSinh),namHoc=VALUES(namHoc),
    trangThaiCongBoDiem=1,ngayCongBoDiem=VALUES(ngayCongBoDiem),
    trangThaiCongBoKetQua=1,ngayCongBoKetQua=VALUES(ngayCongBoKetQua),
    trangThai='Đã kết thúc';

-- Kỳ chuyên dùng để thực hiện UC14; tất cả mốc đều đã qua ở thời điểm hiện tại.
INSERT INTO KyTuyenSinh (
    maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,
    ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,
    ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,
    ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,
    trangThaiCongBoDiem,ngayCongBoDiem,trangThaiCongBoKetQua,ngayCongBoKetQua,
    duKienCongBoDiem,duKienCongBoKetQua,trangThai
) VALUES (
    'KYUC14','Năm học 2023 - 2024 - Test UC14',2023,'2023-2024',
    '2023-04-01','2023-07-31','2023-04-01 07:00:00','2023-04-30 17:00:00',
    '2023-05-02 07:00:00','2023-05-07 17:00:00','2023-06-01','2023-06-02',
    '2023-06-11 07:00:00','2023-06-15 17:00:00','2023-06-16 07:00:00','2023-06-20 17:00:00',
    0,NULL,0,NULL,'2023-06-10 08:00:00','2023-06-21 08:00:00','Đã kết thúc'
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
    trangThai='Đã kết thúc';

-- Chỉ tiêu của năm trước là điều kiện khóa ngoại để lưu điểm chuẩn.
INSERT INTO ChiTieuTuyenSinh
    (maChiTieu,maKyTuyenSinh,maTruong,soLuongChiTieu,khaNangTiepNhan,trangThai)
VALUES
    ('CTUC14P1','KYUC14PREV','THPT011',1,10,'Đang áp dụng'),
    ('CTUC14P2','KYUC14PREV','THPT012',1,10,'Đang áp dụng'),
    ('CTUC14C1','KYUC14','THPT011',1,10,'Đang áp dụng'),
    ('CTUC14C2','KYUC14','THPT012',1,10,'Đang áp dụng')
ON DUPLICATE KEY UPDATE
    soLuongChiTieu=VALUES(soLuongChiTieu),
    khaNangTiepNhan=VALUES(khaNangTiepNhan),
    trangThai=VALUES(trangThai);

-- KYUC14 phải dùng điểm chuẩn của KYUC14PREV (năm liền trước).
INSERT INTO DiemChuan (maKyTuyenSinh,maTruong,thuTuNguyenVong,diemChuan)
VALUES
    ('KYUC14PREV','THPT011',1,22.00),
    ('KYUC14PREV','THPT011',2,22.25),
    ('KYUC14PREV','THPT011',3,22.50),
    ('KYUC14PREV','THPT012',1,19.50),
    ('KYUC14PREV','THPT012',2,19.75),
    ('KYUC14PREV','THPT012',3,20.00)
ON DUPLICATE KEY UPDATE diemChuan=VALUES(diemChuan);

INSERT INTO DiemThi
    (maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi,trangThai)
VALUES
    ('DTUC14','KYUC14','THPT011','Điểm thi kiểm thử UC14','Dữ liệu kiểm thử độc lập UC14',1,'Hoạt động')
ON DUPLICATE KEY UPDATE
    tenDiemThi=VALUES(tenDiemThi),diaChi=VALUES(diaChi),
    soPhongThi=VALUES(soPhongThi),trangThai=VALUES(trangThai);

INSERT INTO PhongThi
    (maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi,soLuongThiSinh,sucChua,trangThai)
VALUES
    ('PTUC14','DTUC14','KYUC14','Phòng test UC14',3,24,'Hoạt động')
ON DUPLICATE KEY UPDATE
    tenPhongThi=VALUES(tenPhongThi),soLuongThiSinh=VALUES(soLuongThiSinh),
    sucChua=VALUES(sucChua),trangThai=VALUES(trangThai);

INSERT INTO LichThi
    (maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai,heSo)
VALUES
    ('KYUC14','TOAN','2023-06-01','07:30:00','Sáng',120,1.00),
    ('KYUC14','VAN','2023-06-01','14:00:00','Chiều',120,1.00),
    ('KYUC14','ANH','2023-06-02','07:30:00','Sáng',90,1.00)
ON DUPLICATE KEY UPDATE
    ngayThi=VALUES(ngayThi),gioBatDau=VALUES(gioBatDau),
    buoiThi=VALUES(buoiThi),thoiGianLamBai=VALUES(thoiGianLamBai),heSo=VALUES(heSo);

INSERT INTO ThiSinh
    (maThiSinh,hoTen,ngaySinh,gioiTinh,CCCD,diaChi,soDienThoai,email)
VALUES
    ('TSUC1401','Nguyễn An Bình','2008-01-15',1,'914000000001','Dữ liệu test UC14','0900140001','uc14.ts01@example.com'),
    ('TSUC1402','Trần Minh Châu','2008-03-20',0,'914000000002','Dữ liệu test UC14','0900140002','uc14.ts02@example.com'),
    ('TSUC1403','Lê Gia Huy','2008-05-25',1,'914000000003','Dữ liệu test UC14','0900140003','uc14.ts03@example.com')
ON DUPLICATE KEY UPDATE
    hoTen=VALUES(hoTen),ngaySinh=VALUES(ngaySinh),gioiTinh=VALUES(gioiTinh),
    CCCD=VALUES(CCCD),diaChi=VALUES(diaChi),soDienThoai=VALUES(soDienThoai),email=VALUES(email);

INSERT INTO HoSoTuyenSinh (
    maHoSo,maThiSinh,maKyTuyenSinh,maTruong,maPhongThi,soBaoDanh,
    ngayLap,trangThai,ketQuaXacNhan,ngayXacNhan,ghiChu,duDieuKien,
    thongTinHocTap,doiTuongUuTien,khuVucTuyenSinh,trangThaiUuTien,
    diemUuTien,trangThaiDuThi,daDuThi
) VALUES
    ('HSUC1401','TSUC1401','KYUC14','THCS004','PTUC14','UC14001',
     '2023-04-02 08:00:00','Đã lập','Đủ điều kiện','2023-04-02 08:00:00','Test UC14',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1402','TSUC1402','KYUC14','THCS004','PTUC14','UC14002',
     '2023-04-02 08:05:00','Đã lập','Đủ điều kiện','2023-04-02 08:05:00','Test UC14',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1),
    ('HSUC1403','TSUC1403','KYUC14','THCS004','PTUC14','UC14003',
     '2023-04-02 08:10:00','Đã lập','Đủ điều kiện','2023-04-02 08:10:00','Test UC14',1,
     'Đủ điều kiện dự tuyển','Không thuộc diện ưu tiên','Khu vực test','Không áp dụng',0.00,'Dự thi',1)
ON DUPLICATE KEY UPDATE
    maPhongThi=VALUES(maPhongThi),soBaoDanh=VALUES(soBaoDanh),
    trangThai='Đã lập',ketQuaXacNhan='Đủ điều kiện',duDieuKien=1,
    diemUuTien=VALUES(diemUuTien),trangThaiDuThi='Dự thi',daDuThi=1;

INSERT INTO NguyenVong
    (maNguyenVong,maHoSo,maKyTuyenSinh,maTruong,thuTuNguyenVong,ngayDangKy,ngayCapNhat,trangThai)
VALUES
    ('NVUC1401A','HSUC1401','KYUC14','THPT011',1,'2023-04-03 09:00:00',NULL,'Đã chốt'),
    ('NVUC1401B','HSUC1401','KYUC14','THPT012',2,'2023-04-03 09:00:00',NULL,'Đã chốt'),
    ('NVUC1402A','HSUC1402','KYUC14','THPT011',1,'2023-04-03 09:05:00',NULL,'Đã chốt'),
    ('NVUC1402B','HSUC1402','KYUC14','THPT012',2,'2023-04-03 09:05:00',NULL,'Đã chốt'),
    ('NVUC1403A','HSUC1403','KYUC14','THPT011',1,'2023-04-03 09:10:00',NULL,'Đã chốt'),
    ('NVUC1403B','HSUC1403','KYUC14','THPT012',2,'2023-04-03 09:10:00',NULL,'Đã chốt')
ON DUPLICATE KEY UPDATE
    maTruong=VALUES(maTruong),thuTuNguyenVong=VALUES(thuTuNguyenVong),
    ngayDangKy=VALUES(ngayDangKy),ngayCapNhat=NULL,trangThai='Đã chốt';

INSERT INTO BaiThi
    (maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi,maPhach,diemSo,trangThai)
VALUES
    ('BTUC1401T','HSUC1401','KYUC14','TOAN','PTUC14','2023-06-01','UC1401',7.00,'Đã chấm'),
    ('BTUC1401V','HSUC1401','KYUC14','VAN','PTUC14','2023-06-01','UC1401',7.00,'Đã chấm'),
    ('BTUC1401A','HSUC1401','KYUC14','ANH','PTUC14','2023-06-02','UC1401',7.00,'Đã chấm'),
    ('BTUC1402T','HSUC1402','KYUC14','TOAN','PTUC14','2023-06-01','UC1402',6.00,'Đã chấm'),
    ('BTUC1402V','HSUC1402','KYUC14','VAN','PTUC14','2023-06-01','UC1402',6.00,'Đã chấm'),
    ('BTUC1402A','HSUC1402','KYUC14','ANH','PTUC14','2023-06-02','UC1402',6.00,'Đã chấm'),
    ('BTUC1403T','HSUC1403','KYUC14','TOAN','PTUC14','2023-06-01','UC1403',8.50,'Đã chấm'),
    ('BTUC1403V','HSUC1403','KYUC14','VAN','PTUC14','2023-06-01','UC1403',8.00,'Đã chấm'),
    ('BTUC1403A','HSUC1403','KYUC14','ANH','PTUC14','2023-06-02','UC1403',8.50,'Đã chấm')
ON DUPLICATE KEY UPDATE
    ngayThi=VALUES(ngayThi),maPhach=VALUES(maPhach),
    diemSo=VALUES(diemSo),trangThai='Đã chấm';

COMMIT;

-- Kết quả dự kiến trước khi công bố:
--   Nguyễn An Bình: 21.00, trượt NV1 (22.00), đậu NV2 (19.75).
--   Trần Minh Châu: 18.00, không đậu cả hai nguyện vọng.
--   Lê Gia Huy:     25.00, đậu NV1; NV2 không đậu do đã trúng NV ưu tiên hơn.
SELECT
    k.maKyTuyenSinh,
    k.namHoc,
    k.trangThaiCongBoDiem,
    k.trangThaiCongBoKetQua,
    COUNT(DISTINCT h.maHoSo) AS soHoSo,
    COUNT(DISTINCT n.maNguyenVong) AS soNguyenVong,
    COUNT(DISTINCT b.maBaiThi) AS soBaiThi
FROM KyTuyenSinh k
LEFT JOIN HoSoTuyenSinh h ON h.maKyTuyenSinh=k.maKyTuyenSinh
LEFT JOIN NguyenVong n ON n.maHoSo=h.maHoSo
LEFT JOIN BaiThi b ON b.maHoSo=h.maHoSo
WHERE k.maKyTuyenSinh='KYUC14'
GROUP BY k.maKyTuyenSinh,k.namHoc,k.trangThaiCongBoDiem,k.trangThaiCongBoKetQua;
