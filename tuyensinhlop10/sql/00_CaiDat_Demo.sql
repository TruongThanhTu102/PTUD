SET NAMES utf8mb4;
SET time_zone = '+07:00';
-- DREAM TEAM | MySQL 8.0.16+ / MariaDB 10.4+ | UTF-8
-- Import vào database mới; không xóa dữ liệu hiện có.
CREATE DATABASE IF NOT EXISTS tuyensinh_lop10_demo CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE tuyensinh_lop10_demo;
CREATE TABLE ChucVu (maChucVu VARCHAR(20) PRIMARY KEY, tenChucVu VARCHAR(100) NOT NULL UNIQUE, moTa VARCHAR(500)) ENGINE=InnoDB;
CREATE TABLE ChuyenMon (maChuyenMon VARCHAR(20) PRIMARY KEY, tenChuyenMon VARCHAR(100) NOT NULL UNIQUE, moTa VARCHAR(500)) ENGINE=InnoDB;
CREATE TABLE DonViCongTac (maDonVi VARCHAR(20) PRIMARY KEY, tenDonVi VARCHAR(200) NOT NULL, diaChi VARCHAR(255), soDienThoai VARCHAR(15), email VARCHAR(254)) ENGINE=InnoDB;
CREATE TABLE TruongTHCS (maTruong VARCHAR(20) PRIMARY KEY, tenTruong VARCHAR(200) NOT NULL, diaChi VARCHAR(255), soDienThoai VARCHAR(15), email VARCHAR(254), trangThai ENUM('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động') ENGINE=InnoDB;
CREATE TABLE TruongTHPT (maTruong VARCHAR(20) PRIMARY KEY, tenTruong VARCHAR(200) NOT NULL, loaiTruong VARCHAR(50), diaChi VARCHAR(255) NOT NULL, soDienThoai VARCHAR(15), email VARCHAR(254), trangThai ENUM('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động') ENGINE=InnoDB;
CREATE TABLE NhanSu (maNhanSu VARCHAR(20) PRIMARY KEY, hoTen VARCHAR(100) NOT NULL, ngaySinh DATE, gioiTinh TINYINT CHECK(gioiTinh IN(0,1,2)), CCCD VARCHAR(12) UNIQUE, soDienThoai VARCHAR(15), email VARCHAR(254), diaChi VARCHAR(255), trangThaiHoatDong ENUM('Đang hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Đang hoạt động', maDonVi VARCHAR(20) NOT NULL, maChucVu VARCHAR(20), maChuyenMon VARCHAR(20) NOT NULL, FOREIGN KEY(maDonVi) REFERENCES DonViCongTac(maDonVi), FOREIGN KEY(maChucVu) REFERENCES ChucVu(maChucVu), FOREIGN KEY(maChuyenMon) REFERENCES ChuyenMon(maChuyenMon)) ENGINE=InnoDB;
CREATE TABLE ThiSinh (maThiSinh VARCHAR(20) PRIMARY KEY, hoTen VARCHAR(100) NOT NULL, ngaySinh DATE NOT NULL, gioiTinh TINYINT NOT NULL CHECK(gioiTinh IN(0,1,2)), CCCD VARCHAR(12) UNIQUE, diaChi VARCHAR(255), soDienThoai VARCHAR(15), email VARCHAR(254)) ENGINE=InnoDB;
CREATE TABLE VaiTro (maVaiTro VARCHAR(20) PRIMARY KEY, tenVaiTro VARCHAR(100) NOT NULL UNIQUE, moTa VARCHAR(255), trangThai ENUM('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động') ENGINE=InnoDB;
CREATE TABLE QuyenTruyCap (maQuyen VARCHAR(20) PRIMARY KEY, tenQuyen VARCHAR(100) NOT NULL, moTaQuyen VARCHAR(255), trangThai ENUM('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động') ENGINE=InnoDB;
CREATE TABLE VaiTroQuyen (maVaiTro VARCHAR(20), maQuyen VARCHAR(20), PRIMARY KEY(maVaiTro,maQuyen), FOREIGN KEY(maVaiTro) REFERENCES VaiTro(maVaiTro), FOREIGN KEY(maQuyen) REFERENCES QuyenTruyCap(maQuyen)) ENGINE=InnoDB;
CREATE TABLE TaiKhoan (maTaiKhoan VARCHAR(20) PRIMARY KEY, tenDangNhap VARCHAR(100) NOT NULL UNIQUE, matKhau VARCHAR(255) NOT NULL, trangThai ENUM('Hoạt động','Bị khóa','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động', ngayTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, maVaiTro VARCHAR(20) NOT NULL, maNhanSu VARCHAR(20) UNIQUE, maThiSinh VARCHAR(20) UNIQUE, maTruong VARCHAR(20), FOREIGN KEY(maVaiTro) REFERENCES VaiTro(maVaiTro), FOREIGN KEY(maNhanSu) REFERENCES NhanSu(maNhanSu), FOREIGN KEY(maThiSinh) REFERENCES ThiSinh(maThiSinh), FOREIGN KEY(maTruong) REFERENCES TruongTHPT(maTruong), CHECK ((maNhanSu IS NOT NULL)+(maThiSinh IS NOT NULL)=1)) ENGINE=InnoDB;
CREATE TABLE KyTuyenSinh (maKyTuyenSinh VARCHAR(20) PRIMARY KEY, tenKyTuyenSinh VARCHAR(200) NOT NULL, namTuyenSinh INT NOT NULL, namHoc VARCHAR(9) NOT NULL, ngayBatDau DATE NOT NULL, ngayKetThuc DATE NOT NULL, ngayBatDauDangKy DATETIME NOT NULL, ngayKetThucDangKy DATETIME NOT NULL, ngayBatDauDieuChinh DATETIME NOT NULL, ngayKetThucDieuChinh DATETIME NOT NULL, ngayBatDauThi DATE NOT NULL, ngayKetThucThi DATE NOT NULL, ngayBatDauPhucKhao DATETIME NOT NULL, ngayKetThucPhucKhao DATETIME NOT NULL, ngayBatDauXetTuyen DATETIME NOT NULL, ngayKetThucXetTuyen DATETIME NOT NULL, trangThaiCongBoDiem BOOLEAN NOT NULL DEFAULT 0, ngayCongBoDiem DATETIME, trangThaiCongBoKetQua BOOLEAN NOT NULL DEFAULT 0, ngayCongBoKetQua DATETIME, trangThai ENUM('Chưa diễn ra','Đang diễn ra','Đã kết thúc') NOT NULL DEFAULT 'Chưa diễn ra', CHECK(ngayBatDau<=ngayKetThuc), CHECK(ngayBatDauDangKy<=ngayKetThucDangKy), CHECK(ngayBatDauDieuChinh<=ngayKetThucDieuChinh), CHECK(ngayBatDauThi<=ngayKetThucThi), CHECK(ngayBatDauPhucKhao<=ngayKetThucPhucKhao), CHECK(ngayBatDauXetTuyen<=ngayKetThucXetTuyen)) ENGINE=InnoDB;
CREATE TABLE MonThi (maMonThi VARCHAR(20) PRIMARY KEY, tenMonThi VARCHAR(100) NOT NULL UNIQUE, moTa VARCHAR(500)) ENGINE=InnoDB;
CREATE TABLE LichThi (maKyTuyenSinh VARCHAR(20), maMonThi VARCHAR(20), ngayThi DATE NOT NULL, gioBatDau TIME NOT NULL, buoiThi ENUM('Sáng','Chiều') NOT NULL, thoiGianLamBai INT NOT NULL CHECK(thoiGianLamBai>0), heSo DECIMAL(4,2) NOT NULL DEFAULT 1 CHECK(heSo>0), PRIMARY KEY(maKyTuyenSinh,maMonThi), FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh), FOREIGN KEY(maMonThi) REFERENCES MonThi(maMonThi)) ENGINE=InnoDB;
CREATE TABLE DiemThi (maDiemThi VARCHAR(20) PRIMARY KEY, maKyTuyenSinh VARCHAR(20) NOT NULL, maTruong VARCHAR(20) NOT NULL, tenDiemThi VARCHAR(200) NOT NULL, diaChi VARCHAR(255) NOT NULL, soPhongThi INT NOT NULL DEFAULT 0 CHECK(soPhongThi>=0), trangThai ENUM('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động', UNIQUE(maKyTuyenSinh,maTruong), UNIQUE(maDiemThi,maKyTuyenSinh), FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh), FOREIGN KEY(maTruong) REFERENCES TruongTHPT(maTruong)) ENGINE=InnoDB;
CREATE TABLE PhongThi (maPhongThi VARCHAR(20) PRIMARY KEY, maDiemThi VARCHAR(20) NOT NULL, maKyTuyenSinh VARCHAR(20) NOT NULL, tenPhongThi VARCHAR(100) NOT NULL, soLuongThiSinh INT NOT NULL DEFAULT 0 CHECK(soLuongThiSinh>=0), sucChua INT NOT NULL DEFAULT 24 CHECK(sucChua>0), trangThai ENUM('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động', UNIQUE(maDiemThi,tenPhongThi), UNIQUE(maPhongThi,maKyTuyenSinh), FOREIGN KEY(maDiemThi,maKyTuyenSinh) REFERENCES DiemThi(maDiemThi,maKyTuyenSinh), CHECK(soLuongThiSinh<=sucChua)) ENGINE=InnoDB;
CREATE TABLE HoSoTuyenSinh (maHoSo VARCHAR(20) PRIMARY KEY, maThiSinh VARCHAR(20) NOT NULL, maKyTuyenSinh VARCHAR(20) NOT NULL, maTruong VARCHAR(20) NOT NULL, maPhongThi VARCHAR(20), soBaoDanh VARCHAR(20), ngayLap DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, trangThai ENUM('Đã lập','Đã xác nhận','Đã hủy') NOT NULL DEFAULT 'Đã lập', ketQuaXacNhan VARCHAR(100), ngayXacNhan DATETIME, ghiChu VARCHAR(500), duDieuKien BOOLEAN NOT NULL DEFAULT 1 CHECK(duDieuKien=1), thongTinHocTap VARCHAR(500), doiTuongUuTien VARCHAR(100), khuVucTuyenSinh VARCHAR(100), trangThaiUuTien VARCHAR(50), diemUuTien DECIMAL(5,2) NOT NULL DEFAULT 0 CHECK(diemUuTien>=0), trangThaiDuThi ENUM('Chưa đăng ký','Dự thi','Không dự thi') NOT NULL DEFAULT 'Chưa đăng ký', daDuThi BOOLEAN NOT NULL DEFAULT 0, UNIQUE(maThiSinh,maKyTuyenSinh), UNIQUE(maKyTuyenSinh,soBaoDanh), UNIQUE(maHoSo,maKyTuyenSinh), FOREIGN KEY(maThiSinh) REFERENCES ThiSinh(maThiSinh), FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh), FOREIGN KEY(maTruong) REFERENCES TruongTHCS(maTruong), FOREIGN KEY(maPhongThi,maKyTuyenSinh) REFERENCES PhongThi(maPhongThi,maKyTuyenSinh)) ENGINE=InnoDB;
CREATE TABLE ChiTieuTuyenSinh (maChiTieu VARCHAR(20) PRIMARY KEY, maKyTuyenSinh VARCHAR(20) NOT NULL, maTruong VARCHAR(20) NOT NULL, soLuongChiTieu INT NOT NULL CHECK(soLuongChiTieu>0), khaNangTiepNhan INT NOT NULL CHECK(khaNangTiepNhan>0), trangThai ENUM('Đang áp dụng','Ngừng áp dụng') NOT NULL DEFAULT 'Đang áp dụng', UNIQUE(maKyTuyenSinh,maTruong), FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh), FOREIGN KEY(maTruong) REFERENCES TruongTHPT(maTruong), CHECK(soLuongChiTieu<=khaNangTiepNhan)) ENGINE=InnoDB;
CREATE TABLE DiemChuan (maKyTuyenSinh VARCHAR(20), maTruong VARCHAR(20), thuTuNguyenVong TINYINT CHECK(thuTuNguyenVong BETWEEN 1 AND 3), diemChuan DECIMAL(5,2) NOT NULL CHECK(diemChuan>=0), PRIMARY KEY(maKyTuyenSinh,maTruong,thuTuNguyenVong), FOREIGN KEY(maKyTuyenSinh,maTruong) REFERENCES ChiTieuTuyenSinh(maKyTuyenSinh,maTruong)) ENGINE=InnoDB;
CREATE TABLE NguyenVong (maNguyenVong VARCHAR(20) PRIMARY KEY, maHoSo VARCHAR(20) NOT NULL, maKyTuyenSinh VARCHAR(20) NOT NULL, maTruong VARCHAR(20) NOT NULL, thuTuNguyenVong TINYINT NOT NULL CHECK(thuTuNguyenVong BETWEEN 1 AND 3), ngayDangKy DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, ngayCapNhat DATETIME DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP, trangThai ENUM('Đã đăng ký','Đã chốt') NOT NULL DEFAULT 'Đã đăng ký', UNIQUE(maHoSo,maTruong), UNIQUE(maHoSo,thuTuNguyenVong), UNIQUE(maNguyenVong,maHoSo), FOREIGN KEY(maHoSo,maKyTuyenSinh) REFERENCES HoSoTuyenSinh(maHoSo,maKyTuyenSinh), FOREIGN KEY(maKyTuyenSinh,maTruong) REFERENCES ChiTieuTuyenSinh(maKyTuyenSinh,maTruong)) ENGINE=InnoDB;
CREATE TABLE BaiThi (maBaiThi VARCHAR(20) PRIMARY KEY, maHoSo VARCHAR(20) NOT NULL, maKyTuyenSinh VARCHAR(20) NOT NULL, maMonThi VARCHAR(20) NOT NULL, maPhongThi VARCHAR(20) NOT NULL, ngayThi DATE NOT NULL, maPhach VARCHAR(20), diemSo DECIMAL(4,2) CHECK(diemSo BETWEEN 0 AND 10), trangThai ENUM('Chưa chấm','Đã chấm','Vắng thi') NOT NULL DEFAULT 'Chưa chấm', UNIQUE(maHoSo,maMonThi), UNIQUE(maKyTuyenSinh,maMonThi,maPhach), FOREIGN KEY(maHoSo,maKyTuyenSinh) REFERENCES HoSoTuyenSinh(maHoSo,maKyTuyenSinh), FOREIGN KEY(maKyTuyenSinh,maMonThi) REFERENCES LichThi(maKyTuyenSinh,maMonThi), FOREIGN KEY(maPhongThi,maKyTuyenSinh) REFERENCES PhongThi(maPhongThi,maKyTuyenSinh), CHECK(diemSo IS NULL OR maPhach IS NOT NULL)) ENGINE=InnoDB;
CREATE TABLE HoiDong (maHoiDong VARCHAR(20) PRIMARY KEY, maKyTuyenSinh VARCHAR(20) NOT NULL, tenHoiDong VARCHAR(200) NOT NULL, loaiHoiDong ENUM('Ra đề','Coi thi','Chấm thi','Phúc khảo') NOT NULL, ngayThanhLap DATE NOT NULL, trangThai ENUM('Đang hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Đang hoạt động', UNIQUE(maHoiDong,maKyTuyenSinh), FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh)) ENGINE=InnoDB;
CREATE TABLE PhanCong (maPhanCong VARCHAR(20) PRIMARY KEY, maHoiDong VARCHAR(20) NOT NULL, maKyTuyenSinh VARCHAR(20) NOT NULL, maNhanSu VARCHAR(20) NOT NULL, maMonThi VARCHAR(20) NOT NULL, maPhongThi VARCHAR(20), maDiemThi VARCHAR(20), vaiTro VARCHAR(100) NOT NULL, nhiemVu VARCHAR(255), ngayPhanCong DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, trangThai ENUM('Đã phân công','Đang thực hiện','Hoàn thành','Đã hủy') NOT NULL DEFAULT 'Đã phân công', ghiChu VARCHAR(500), FOREIGN KEY(maHoiDong,maKyTuyenSinh) REFERENCES HoiDong(maHoiDong,maKyTuyenSinh), FOREIGN KEY(maNhanSu) REFERENCES NhanSu(maNhanSu), FOREIGN KEY(maKyTuyenSinh,maMonThi) REFERENCES LichThi(maKyTuyenSinh,maMonThi), FOREIGN KEY(maPhongThi,maKyTuyenSinh) REFERENCES PhongThi(maPhongThi,maKyTuyenSinh), FOREIGN KEY(maDiemThi,maKyTuyenSinh) REFERENCES DiemThi(maDiemThi,maKyTuyenSinh), INDEX(maNhanSu,maKyTuyenSinh,maMonThi)) ENGINE=InnoDB;
CREATE TABLE PhamViCham (maPhanCong VARCHAR(20), maBaiThi VARCHAR(20), PRIMARY KEY(maPhanCong,maBaiThi), FOREIGN KEY(maPhanCong) REFERENCES PhanCong(maPhanCong), FOREIGN KEY(maBaiThi) REFERENCES BaiThi(maBaiThi)) ENGINE=InnoDB;
CREATE TABLE DonPhucKhao (maYeuCau VARCHAR(20) PRIMARY KEY, maBaiThi VARCHAR(20) NOT NULL UNIQUE, ngayYeuCau DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, lyDo VARCHAR(500) NOT NULL, trangThai ENUM('Đã gửi','Đã tiếp nhận','Đang chấm','Đã hoàn thành','Từ chối') NOT NULL DEFAULT 'Đã gửi', FOREIGN KEY(maBaiThi) REFERENCES BaiThi(maBaiThi)) ENGINE=InnoDB;
CREATE TABLE PhanCongPhucKhao (maYeuCau VARCHAR(20), viTri TINYINT CHECK(viTri IN(1,2)), maNhanSu VARCHAR(20) NOT NULL, maPhanCong VARCHAR(20) NOT NULL, diemCham DECIMAL(4,2) CHECK(diemCham BETWEEN 0 AND 10), ngayPhanCong DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, PRIMARY KEY(maYeuCau,viTri), UNIQUE(maYeuCau,maNhanSu), FOREIGN KEY(maYeuCau) REFERENCES DonPhucKhao(maYeuCau), FOREIGN KEY(maNhanSu) REFERENCES NhanSu(maNhanSu), FOREIGN KEY(maPhanCong) REFERENCES PhanCong(maPhanCong)) ENGINE=InnoDB;
CREATE TABLE KetQuaPhucKhao (maKetQuaPhucKhao VARCHAR(20) PRIMARY KEY, maYeuCauPhucKhao VARCHAR(20) NOT NULL UNIQUE, diemTruocPhucKhao DECIMAL(4,2) NOT NULL CHECK(diemTruocPhucKhao BETWEEN 0 AND 10), diemSauPhucKhao DECIMAL(4,2) NOT NULL CHECK(diemSauPhucKhao BETWEEN 0 AND 10), ngayCapNhat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP, trangThai ENUM('Chưa công bố','Đã công bố') NOT NULL DEFAULT 'Chưa công bố', maNhanSu VARCHAR(20) NOT NULL, maHoiDong VARCHAR(20) NOT NULL, FOREIGN KEY(maYeuCauPhucKhao) REFERENCES DonPhucKhao(maYeuCau), FOREIGN KEY(maNhanSu) REFERENCES NhanSu(maNhanSu), FOREIGN KEY(maHoiDong) REFERENCES HoiDong(maHoiDong)) ENGINE=InnoDB;
CREATE TABLE KetQuaXetTuyen (maKetQua VARCHAR(20) PRIMARY KEY, maNguyenVong VARCHAR(20) NOT NULL UNIQUE, maHoSo VARCHAR(20) NOT NULL, tongDiem DECIMAL(5,2) NOT NULL CHECK(tongDiem>=0), ketQua ENUM('Đậu','Không đậu') NOT NULL, ngayXet DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, trangThai ENUM('Chưa công bố','Đã công bố') NOT NULL DEFAULT 'Chưa công bố', daKiemTra BOOLEAN NOT NULL DEFAULT 0, hoSoTrungTuyen VARCHAR(20) GENERATED ALWAYS AS (CASE WHEN ketQua='Đậu' THEN maHoSo ELSE NULL END) STORED UNIQUE, FOREIGN KEY(maNguyenVong,maHoSo) REFERENCES NguyenVong(maNguyenVong,maHoSo)) ENGINE=InnoDB;
CREATE TABLE NhatKyHeThong (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, maTaiKhoan VARCHAR(20), hanhDong VARCHAR(100) NOT NULL, tenBang VARCHAR(100) NOT NULL, maBanGhi VARCHAR(100), duLieuCu LONGTEXT, duLieuMoi LONGTEXT, ngayTao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(maTaiKhoan) REFERENCES TaiKhoan(maTaiKhoan), INDEX(tenBang,maBanGhi)) ENGINE=InnoDB;
CREATE TABLE DotNhapExcel (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, maKyTuyenSinh VARCHAR(20), maTaiKhoan VARCHAR(20) NOT NULL, loaiNhap VARCHAR(50) NOT NULL, tenFile VARCHAR(255) NOT NULL, tongDong INT NOT NULL DEFAULT 0, soDongThanhCong INT NOT NULL DEFAULT 0, ngayNhap DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh), FOREIGN KEY(maTaiKhoan) REFERENCES TaiKhoan(maTaiKhoan)) ENGINE=InnoDB;
CREATE TABLE LoiNhapExcel (id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY, maDotNhap BIGINT UNSIGNED NOT NULL, soDong INT NOT NULL, noiDungLoi VARCHAR(500) NOT NULL, FOREIGN KEY(maDotNhap) REFERENCES DotNhapExcel(id)) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS NhanSuKyTuyenSinh (
    maKyTuyenSinh VARCHAR(20) NOT NULL,
    maNhanSu VARCHAR(20) NOT NULL,
    PRIMARY KEY (maKyTuyenSinh, maNhanSu),
    FOREIGN KEY (maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh) ON DELETE CASCADE,
    FOREIGN KEY (maNhanSu) REFERENCES NhanSu(maNhanSu)
) ENGINE=InnoDB;
ALTER TABLE HoSoTuyenSinh
    ADD COLUMN soHoSo BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    ADD UNIQUE KEY uq_HoSoTuyenSinh_soHoSo (soHoSo);
ALTER TABLE ThiSinh
    ADD COLUMN soThiSinh BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    ADD UNIQUE KEY uq_ThiSinh_soThiSinh (soThiSinh);
-- Báo cáo là view, không lưu trùng số liệu tổng hợp.
CREATE VIEW v_BaoCaoThongKe AS SELECT k.maKyTuyenSinh,k.namTuyenSinh, (SELECT COUNT(*) FROM HoSoTuyenSinh h WHERE h.maKyTuyenSinh=k.maKyTuyenSinh AND h.trangThaiDuThi='Dự thi' AND h.trangThai<>'Đã hủy') tongSoDangKy, (SELECT COUNT(*) FROM HoSoTuyenSinh h WHERE h.maKyTuyenSinh=k.maKyTuyenSinh AND h.daDuThi=1 AND h.trangThai<>'Đã hủy') tongSoDuThi, (SELECT COUNT(*) FROM KetQuaXetTuyen q JOIN NguyenVong n ON n.maNguyenVong=q.maNguyenVong WHERE n.maKyTuyenSinh=k.maKyTuyenSinh AND q.ketQua='Đậu' AND q.trangThai='Đã công bố') tongSoTrungTuyen FROM KyTuyenSinh k;
CREATE VIEW v_ChiTieu AS SELECT c.*, (SELECT COUNT(*) FROM NguyenVong n JOIN KetQuaXetTuyen q ON q.maNguyenVong=n.maNguyenVong WHERE n.maKyTuyenSinh=c.maKyTuyenSinh AND n.maTruong=c.maTruong AND q.ketQua='Đậu') soDaTuyen FROM ChiTieuTuyenSinh c;
CREATE VIEW v_ChamThiAnDanh AS SELECT p.maPhanCong,p.maNhanSu,b.maKyTuyenSinh,b.maMonThi,b.maPhach,b.diemSo,b.trangThai FROM PhamViCham v JOIN PhanCong p ON p.maPhanCong=v.maPhanCong JOIN HoiDong d ON d.maHoiDong=p.maHoiDong JOIN BaiThi b ON b.maBaiThi=v.maBaiThi AND b.maKyTuyenSinh=p.maKyTuyenSinh AND b.maMonThi=p.maMonThi WHERE d.loaiHoiDong='Chấm thi' AND p.trangThai<>'Đã hủy' AND b.maPhach IS NOT NULL;
CREATE VIEW v_DiemThiCongBo AS SELECT h.maThiSinh,h.maKyTuyenSinh,h.soBaoDanh,b.maMonThi,b.diemSo,b.trangThai FROM BaiThi b JOIN HoSoTuyenSinh h ON h.maHoSo=b.maHoSo JOIN KyTuyenSinh k ON k.maKyTuyenSinh=h.maKyTuyenSinh WHERE k.trangThaiCongBoDiem=1 AND h.trangThai<>'Đã hủy';
CREATE VIEW v_KetQuaXetTuyenCongBo AS SELECT h.maThiSinh,n.maKyTuyenSinh,n.maTruong,n.thuTuNguyenVong,q.tongDiem,q.ketQua,q.ngayXet FROM KetQuaXetTuyen q JOIN NguyenVong n ON n.maNguyenVong=q.maNguyenVong JOIN HoSoTuyenSinh h ON h.maHoSo=n.maHoSo JOIN KyTuyenSinh k ON k.maKyTuyenSinh=n.maKyTuyenSinh WHERE k.trangThaiCongBoKetQua=1 AND q.trangThai='Đã công bố';
USE tuyensinh_lop10_demo;
INSERT INTO VaiTro(maVaiTro,tenVaiTro) VALUES ('ADMIN','Quản trị viên'),('SO','Sở GD&ĐT'),('THPT','Trường THPT'),('TS','Thí sinh/Phụ huynh'),('PHACH','Cán bộ quản lý phách'),('CHAM','Hội đồng chấm thi'),('PK','Hội đồng phúc khảo');
INSERT INTO QuyenTruyCap(maQuyen,tenQuyen) VALUES
('UC01','Đăng nhập tài khoản'),('UC02','Quản lý người dùng'),('UC03','Quản lý hồ sơ tuyển sinh'),('UC04','Xem hồ sơ thí sinh'),('UC05','Đăng ký nguyện vọng'),('UC06','Điều chỉnh nguyện vọng'),('UC07','Tra cứu điểm thi'),('UC08','Đăng ký phúc khảo'),('UC09','Xem kết quả xét tuyển'),('UC10','Thiết lập kỳ tuyển sinh'),('UC11','Quản lý danh mục trường'),('UC12','Phân bổ chỉ tiêu tuyển sinh'),('UC13','Quản lý điểm thi'),('UC14','Công bố kết quả xét tuyển'),('UC15','Quản lý hội đồng ra đề thi'),('UC16','Thống kê báo cáo kết quả tuyển sinh'),('UC17','Quản lý phách'),('UC18','Nhập điểm thi'),('UC19','Cập nhật điểm phúc khảo'),('UC20','Quản lý hội đồng coi thi'),('UC21','Quản lý hội đồng chấm thi'),('UC22','Quản lý nhân sự'),('UC23','Quản lý danh sách phúc khảo'),('UC24','Quản lý hội đồng phúc khảo');
INSERT INTO VaiTroQuyen SELECT maVaiTro,'UC01' FROM VaiTro;
INSERT INTO VaiTroQuyen VALUES ('ADMIN','UC02'),('ADMIN','UC03'),('ADMIN','UC22'),('TS','UC04'),('TS','UC05'),('TS','UC06'),('TS','UC07'),('TS','UC08'),('TS','UC09'),('SO','UC10'),('SO','UC11'),('SO','UC12'),('SO','UC13'),('SO','UC14'),('SO','UC15'),('SO','UC16'),('SO','UC20'),('SO','UC21'),('SO','UC24'),('THPT','UC16'),('PHACH','UC17'),('CHAM','UC18'),('PK','UC19'),('PK','UC23');
INSERT INTO ChucVu VALUES ('CV01','Thành viên',NULL),('CV02','Trưởng hội đồng',NULL);
INSERT INTO ChuyenMon VALUES ('CM01','Toán',NULL),('CM02','Ngữ văn',NULL),('CM03','Tiếng Anh',NULL),('CM04','Quản trị hệ thống',NULL);
INSERT INTO MonThi VALUES ('TOAN','Toán',NULL),('VAN','Ngữ văn',NULL),('ANH','Tiếng Anh',NULL);
USE tuyensinh_lop10_demo;
-- Lưu sức chứa trước khi phân bổ (UC11 cung cấp cho UC12).
CREATE TABLE KhaNangTiepNhan (maKyTuyenSinh VARCHAR(20), maTruong VARCHAR(20), sucChua INT NOT NULL CHECK(sucChua>0), PRIMARY KEY(maKyTuyenSinh,maTruong), FOREIGN KEY(maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh), FOREIGN KEY(maTruong) REFERENCES TruongTHPT(maTruong)) ENGINE=InnoDB;
ALTER TABLE DonPhucKhao ADD COLUMN diemLucDangKy DECIMAL(4,2) NULL CHECK(diemLucDangKy BETWEEN 0 AND 10);
USE tuyensinh_lop10_demo;
INSERT INTO DonViCongTac(maDonVi,tenDonVi) VALUES ('DV01','Đơn vị minh họa');
INSERT INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon) VALUES ('NSADMIN','Quản trị mẫu','DV01','CM04'),('NSSO','Cán bộ Sở mẫu','DV01','CM04'),('NSPK1','Giáo viên Toán A','DV01','CM01'),('NSPK2','Giáo viên Toán B','DV01','CM01'),('NSPK3','Giáo viên Toán C','DV01','CM01'),('NSPK4','Giáo viên Văn A','DV01','CM02'),('NSPK5','Giáo viên Văn B','DV01','CM02');
INSERT INTO ThiSinh(maThiSinh,hoTen,ngaySinh,gioiTinh,CCCD) VALUES ('TS01','Nguyễn Văn An','2011-05-12',1,'000000000001'),('TS02','Trần Minh Anh','2011-06-02',0,'000000000002');
INSERT INTO TruongTHCS(maTruong,tenTruong) VALUES ('THCS01','THCS An Bình');
INSERT INTO TruongTHPT(maTruong,tenTruong,diaChi) VALUES ('THPT01','THPT Bình An','TP. Hồ Chí Minh'),('THPT02','THPT Hòa Bình','TP. Hồ Chí Minh'),('THPT03','THPT Tân An','TP. Hồ Chí Minh');
-- KY2027 có cửa sổ phúc khảo tính từ ngày import; KY2028 đang trước xét tuyển; KY2026 đã công bố.
INSERT INTO KyTuyenSinh(maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,trangThaiCongBoDiem,trangThaiCongBoKetQua,trangThai) VALUES
('KY2027','Tuyển sinh lớp 10 năm học 2027-2028',2027,'2027-2028',CURDATE()-INTERVAL 40 DAY,CURDATE()+INTERVAL 60 DAY,NOW()-INTERVAL 40 DAY,NOW()-INTERVAL 30 DAY,NOW()-INTERVAL 29 DAY,NOW()-INTERVAL 25 DAY,CURDATE()-INTERVAL 15 DAY,CURDATE()-INTERVAL 14 DAY,NOW()-INTERVAL 1 DAY,NOW()+INTERVAL 30 DAY,NOW()+INTERVAL 31 DAY,NOW()+INTERVAL 40 DAY,1,0,'Đang diễn ra'),
('KY2028','Tuyển sinh lớp 10 năm học 2028-2029',2028,'2028-2029',CURDATE(),CURDATE()+INTERVAL 100 DAY,NOW()+INTERVAL 10 DAY,NOW()+INTERVAL 20 DAY,NOW()+INTERVAL 21 DAY,NOW()+INTERVAL 25 DAY,CURDATE()+INTERVAL 30 DAY,CURDATE()+INTERVAL 31 DAY,NOW()+INTERVAL 40 DAY,NOW()+INTERVAL 45 DAY,NOW()+INTERVAL 60 DAY,NOW()+INTERVAL 65 DAY,0,0,'Đang diễn ra'),
('KY2026','Tuyển sinh lớp 10 năm học 2026-2027',2026,'2026-2027',CURDATE()-INTERVAL 100 DAY,CURDATE()-INTERVAL 1 DAY,NOW()-INTERVAL 100 DAY,NOW()-INTERVAL 90 DAY,NOW()-INTERVAL 89 DAY,NOW()-INTERVAL 85 DAY,CURDATE()-INTERVAL 80 DAY,CURDATE()-INTERVAL 79 DAY,NOW()-INTERVAL 60 DAY,NOW()-INTERVAL 55 DAY,NOW()-INTERVAL 40 DAY,NOW()-INTERVAL 30 DAY,1,1,'Đã kết thúc');
INSERT INTO KhaNangTiepNhan SELECT k.maKyTuyenSinh,t.maTruong,500 FROM KyTuyenSinh k CROSS JOIN TruongTHPT t;
INSERT INTO ChiTieuTuyenSinh(maChiTieu,maKyTuyenSinh,maTruong,soLuongChiTieu,khaNangTiepNhan) VALUES ('CT01','KY2026','THPT01',400,500),('CT02','KY2026','THPT02',350,500),('CT03','KY2028','THPT01',450,500);
INSERT INTO DiemChuan VALUES ('KY2026','THPT01',1,23),('KY2026','THPT02',2,22);
INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai) VALUES ('KY2027','TOAN',CURDATE()-INTERVAL 15 DAY,'07:30','Sáng',120),('KY2027','VAN',CURDATE()-INTERVAL 15 DAY,'13:30','Chiều',120);
INSERT INTO DiemThi(maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi) VALUES ('DT01','KY2027','THPT01','Điểm thi số 01','TP. Hồ Chí Minh',1);
INSERT INTO PhongThi(maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi) VALUES ('PT01','DT01','KY2027','Phòng 01');
INSERT INTO HoSoTuyenSinh(maHoSo,maThiSinh,maKyTuyenSinh,maTruong,soBaoDanh,trangThai,trangThaiDuThi,daDuThi) VALUES ('HS01','TS01','KY2027','THCS01','010001','Đã xác nhận','Dự thi',1),('HS02','TS01','KY2026','THCS01','020001','Đã xác nhận','Dự thi',1),('HS03','TS02','KY2028','THCS01',NULL,'Đã lập','Chưa đăng ký',0);
INSERT INTO BaiThi(maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi,maPhach,diemSo,trangThai) VALUES ('BT01','HS01','KY2027','TOAN','PT01',CURDATE()-INTERVAL 15 DAY,'P001',7.5,'Đã chấm'),('BT02','HS01','KY2027','VAN','PT01',CURDATE()-INTERVAL 15 DAY,'P002',8,'Đã chấm');
INSERT INTO NguyenVong(maNguyenVong,maHoSo,maKyTuyenSinh,maTruong,thuTuNguyenVong,trangThai) VALUES ('NV01','HS02','KY2026','THPT01',1,'Đã chốt'),('NV02','HS02','KY2026','THPT02',2,'Đã chốt');
INSERT INTO KetQuaXetTuyen(maKetQua,maNguyenVong,maHoSo,tongDiem,ketQua,trangThai,daKiemTra) VALUES ('KQ01','NV01','HS02',24.5,'Đậu','Đã công bố',1),('KQ02','NV02','HS02',24.5,'Không đậu','Đã công bố',1);
INSERT INTO HoiDong(maHoiDong,maKyTuyenSinh,tenHoiDong,loaiHoiDong,ngayThanhLap) VALUES ('HD01','KY2027','Hội đồng phúc khảo','Phúc khảo',CURDATE());
INSERT INTO PhanCong(maPhanCong,maHoiDong,maKyTuyenSinh,maNhanSu,maMonThi,vaiTro) VALUES ('PC01','HD01','KY2027','NSPK1','TOAN','Trưởng hội đồng'),('PC02','HD01','KY2027','NSPK2','TOAN','Người chấm'),('PC03','HD01','KY2027','NSPK3','TOAN','Người chấm'),('PC04','HD01','KY2027','NSPK4','VAN','Người chấm'),('PC05','HD01','KY2027','NSPK5','VAN','Người chấm'),('PC06','HD01','KY2027','NSPK1','VAN','Trưởng hội đồng');
INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu,maThiSinh) VALUES ('TK01','admin','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','ADMIN','NSADMIN',NULL),('TK02','sogd','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','SO','NSSO',NULL),('TK03','thisinh','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','TS',NULL,'TS01'),('TK04','phuckhao','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','PK','NSPK1',NULL);
-- Tài khoản và kỳ thử nghiệm cho các vai trò bổ sung.
INSERT INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon) VALUES ('NSPHACH','Cán bộ phách mẫu','DV01','CM04'),('NSCHAM','Giáo viên chấm mẫu','DV01','CM01'),('NSTHPT','Cán bộ trường mẫu','DV01','CM04');
INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu,maTruong) SELECT 'TK05','phach',matKhau,'PHACH','NSPHACH',NULL FROM TaiKhoan WHERE maTaiKhoan='TK01';
INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu,maTruong) SELECT 'TK06','chamthi',matKhau,'CHAM','NSCHAM',NULL FROM TaiKhoan WHERE maTaiKhoan='TK01';
INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu,maTruong) SELECT 'TK07','truong',matKhau,'THPT','NSTHPT','THPT01' FROM TaiKhoan WHERE maTaiKhoan='TK01';
INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TK08','thisinh2',matKhau,'TS','TS02' FROM TaiKhoan WHERE maTaiKhoan='TK01';
INSERT INTO KyTuyenSinh(maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,trangThai) VALUES
('KY2029','Tuyển sinh lớp 10 năm học 2029-2030',2029,'2029-2030',CURDATE()-INTERVAL 1 DAY,CURDATE()+INTERVAL 90 DAY,NOW()-INTERVAL 1 DAY,NOW()+INTERVAL 10 DAY,NOW()+INTERVAL 11 DAY,NOW()+INTERVAL 15 DAY,CURDATE()+INTERVAL 20 DAY,CURDATE()+INTERVAL 21 DAY,NOW()+INTERVAL 30 DAY,NOW()+INTERVAL 35 DAY,NOW()+INTERVAL 40 DAY,NOW()+INTERVAL 50 DAY,'Đang diễn ra'),
('KY2030','Tuyển sinh lớp 10 năm học 2030-2031',2030,'2030-2031',CURDATE()-INTERVAL 40 DAY,CURDATE()+INTERVAL 90 DAY,NOW()-INTERVAL 40 DAY,NOW()-INTERVAL 30 DAY,NOW()-INTERVAL 29 DAY,NOW()-INTERVAL 20 DAY,CURDATE()-INTERVAL 3 DAY,CURDATE()-INTERVAL 2 DAY,NOW()+INTERVAL 10 DAY,NOW()+INTERVAL 15 DAY,NOW()+INTERVAL 20 DAY,NOW()+INTERVAL 25 DAY,'Đang diễn ra');
INSERT INTO KhaNangTiepNhan SELECT k.maKyTuyenSinh,t.maTruong,500 FROM KyTuyenSinh k CROSS JOIN TruongTHPT t WHERE k.maKyTuyenSinh IN ('KY2029','KY2030');
INSERT INTO ChiTieuTuyenSinh(maChiTieu,maKyTuyenSinh,maTruong,soLuongChiTieu,khaNangTiepNhan) VALUES ('CTNV1','KY2029','THPT01',400,500),('CTNV2','KY2029','THPT02',350,500),('CTNV3','KY2029','THPT03',300,500);
INSERT INTO HoSoTuyenSinh(maHoSo,maThiSinh,maKyTuyenSinh,maTruong,trangThai,trangThaiDuThi,daDuThi,soBaoDanh) VALUES ('HSNV','TS02','KY2029','THCS01','Đã xác nhận','Chưa đăng ký',0,NULL),('HSCHAM','TS02','KY2030','THCS01','Đã xác nhận','Dự thi',1,'030001');
INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai) VALUES ('KY2030','TOAN',CURDATE()-INTERVAL 3 DAY,'07:30','Sáng',120);
INSERT INTO DiemThi(maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi) VALUES ('DTCHAM','KY2030','THPT01','Điểm thi THPT Bình An','TP. Hồ Chí Minh',1);
INSERT INTO PhongThi(maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi) VALUES ('PTCHAM','DTCHAM','KY2030','Phòng 01');
INSERT INTO BaiThi(maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi) VALUES ('BTCHAM','HSCHAM','KY2030','TOAN','PTCHAM',CURDATE()-INTERVAL 3 DAY);
INSERT INTO HoiDong(maHoiDong,maKyTuyenSinh,tenHoiDong,loaiHoiDong,ngayThanhLap) VALUES ('HDCHAM','KY2030','Hội đồng chấm thi','Chấm thi',CURDATE());
INSERT INTO PhanCong(maPhanCong,maHoiDong,maKyTuyenSinh,maNhanSu,maMonThi,maPhongThi,maDiemThi,vaiTro) VALUES ('PCCHAM','HDCHAM','KY2030','NSCHAM','TOAN','PTCHAM','DTCHAM','Người chấm');
INSERT INTO PhamViCham VALUES ('PCCHAM','BTCHAM');


-- Dữ liệu giả lập bổ sung theo tiền điều kiện của 24 UC. Không phải hồ sơ thật.
START TRANSACTION;

INSERT INTO TruongTHCS(maTruong,tenTruong,diaChi) VALUES
('THCS02','THCS Hòa An','Địa chỉ giả lập 02'),
('THCS03','THCS Tân Bình','Địa chỉ giả lập 03');

INSERT INTO TruongTHPT(maTruong,tenTruong,diaChi) VALUES
('THPT04','THPT An Phú','Địa chỉ giả lập 04'),
('THPT05','THPT Phú An','Địa chỉ giả lập 05');

INSERT INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon,maChucVu) VALUES
('NS01','Lê Minh Khang','DV01','CM01','CV01'),
('NS02','Trần Thanh Mai','DV01','CM02','CV01'),
('NS03','Phạm Ngọc Hà','DV01','CM03','CV01'),
('NS04','Võ Hoàng Nam','DV01','CM01','CV01'),
('NS05','Đặng Thu Trang','DV01','CM02','CV01');

INSERT INTO ThiSinh(maThiSinh,hoTen,ngaySinh,gioiTinh,CCCD,email,soDienThoai) VALUES
('TS03','Lê Minh Anh','2011-04-15',1,'000000000003','ts03@example.invalid',NULL),
('TS04','Phạm Gia Hân','2011-04-15',0,'000000000004','ts04@example.invalid',NULL),
('TS05','Trần Quốc Bảo','2011-04-15',1,'000000000005','ts05@example.invalid',NULL),
('TS06','Võ Thanh Hà','2011-04-15',0,'000000000006','ts06@example.invalid',NULL),
('TS07','Nguyễn Hoàng Nam','2011-04-15',1,'000000000007','ts07@example.invalid',NULL),
('TS08','Đặng Ngọc Linh','2011-04-15',0,'000000000008','ts08@example.invalid',NULL),
('TS09','Bùi Minh Thư','2011-04-15',1,'000000000009','ts09@example.invalid',NULL),
('TS10','Lý Gia Bảo','2011-04-15',0,'000000000010','ts10@example.invalid',NULL),
('TS11','Đỗ Khánh An','2011-04-15',1,'000000000011','ts11@example.invalid',NULL),
('TS12','Huỳnh Thanh Tâm','2011-04-15',0,'000000000012','ts12@example.invalid',NULL),
('TS13','Phan Minh Đức','2011-04-15',1,'000000000013','ts13@example.invalid',NULL),
('TS14','Mai Ngọc Anh','2011-04-15',0,'000000000014','ts14@example.invalid',NULL);

INSERT INTO KyTuyenSinh(maKyTuyenSinh,tenKyTuyenSinh,namTuyenSinh,namHoc,ngayBatDau,ngayKetThuc,ngayBatDauDangKy,ngayKetThucDangKy,ngayBatDauDieuChinh,ngayKetThucDieuChinh,ngayBatDauThi,ngayKetThucThi,ngayBatDauPhucKhao,ngayKetThucPhucKhao,ngayBatDauXetTuyen,ngayKetThucXetTuyen,trangThaiCongBoDiem,trangThaiCongBoKetQua,trangThai) VALUES
('KY2025','Tuyển sinh lớp 10 năm học 2025-2026',2025,'2025-2026',CURDATE() - INTERVAL 90 DAY,CURDATE() + INTERVAL 30 DAY,NOW() - INTERVAL 90 DAY,NOW() - INTERVAL 80 DAY,NOW() - INTERVAL 79 DAY,NOW() - INTERVAL 70 DAY,CURDATE() - INTERVAL 65 DAY,CURDATE() - INTERVAL 64 DAY,NOW() - INTERVAL 40 DAY,NOW() - INTERVAL 35 DAY,NOW() - INTERVAL 5 DAY,NOW() + INTERVAL 10 DAY,1,0,'Đang diễn ra'),
('KY2031','Tuyển sinh lớp 10 năm học 2031-2032',2031,'2031-2032',CURDATE() - INTERVAL 20 DAY,CURDATE() + INTERVAL 100 DAY,NOW() - INTERVAL 20 DAY,NOW() - INTERVAL 5 DAY,NOW() - INTERVAL 4 DAY,NOW() + INTERVAL 10 DAY,CURDATE() + INTERVAL 20 DAY,CURDATE() + INTERVAL 21 DAY,NOW() + INTERVAL 40 DAY,NOW() + INTERVAL 45 DAY,NOW() + INTERVAL 50 DAY,NOW() + INTERVAL 60 DAY,0,0,'Đang diễn ra');

INSERT INTO KhaNangTiepNhan SELECT k.maKyTuyenSinh,t.maTruong,500 FROM KyTuyenSinh k CROSS JOIN TruongTHPT t LEFT JOIN KhaNangTiepNhan a ON a.maKyTuyenSinh=k.maKyTuyenSinh AND a.maTruong=t.maTruong WHERE a.maTruong IS NULL;

INSERT INTO ChiTieuTuyenSinh(maChiTieu,maKyTuyenSinh,maTruong,soLuongChiTieu,khaNangTiepNhan) VALUES
('CT20251','KY2025','THPT01',400,500),
('CT20252','KY2025','THPT02',400,500),
('CT20253','KY2025','THPT03',400,500),
('CT20271','KY2027','THPT01',400,500),
('CT20272','KY2027','THPT02',400,500),
('CT20273','KY2027','THPT03',400,500),
('CT20311','KY2031','THPT01',400,500),
('CT20312','KY2031','THPT02',400,500),
('CT20313','KY2031','THPT03',400,500);

INSERT INTO HoSoTuyenSinh(maHoSo,maThiSinh,maKyTuyenSinh,maTruong,soBaoDanh,trangThai,trangThaiDuThi,daDuThi) VALUES
('HS04','TS03','KY2027','THCS02','070003','Đã xác nhận','Dự thi',1),
('HS05','TS04','KY2027','THCS02','070004','Đã xác nhận','Dự thi',1),
('HS06','TS05','KY2027','THCS03','070005','Đã xác nhận','Dự thi',1),
('HS07','TS06','KY2026','THCS02','060006','Đã xác nhận','Dự thi',1),
('HS08','TS07','KY2025','THCS02','050007','Đã xác nhận','Dự thi',1),
('HS09','TS08','KY2031','THCS03',NULL,'Đã xác nhận','Dự thi',0),
('HS10','TS09','KY2028','THCS03',NULL,'Đã lập','Chưa đăng ký',0),
('HS11','TS10','KY2028','THCS03',NULL,'Đã lập','Chưa đăng ký',0),
('HS12','TS11','KY2030','THCS02','300011','Đã xác nhận','Dự thi',1),
('HS13','TS12','KY2026','THCS03',NULL,'Đã xác nhận','Không dự thi',0),
('HS14','TS13','KY2026','THCS03','060013','Đã xác nhận','Dự thi',1),
('HS15','TS14','KY2028','THCS02',NULL,'Đã hủy','Chưa đăng ký',0);

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS03','thisinh3',matKhau,'TS','TS03' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS04','thisinh4',matKhau,'TS','TS04' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS05','thisinh5',matKhau,'TS','TS05' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS06','thisinh6',matKhau,'TS','TS06' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS07','thisinh7',matKhau,'TS','TS07' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS08','thisinh8',matKhau,'TS','TS08' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS11','thisinh11',matKhau,'TS','TS11' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS12','thisinh12',matKhau,'TS','TS12' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maThiSinh) SELECT 'TKTS13','thisinh13',matKhau,'TS','TS13' FROM TaiKhoan WHERE maTaiKhoan='TK01';

INSERT INTO NguyenVong(maNguyenVong,maHoSo,maKyTuyenSinh,maTruong,thuTuNguyenVong,trangThai) VALUES
('NV03','HS07','KY2026','THPT01',1,'Đã chốt'),
('NV04','HS08','KY2025','THPT01',1,'Đã chốt'),
('NV05','HS09','KY2031','THPT01',1,'Đã đăng ký'),
('NV06','HS09','KY2031','THPT02',2,'Đã đăng ký'),
('NV07','HS14','KY2026','THPT01',1,'Đã chốt'),
('NV21','HS01','KY2027','THPT01',1,'Đã chốt'),
('NV24','HS04','KY2027','THPT01',1,'Đã chốt'),
('NV25','HS05','KY2027','THPT01',1,'Đã chốt'),
('NV26','HS06','KY2027','THPT01',1,'Đã chốt');

INSERT INTO DiemChuan(maKyTuyenSinh,maTruong,thuTuNguyenVong,diemChuan) VALUES
('KY2025','THPT01',1,23);

INSERT INTO KetQuaXetTuyen(maKetQua,maNguyenVong,maHoSo,tongDiem,ketQua,trangThai,daKiemTra) VALUES
('KQ03','NV03','HS07',19,'Không đậu','Đã công bố',1),
('KQ04','NV04','HS08',25,'Đậu','Chưa công bố',1);

INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai) VALUES
('KY2025','TOAN',CURDATE()+INTERVAL -65 DAY,'07:30','Sáng',90),
('KY2025','VAN',CURDATE()+INTERVAL -65 DAY,'13:30','Chiều',90),
('KY2025','ANH',CURDATE()+INTERVAL -65 DAY,'15:30','Chiều',90);

INSERT INTO DiemThi(maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi) VALUES
('DT2025','KY2025','THPT01','Điểm thi 2025','Địa chỉ giả lập 01',1);

INSERT INTO PhongThi(maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi) VALUES
('PT2025','DT2025','KY2025','Phòng 01');

INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai) VALUES
('KY2026','TOAN',CURDATE()+INTERVAL -80 DAY,'07:30','Sáng',90),
('KY2026','VAN',CURDATE()+INTERVAL -80 DAY,'13:30','Chiều',90),
('KY2026','ANH',CURDATE()+INTERVAL -80 DAY,'15:30','Chiều',90);

INSERT INTO DiemThi(maDiemThi,maKyTuyenSinh,maTruong,tenDiemThi,diaChi,soPhongThi) VALUES
('DT2026','KY2026','THPT01','Điểm thi 2026','Địa chỉ giả lập 01',1);

INSERT INTO PhongThi(maPhongThi,maDiemThi,maKyTuyenSinh,tenPhongThi) VALUES
('PT2026','DT2026','KY2026','Phòng 01');

INSERT INTO LichThi(maKyTuyenSinh,maMonThi,ngayThi,gioBatDau,buoiThi,thoiGianLamBai) VALUES
('KY2027','ANH',CURDATE()-INTERVAL 14 DAY,'07:30','Sáng',60);

INSERT INTO BaiThi(maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi,maPhach,diemSo,trangThai) VALUES
('BT021','HS02','KY2026','TOAN','PT2026',CURDATE()+INTERVAL -80 DAY,'P021',8,'Đã chấm'),
('BT022','HS02','KY2026','VAN','PT2026',CURDATE()+INTERVAL -80 DAY,'P022',8,'Đã chấm'),
('BT023','HS02','KY2026','ANH','PT2026',CURDATE()+INTERVAL -80 DAY,'P023',8.5,'Đã chấm'),
('BT071','HS07','KY2026','TOAN','PT2026',CURDATE()+INTERVAL -80 DAY,'P071',6,'Đã chấm'),
('BT072','HS07','KY2026','VAN','PT2026',CURDATE()+INTERVAL -80 DAY,'P072',6,'Đã chấm'),
('BT073','HS07','KY2026','ANH','PT2026',CURDATE()+INTERVAL -80 DAY,'P073',7,'Đã chấm'),
('BT081','HS08','KY2025','TOAN','PT2025',CURDATE()+INTERVAL -65 DAY,'P081',8,'Đã chấm'),
('BT082','HS08','KY2025','VAN','PT2025',CURDATE()+INTERVAL -65 DAY,'P082',8,'Đã chấm'),
('BT083','HS08','KY2025','ANH','PT2025',CURDATE()+INTERVAL -65 DAY,'P083',9,'Đã chấm'),
('BT141','HS14','KY2026','TOAN','PT2026',CURDATE()+INTERVAL -80 DAY,'P141',7,'Đã chấm'),
('BT142','HS14','KY2026','VAN','PT2026',CURDATE()+INTERVAL -80 DAY,'P142',7,'Đã chấm'),
('BT143','HS14','KY2026','ANH','PT2026',CURDATE()+INTERVAL -80 DAY,'P143',7,'Đã chấm'),
('BT041','HS04','KY2027','TOAN','PT01',CURDATE()+INTERVAL -15 DAY,'P041',7,'Đã chấm'),
('BT042','HS04','KY2027','VAN','PT01',CURDATE()+INTERVAL -15 DAY,'P042',7.5,'Đã chấm'),
('BT043','HS04','KY2027','ANH','PT01',CURDATE()+INTERVAL -14 DAY,'P043',8,'Đã chấm'),
('BT051','HS05','KY2027','TOAN','PT01',CURDATE()+INTERVAL -15 DAY,'P051',6,'Đã chấm'),
('BT052','HS05','KY2027','VAN','PT01',CURDATE()+INTERVAL -15 DAY,'P052',7,'Đã chấm'),
('BT053','HS05','KY2027','ANH','PT01',CURDATE()+INTERVAL -14 DAY,'P053',8,'Đã chấm'),
('BT061','HS06','KY2027','TOAN','PT01',CURDATE()+INTERVAL -15 DAY,'P061',8,'Đã chấm'),
('BT062','HS06','KY2027','VAN','PT01',CURDATE()+INTERVAL -15 DAY,'P062',8,'Đã chấm'),
('BT063','HS06','KY2027','ANH','PT01',CURDATE()+INTERVAL -14 DAY,'P063',8,'Đã chấm');

INSERT INTO BaiThi(maBaiThi,maHoSo,maKyTuyenSinh,maMonThi,maPhongThi,ngayThi,maPhach) VALUES
('BT121','HS12','KY2030','TOAN','PTCHAM',CURDATE()-INTERVAL 3 DAY,'P121'),
('BT013','HS01','KY2027','ANH','PT01',CURDATE()-INTERVAL 14 DAY,'P013');

UPDATE BaiThi SET diemSo=8,trangThai='Đã chấm' WHERE maBaiThi='BT013';

INSERT INTO PhamViCham(maPhanCong,maBaiThi) VALUES
('PCCHAM','BT121');

INSERT INTO HoiDong(maHoiDong,maKyTuyenSinh,tenHoiDong,loaiHoiDong,ngayThanhLap) VALUES
('HD02','KY2027','Hội đồng ra đề thi','Ra đề',CURDATE()-INTERVAL 30 DAY),
('HD03','KY2027','Hội đồng coi thi','Coi thi',CURDATE()-INTERVAL 20 DAY);

INSERT INTO PhanCong(maPhanCong,maHoiDong,maKyTuyenSinh,maNhanSu,maMonThi,maPhongThi,maDiemThi,vaiTro) VALUES
('PC07','HD02','KY2027','NS01','TOAN',NULL,NULL,'Thành viên'),
('PC08','HD02','KY2027','NS02','VAN',NULL,NULL,'Thành viên'),
('PC09','HD02','KY2027','NS03','ANH',NULL,NULL,'Thành viên'),
('PC10','HD03','KY2027','NS04','TOAN','PT01','DT01','Cán bộ coi thi'),
('PC11','HD03','KY2027','NS05','TOAN','PT01','DT01','Cán bộ coi thi');

INSERT INTO DonPhucKhao(maYeuCau,maBaiThi,lyDo,trangThai,diemLucDangKy) VALUES
('PK001','BT041','Đề nghị kiểm tra lại điểm','Đã gửi',7),
('PK002','BT051','Đề nghị kiểm tra lại điểm','Đã tiếp nhận',6),
('PK003','BT061','Đề nghị kiểm tra lại điểm','Đang chấm',8),
('PK004','BT042','Đề nghị kiểm tra lại điểm','Đã hoàn thành',7);

INSERT INTO PhanCongPhucKhao(maYeuCau,viTri,maNhanSu,maPhanCong) VALUES
('PK003',1,'NSPK2','PC02'),
('PK003',2,'NSPK3','PC03'),
('PK004',1,'NSPK4','PC04'),
('PK004',2,'NSPK5','PC05');

INSERT INTO KetQuaPhucKhao(maKetQuaPhucKhao,maYeuCauPhucKhao,diemTruocPhucKhao,diemSauPhucKhao,maNhanSu,maHoiDong,trangThai) VALUES
('KPK01','PK004',7,7.5,'NSPK1','HD01','Đã công bố');

COMMIT;

-- Chạy một lần trên database hiện tại. Không DROP bảng hoặc database.
USE tuyensinh_lop10_demo;
CREATE TABLE IF NOT EXISTS TaiKhoanQuyen (
    maTaiKhoan VARCHAR(20) NOT NULL,
    maQuyen VARCHAR(20) NOT NULL,
    PRIMARY KEY (maTaiKhoan, maQuyen),
    FOREIGN KEY (maTaiKhoan) REFERENCES TaiKhoan(maTaiKhoan),
    FOREIGN KEY (maQuyen) REFERENCES QuyenTruyCap(maQuyen)
) ENGINE=InnoDB;
START TRANSACTION;
-- Tài khoản admin có sẵn được gắn tên thành viên phụ trách.
UPDATE NhanSu n JOIN TaiKhoan a ON a.maNhanSu=n.maNhanSu
SET n.hoTen='Trương Thanh Tú' WHERE a.tenDangNhap='admin' AND a.maVaiTro='ADMIN' AND n.hoTen='Quản trị mẫu';
INSERT IGNORE INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon) VALUES ('NSADM_TRONG','Hồ Minh Trọng','DV01','CM04');
INSERT IGNORE INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu) VALUES ('TKADM_TRONG','trong','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','ADMIN','NSADM_TRONG');
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC01' FROM TaiKhoan WHERE maTaiKhoan='TKADM_TRONG' AND tenDangNhap='trong' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_TRONG';
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC02' FROM TaiKhoan WHERE maTaiKhoan='TKADM_TRONG' AND tenDangNhap='trong' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_TRONG';
INSERT IGNORE INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon) VALUES ('NSADM_THY','Nguyễn Bích Thy','DV01','CM04');
INSERT IGNORE INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu) VALUES ('TKADM_THY','thy','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','ADMIN','NSADM_THY');
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC01' FROM TaiKhoan WHERE maTaiKhoan='TKADM_THY' AND tenDangNhap='thy' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_THY';
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC22' FROM TaiKhoan WHERE maTaiKhoan='TKADM_THY' AND tenDangNhap='thy' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_THY';
INSERT IGNORE INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon) VALUES ('NSADM_LOAN','Bùi Phương Loan','DV01','CM04');
INSERT IGNORE INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu) VALUES ('TKADM_LOAN','loan','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','ADMIN','NSADM_LOAN');
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC01' FROM TaiKhoan WHERE maTaiKhoan='TKADM_LOAN' AND tenDangNhap='loan' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_LOAN';
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC03' FROM TaiKhoan WHERE maTaiKhoan='TKADM_LOAN' AND tenDangNhap='loan' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_LOAN';
INSERT IGNORE INTO NhanSu(maNhanSu,hoTen,maDonVi,maChuyenMon) VALUES ('NSADM_VI','Phùng Võ Việt Tường Vi','DV01','CM04');
INSERT IGNORE INTO TaiKhoan(maTaiKhoan,tenDangNhap,matKhau,maVaiTro,maNhanSu) VALUES ('TKADM_VI','vi','$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK','ADMIN','NSADM_VI');
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC01' FROM TaiKhoan WHERE maTaiKhoan='TKADM_VI' AND tenDangNhap='vi' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_VI';
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC02' FROM TaiKhoan WHERE maTaiKhoan='TKADM_VI' AND tenDangNhap='vi' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_VI';
INSERT IGNORE INTO TaiKhoanQuyen SELECT maTaiKhoan,'UC22' FROM TaiKhoan WHERE maTaiKhoan='TKADM_VI' AND tenDangNhap='vi' AND maVaiTro='ADMIN' AND maNhanSu='NSADM_VI';
INSERT IGNORE INTO TaiKhoanQuyen SELECT a.maTaiKhoan,v.maQuyen FROM TaiKhoan a JOIN VaiTroQuyen v ON v.maVaiTro=a.maVaiTro WHERE a.tenDangNhap='admin' AND a.maVaiTro='ADMIN';
COMMIT;

-- Dữ liệu demo bổ sung; không phải thông tin thực tế.
START TRANSACTION;
INSERT INTO DonViCongTac(maDonVi,tenDonVi) VALUES ('DVDEMO_SO','Sở GD&ĐT (demo)'),('DVDEMO_BA','THPT Bình An'),('DVDEMO_HB','THPT Hòa Bình'),('DVDEMO_TA','THPT Tân An');
UPDATE NhanSu SET maDonVi='DVDEMO_SO' WHERE maNhanSu LIKE 'NSADM%' OR maNhanSu IN ('NSSO','NSPHACH');
UPDATE NhanSu SET maDonVi='DVDEMO_BA' WHERE maNhanSu IN ('NS01','NSPK1','NSPK2','NSCHAM','NSTHPT');
UPDATE NhanSu SET maDonVi='DVDEMO_HB' WHERE maNhanSu IN ('NS02','NS03','NSPK3','NSPK4');
UPDATE NhanSu SET maDonVi='DVDEMO_TA' WHERE maNhanSu IN ('NS04','NS05','NSPK5');
INSERT INTO KhaNangTiepNhan SELECT k.maKyTuyenSinh,t.maTruong,500 FROM KyTuyenSinh k CROSS JOIN TruongTHPT t LEFT JOIN KhaNangTiepNhan s ON s.maKyTuyenSinh=k.maKyTuyenSinh AND s.maTruong=t.maTruong WHERE s.maTruong IS NULL;
UPDATE ThiSinh SET soDienThoai=CONCAT('090000',LPAD(SUBSTRING(maThiSinh,3),4,'0')), email=CONCAT(LOWER(maThiSinh),'@example.invalid'),diaChi='Địa chỉ giả lập' WHERE maThiSinh REGEXP '^TS[0-9]+$';
UPDATE HoSoTuyenSinh SET thongTinHocTap='Hoàn thành chương trình THCS (demo)', doiTuongUuTien='Không', khuVucTuyenSinh='TP. Hồ Chí Minh (demo)', trangThaiUuTien='Không thuộc diện ưu tiên' WHERE trangThai<>'Đã hủy';
-- PK004 đã hoàn thành: điểm trước phải khác điểm sau theo dữ liệu mẫu.
UPDATE DonPhucKhao SET diemLucDangKy=7 WHERE maYeuCau='PK004';
-- Tên kỳ ghi rõ tình huống mô phỏng vì mốc ngày tương đối theo lúc import.
UPDATE KyTuyenSinh SET tenKyTuyenSinh=CONCAT(tenKyTuyenSinh,' [Demo - ',CASE maKyTuyenSinh WHEN 'KY2025' THEN 'xét tuyển' WHEN 'KY2026' THEN 'đã công bố' WHEN 'KY2027' THEN 'phúc khảo' WHEN 'KY2028' THEN 'lập hồ sơ' WHEN 'KY2029' THEN 'đăng ký NV' WHEN 'KY2030' THEN 'chấm thi' WHEN 'KY2031' THEN 'điều chỉnh NV' ELSE 'kiểm thử' END,']');
COMMIT;

ALTER TABLE TaiKhoan
    ADD COLUMN soTaiKhoan BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    ADD UNIQUE KEY uq_TaiKhoan_soTaiKhoan (soTaiKhoan),
    ADD COLUMN tenDangNhapCu VARCHAR(100) NULL,
    ADD UNIQUE KEY uq_TaiKhoan_tenDangNhapCu (tenDangNhapCu);

START TRANSACTION;
UPDATE TaiKhoan SET tenDangNhapCu = tenDangNhap;
UPDATE TaiKhoan a
LEFT JOIN ThiSinh t ON t.maThiSinh = a.maThiSinh
SET a.tenDangNhap = COALESCE(a.maNhanSu,
    CONCAT('TS', LPAD(t.soThiSinh, GREATEST(3, CHAR_LENGTH(t.soThiSinh)), '0')));
UPDATE TaiKhoan SET tenDangNhapCu = NULL WHERE tenDangNhapCu = tenDangNhap;
COMMIT;
