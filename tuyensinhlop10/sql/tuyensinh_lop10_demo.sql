-- Cấu trúc trích từ XAMPP MariaDB.
-- Import vào database mới. Dữ liệu khởi tạo gồm danh mục, cấu hình kỳ và tài khoản quản trị mới.

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `tuyensinh_lop10_demo` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;

USE `tuyensinh_lop10_demo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `baithi` (
  `maBaiThi` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maMonThi` varchar(20) NOT NULL,
  `maPhongThi` varchar(20) NOT NULL,
  `ngayThi` date NOT NULL,
  `maPhach` varchar(20) DEFAULT NULL,
  `diemSo` decimal(4,2) DEFAULT NULL CHECK (`diemSo` between 0 and 10),
  `trangThai` enum('Chưa chấm','Đã chấm','Vắng thi') NOT NULL DEFAULT 'Chưa chấm',
  PRIMARY KEY (`maBaiThi`),
  UNIQUE KEY `maHoSo` (`maHoSo`,`maMonThi`),
  UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maMonThi`,`maPhach`),
  KEY `maHoSo_2` (`maHoSo`,`maKyTuyenSinh`),
  KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`),
  CONSTRAINT `baithi_ibfk_1` FOREIGN KEY (`maHoSo`, `maKyTuyenSinh`) REFERENCES `hosotuyensinh` (`maHoSo`, `maKyTuyenSinh`),
  CONSTRAINT `baithi_ibfk_2` FOREIGN KEY (`maKyTuyenSinh`, `maMonThi`) REFERENCES `lichthi` (`maKyTuyenSinh`, `maMonThi`),
  CONSTRAINT `baithi_ibfk_3` FOREIGN KEY (`maPhongThi`, `maKyTuyenSinh`) REFERENCES `phongthi` (`maPhongThi`, `maKyTuyenSinh`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`diemSo` is null or `maPhach` is not null)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chitieutuyensinh` (
  `maChiTieu` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `soLuongChiTieu` int(11) NOT NULL CHECK (`soLuongChiTieu` > 0),
  `khaNangTiepNhan` int(11) NOT NULL CHECK (`khaNangTiepNhan` > 0),
  `trangThai` enum('Đang áp dụng','Ngừng áp dụng') NOT NULL DEFAULT 'Đang áp dụng',
  PRIMARY KEY (`maChiTieu`),
  UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maTruong`),
  KEY `maTruong` (`maTruong`),
  CONSTRAINT `chitieutuyensinh_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  CONSTRAINT `chitieutuyensinh_ibfk_2` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`soLuongChiTieu` <= `khaNangTiepNhan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chucvu` (
  `maChucVu` varchar(20) NOT NULL,
  `tenChucVu` varchar(100) NOT NULL,
  `moTa` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`maChucVu`),
  UNIQUE KEY `tenChucVu` (`tenChucVu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chuyenmon` (
  `maChuyenMon` varchar(20) NOT NULL,
  `tenChuyenMon` varchar(100) NOT NULL,
  `moTa` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`maChuyenMon`),
  UNIQUE KEY `tenChuyenMon` (`tenChuyenMon`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `diemchuan` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `thuTuNguyenVong` tinyint(4) NOT NULL CHECK (`thuTuNguyenVong` between 1 and 3),
  `diemChuan` decimal(5,2) NOT NULL CHECK (`diemChuan` >= 0),
  PRIMARY KEY (`maKyTuyenSinh`,`maTruong`,`thuTuNguyenVong`),
  CONSTRAINT `diemchuan_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`, `maTruong`) REFERENCES `chitieutuyensinh` (`maKyTuyenSinh`, `maTruong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `diemthi` (
  `maDiemThi` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `tenDiemThi` varchar(200) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  `soPhongThi` int(11) NOT NULL DEFAULT 0 CHECK (`soPhongThi` >= 0),
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  PRIMARY KEY (`maDiemThi`),
  UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maTruong`),
  UNIQUE KEY `maDiemThi` (`maDiemThi`,`maKyTuyenSinh`),
  KEY `maTruong` (`maTruong`),
  CONSTRAINT `diemthi_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  CONSTRAINT `diemthi_ibfk_2` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `donphuckhao` (
  `maYeuCau` varchar(20) NOT NULL,
  `maBaiThi` varchar(20) NOT NULL,
  `ngayYeuCau` datetime NOT NULL DEFAULT current_timestamp(),
  `lyDo` varchar(500) NOT NULL,
  `trangThai` enum('Đã gửi','Đã tiếp nhận','Đang chấm','Đã hoàn thành','Từ chối') NOT NULL DEFAULT 'Đã gửi',
  `diemLucDangKy` decimal(4,2) DEFAULT NULL CHECK (`diemLucDangKy` between 0 and 10),
  PRIMARY KEY (`maYeuCau`),
  UNIQUE KEY `maBaiThi` (`maBaiThi`),
  CONSTRAINT `donphuckhao_ibfk_1` FOREIGN KEY (`maBaiThi`) REFERENCES `baithi` (`maBaiThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `donvicongtac` (
  `maDonVi` varchar(20) NOT NULL,
  `tenDonVi` varchar(200) NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  PRIMARY KEY (`maDonVi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dotnhapexcel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `maKyTuyenSinh` varchar(20) DEFAULT NULL,
  `maTaiKhoan` varchar(20) NOT NULL,
  `loaiNhap` varchar(50) NOT NULL,
  `tenFile` varchar(255) NOT NULL,
  `tongDong` int(11) NOT NULL DEFAULT 0,
  `soDongThanhCong` int(11) NOT NULL DEFAULT 0,
  `ngayNhap` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `maKyTuyenSinh` (`maKyTuyenSinh`),
  KEY `maTaiKhoan` (`maTaiKhoan`),
  CONSTRAINT `dotnhapexcel_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  CONSTRAINT `dotnhapexcel_ibfk_2` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hoidong` (
  `maHoiDong` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `tenHoiDong` varchar(200) NOT NULL,
  `loaiHoiDong` enum('Ra đề','Coi thi','Chấm thi','Phúc khảo') NOT NULL,
  `ngayThanhLap` date NOT NULL,
  `trangThai` enum('Đang hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Đang hoạt động',
  PRIMARY KEY (`maHoiDong`),
  UNIQUE KEY `maHoiDong` (`maHoiDong`,`maKyTuyenSinh`),
  KEY `maKyTuyenSinh` (`maKyTuyenSinh`),
  CONSTRAINT `hoidong_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hosotuyensinh` (
  `maHoSo` varchar(20) NOT NULL,
  `maThiSinh` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `maPhongThi` varchar(20) DEFAULT NULL,
  `soBaoDanh` varchar(20) DEFAULT NULL,
  `ngayLap` datetime NOT NULL DEFAULT current_timestamp(),
  `trangThai` enum('Đã lập','Đã xác nhận','Đã hủy') NOT NULL DEFAULT 'Đã lập',
  `ketQuaXacNhan` varchar(100) DEFAULT NULL,
  `ngayXacNhan` datetime DEFAULT NULL,
  `ghiChu` varchar(500) DEFAULT NULL,
  `duDieuKien` tinyint(1) NOT NULL DEFAULT 1 CHECK (`duDieuKien` = 1),
  `thongTinHocTap` varchar(500) DEFAULT NULL,
  `doiTuongUuTien` varchar(100) DEFAULT NULL,
  `khuVucTuyenSinh` varchar(100) DEFAULT NULL,
  `trangThaiUuTien` varchar(50) DEFAULT NULL,
  `diemUuTien` decimal(5,2) NOT NULL DEFAULT 0.00 CHECK (`diemUuTien` >= 0),
  `trangThaiDuThi` enum('Chưa đăng ký','Dự thi','Không dự thi') NOT NULL DEFAULT 'Chưa đăng ký',
  `daDuThi` tinyint(1) NOT NULL DEFAULT 0,
  `soHoSo` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`maHoSo`),
  UNIQUE KEY `maThiSinh` (`maThiSinh`,`maKyTuyenSinh`),
  UNIQUE KEY `maHoSo` (`maHoSo`,`maKyTuyenSinh`),
  UNIQUE KEY `uq_HoSoTuyenSinh_soHoSo` (`soHoSo`),
  UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`soBaoDanh`),
  KEY `maTruong` (`maTruong`),
  KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`),
  CONSTRAINT `hosotuyensinh_ibfk_1` FOREIGN KEY (`maThiSinh`) REFERENCES `thisinh` (`maThiSinh`),
  CONSTRAINT `hosotuyensinh_ibfk_2` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  CONSTRAINT `hosotuyensinh_ibfk_3` FOREIGN KEY (`maTruong`) REFERENCES `truongthcs` (`maTruong`),
  CONSTRAINT `hosotuyensinh_ibfk_4` FOREIGN KEY (`maPhongThi`, `maKyTuyenSinh`) REFERENCES `phongthi` (`maPhongThi`, `maKyTuyenSinh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ketquaphuckhao` (
  `maKetQuaPhucKhao` varchar(20) NOT NULL,
  `maYeuCauPhucKhao` varchar(20) NOT NULL,
  `diemTruocPhucKhao` decimal(4,2) NOT NULL CHECK (`diemTruocPhucKhao` between 0 and 10),
  `diemSauPhucKhao` decimal(4,2) NOT NULL CHECK (`diemSauPhucKhao` between 0 and 10),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `trangThai` enum('Chưa công bố','Đã công bố') NOT NULL DEFAULT 'Chưa công bố',
  `maNhanSu` varchar(20) NOT NULL,
  `maHoiDong` varchar(20) NOT NULL,
  PRIMARY KEY (`maKetQuaPhucKhao`),
  UNIQUE KEY `maYeuCauPhucKhao` (`maYeuCauPhucKhao`),
  KEY `maNhanSu` (`maNhanSu`),
  KEY `maHoiDong` (`maHoiDong`),
  CONSTRAINT `ketquaphuckhao_ibfk_1` FOREIGN KEY (`maYeuCauPhucKhao`) REFERENCES `donphuckhao` (`maYeuCau`),
  CONSTRAINT `ketquaphuckhao_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  CONSTRAINT `ketquaphuckhao_ibfk_3` FOREIGN KEY (`maHoiDong`) REFERENCES `hoidong` (`maHoiDong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ketquaxettuyen` (
  `maKetQua` varchar(20) NOT NULL,
  `maNguyenVong` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `tongDiem` decimal(5,2) NOT NULL CHECK (`tongDiem` >= 0),
  `ketQua` enum('Đậu','Không đậu') NOT NULL,
  `ngayXet` datetime NOT NULL DEFAULT current_timestamp(),
  `trangThai` enum('Chưa công bố','Đã công bố') NOT NULL DEFAULT 'Chưa công bố',
  `daKiemTra` tinyint(1) NOT NULL DEFAULT 0,
  `hoSoTrungTuyen` varchar(20) GENERATED ALWAYS AS (case when `ketQua` = 'Đậu' then `maHoSo` else NULL end) STORED,
  PRIMARY KEY (`maKetQua`),
  UNIQUE KEY `maNguyenVong` (`maNguyenVong`),
  UNIQUE KEY `hoSoTrungTuyen` (`hoSoTrungTuyen`),
  KEY `maNguyenVong_2` (`maNguyenVong`,`maHoSo`),
  CONSTRAINT `ketquaxettuyen_ibfk_1` FOREIGN KEY (`maNguyenVong`, `maHoSo`) REFERENCES `nguyenvong` (`maNguyenVong`, `maHoSo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `khanangtiepnhan` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `sucChua` int(11) NOT NULL CHECK (`sucChua` > 0),
  PRIMARY KEY (`maKyTuyenSinh`,`maTruong`),
  KEY `maTruong` (`maTruong`),
  CONSTRAINT `khanangtiepnhan_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  CONSTRAINT `khanangtiepnhan_ibfk_2` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kytuyensinh` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `tenKyTuyenSinh` varchar(200) NOT NULL,
  `namTuyenSinh` int(11) NOT NULL,
  `namHoc` varchar(9) NOT NULL,
  `ngayBatDau` date NOT NULL,
  `ngayKetThuc` date NOT NULL,
  `ngayBatDauDangKy` datetime NOT NULL,
  `ngayKetThucDangKy` datetime NOT NULL,
  `ngayBatDauDieuChinh` datetime NOT NULL,
  `ngayKetThucDieuChinh` datetime NOT NULL,
  `ngayBatDauThi` date NOT NULL,
  `ngayKetThucThi` date NOT NULL,
  `ngayBatDauPhucKhao` datetime NOT NULL,
  `ngayKetThucPhucKhao` datetime NOT NULL,
  `ngayBatDauXetTuyen` datetime NOT NULL,
  `ngayKetThucXetTuyen` datetime NOT NULL,
  `trangThaiCongBoDiem` tinyint(1) NOT NULL DEFAULT 0,
  `ngayCongBoDiem` datetime DEFAULT NULL,
  `trangThaiCongBoKetQua` tinyint(1) NOT NULL DEFAULT 0,
  `ngayCongBoKetQua` datetime DEFAULT NULL,
  `trangThai` enum('Chưa diễn ra','Đang diễn ra','Đã kết thúc') NOT NULL DEFAULT 'Chưa diễn ra',
  PRIMARY KEY (`maKyTuyenSinh`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`ngayBatDau` <= `ngayKetThuc`),
  CONSTRAINT `CONSTRAINT_2` CHECK (`ngayBatDauDangKy` <= `ngayKetThucDangKy`),
  CONSTRAINT `CONSTRAINT_3` CHECK (`ngayBatDauDieuChinh` <= `ngayKetThucDieuChinh`),
  CONSTRAINT `CONSTRAINT_4` CHECK (`ngayBatDauThi` <= `ngayKetThucThi`),
  CONSTRAINT `CONSTRAINT_5` CHECK (`ngayBatDauPhucKhao` <= `ngayKetThucPhucKhao`),
  CONSTRAINT `CONSTRAINT_6` CHECK (`ngayBatDauXetTuyen` <= `ngayKetThucXetTuyen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lichthi` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maMonThi` varchar(20) NOT NULL,
  `ngayThi` date NOT NULL,
  `gioBatDau` time NOT NULL,
  `buoiThi` enum('Sáng','Chiều') NOT NULL,
  `thoiGianLamBai` int(11) NOT NULL CHECK (`thoiGianLamBai` > 0),
  `heSo` decimal(4,2) NOT NULL DEFAULT 1.00 CHECK (`heSo` > 0),
  PRIMARY KEY (`maKyTuyenSinh`,`maMonThi`),
  KEY `maMonThi` (`maMonThi`),
  CONSTRAINT `lichthi_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  CONSTRAINT `lichthi_ibfk_2` FOREIGN KEY (`maMonThi`) REFERENCES `monthi` (`maMonThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `loinhapexcel` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `maDotNhap` bigint(20) unsigned NOT NULL,
  `soDong` int(11) NOT NULL,
  `noiDungLoi` varchar(500) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `maDotNhap` (`maDotNhap`),
  CONSTRAINT `loinhapexcel_ibfk_1` FOREIGN KEY (`maDotNhap`) REFERENCES `dotnhapexcel` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `monthi` (
  `maMonThi` varchar(20) NOT NULL,
  `tenMonThi` varchar(100) NOT NULL,
  `moTa` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`maMonThi`),
  UNIQUE KEY `tenMonThi` (`tenMonThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nguyenvong` (
  `maNguyenVong` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `thuTuNguyenVong` tinyint(4) NOT NULL CHECK (`thuTuNguyenVong` between 1 and 3),
  `ngayDangKy` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `trangThai` enum('Đã đăng ký','Đã chốt') NOT NULL DEFAULT 'Đã đăng ký',
  PRIMARY KEY (`maNguyenVong`),
  UNIQUE KEY `maHoSo` (`maHoSo`,`maTruong`),
  UNIQUE KEY `maHoSo_2` (`maHoSo`,`thuTuNguyenVong`),
  UNIQUE KEY `maNguyenVong` (`maNguyenVong`,`maHoSo`),
  KEY `maHoSo_3` (`maHoSo`,`maKyTuyenSinh`),
  KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maTruong`),
  CONSTRAINT `nguyenvong_ibfk_1` FOREIGN KEY (`maHoSo`, `maKyTuyenSinh`) REFERENCES `hosotuyensinh` (`maHoSo`, `maKyTuyenSinh`),
  CONSTRAINT `nguyenvong_ibfk_2` FOREIGN KEY (`maKyTuyenSinh`, `maTruong`) REFERENCES `chitieutuyensinh` (`maKyTuyenSinh`, `maTruong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nhansu` (
  `maNhanSu` varchar(20) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `ngaySinh` date DEFAULT NULL,
  `gioiTinh` tinyint(4) DEFAULT NULL CHECK (`gioiTinh` in (0,1,2)),
  `CCCD` varchar(12) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `trangThaiHoatDong` enum('Đang hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Đang hoạt động',
  `maDonVi` varchar(20) NOT NULL,
  `maChucVu` varchar(20) DEFAULT NULL,
  `maChuyenMon` varchar(20) NOT NULL,
  PRIMARY KEY (`maNhanSu`),
  UNIQUE KEY `CCCD` (`CCCD`),
  KEY `maDonVi` (`maDonVi`),
  KEY `maChucVu` (`maChucVu`),
  KEY `maChuyenMon` (`maChuyenMon`),
  CONSTRAINT `nhansu_ibfk_1` FOREIGN KEY (`maDonVi`) REFERENCES `donvicongtac` (`maDonVi`),
  CONSTRAINT `nhansu_ibfk_2` FOREIGN KEY (`maChucVu`) REFERENCES `chucvu` (`maChucVu`),
  CONSTRAINT `nhansu_ibfk_3` FOREIGN KEY (`maChuyenMon`) REFERENCES `chuyenmon` (`maChuyenMon`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nhansukytuyensinh` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maNhanSu` varchar(20) NOT NULL,
  PRIMARY KEY (`maKyTuyenSinh`,`maNhanSu`),
  KEY `maNhanSu` (`maNhanSu`),
  CONSTRAINT `nhansukytuyensinh_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`) ON DELETE CASCADE,
  CONSTRAINT `nhansukytuyensinh_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nhatkyhethong` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `maTaiKhoan` varchar(20) DEFAULT NULL,
  `hanhDong` varchar(100) NOT NULL,
  `tenBang` varchar(100) NOT NULL,
  `maBanGhi` varchar(100) DEFAULT NULL,
  `duLieuCu` longtext DEFAULT NULL,
  `duLieuMoi` longtext DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `maTaiKhoan` (`maTaiKhoan`),
  KEY `tenBang` (`tenBang`,`maBanGhi`),
  CONSTRAINT `nhatkyhethong_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phamvicham` (
  `maPhanCong` varchar(20) NOT NULL,
  `maBaiThi` varchar(20) NOT NULL,
  PRIMARY KEY (`maPhanCong`,`maBaiThi`),
  KEY `maBaiThi` (`maBaiThi`),
  CONSTRAINT `phamvicham_ibfk_1` FOREIGN KEY (`maPhanCong`) REFERENCES `phancong` (`maPhanCong`),
  CONSTRAINT `phamvicham_ibfk_2` FOREIGN KEY (`maBaiThi`) REFERENCES `baithi` (`maBaiThi`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phancong` (
  `maPhanCong` varchar(20) NOT NULL,
  `maHoiDong` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maNhanSu` varchar(20) NOT NULL,
  `maMonThi` varchar(20) NOT NULL,
  `maPhongThi` varchar(20) DEFAULT NULL,
  `maDiemThi` varchar(20) DEFAULT NULL,
  `vaiTro` varchar(100) NOT NULL,
  `nhiemVu` varchar(255) DEFAULT NULL,
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp(),
  `trangThai` enum('Đã phân công','Đang thực hiện','Hoàn thành','Đã hủy') NOT NULL DEFAULT 'Đã phân công',
  `ghiChu` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`maPhanCong`),
  KEY `maHoiDong` (`maHoiDong`,`maKyTuyenSinh`),
  KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maMonThi`),
  KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`),
  KEY `maDiemThi` (`maDiemThi`,`maKyTuyenSinh`),
  KEY `maNhanSu` (`maNhanSu`,`maKyTuyenSinh`,`maMonThi`),
  CONSTRAINT `phancong_ibfk_1` FOREIGN KEY (`maHoiDong`, `maKyTuyenSinh`) REFERENCES `hoidong` (`maHoiDong`, `maKyTuyenSinh`),
  CONSTRAINT `phancong_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  CONSTRAINT `phancong_ibfk_3` FOREIGN KEY (`maKyTuyenSinh`, `maMonThi`) REFERENCES `lichthi` (`maKyTuyenSinh`, `maMonThi`),
  CONSTRAINT `phancong_ibfk_4` FOREIGN KEY (`maPhongThi`, `maKyTuyenSinh`) REFERENCES `phongthi` (`maPhongThi`, `maKyTuyenSinh`),
  CONSTRAINT `phancong_ibfk_5` FOREIGN KEY (`maDiemThi`, `maKyTuyenSinh`) REFERENCES `diemthi` (`maDiemThi`, `maKyTuyenSinh`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phancongphuckhao` (
  `maYeuCau` varchar(20) NOT NULL,
  `viTri` tinyint(4) NOT NULL CHECK (`viTri` in (1,2)),
  `maNhanSu` varchar(20) NOT NULL,
  `maPhanCong` varchar(20) NOT NULL,
  `diemCham` decimal(4,2) DEFAULT NULL CHECK (`diemCham` between 0 and 10),
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`maYeuCau`,`viTri`),
  UNIQUE KEY `maYeuCau` (`maYeuCau`,`maNhanSu`),
  KEY `maNhanSu` (`maNhanSu`),
  KEY `maPhanCong` (`maPhanCong`),
  CONSTRAINT `phancongphuckhao_ibfk_1` FOREIGN KEY (`maYeuCau`) REFERENCES `donphuckhao` (`maYeuCau`),
  CONSTRAINT `phancongphuckhao_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  CONSTRAINT `phancongphuckhao_ibfk_3` FOREIGN KEY (`maPhanCong`) REFERENCES `phancong` (`maPhanCong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `phongthi` (
  `maPhongThi` varchar(20) NOT NULL,
  `maDiemThi` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `tenPhongThi` varchar(100) NOT NULL,
  `soLuongThiSinh` int(11) NOT NULL DEFAULT 0 CHECK (`soLuongThiSinh` >= 0),
  `sucChua` int(11) NOT NULL DEFAULT 24 CHECK (`sucChua` > 0),
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  PRIMARY KEY (`maPhongThi`),
  UNIQUE KEY `maDiemThi` (`maDiemThi`,`tenPhongThi`),
  UNIQUE KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`),
  KEY `maDiemThi_2` (`maDiemThi`,`maKyTuyenSinh`),
  CONSTRAINT `phongthi_ibfk_1` FOREIGN KEY (`maDiemThi`, `maKyTuyenSinh`) REFERENCES `diemthi` (`maDiemThi`, `maKyTuyenSinh`),
  CONSTRAINT `CONSTRAINT_1` CHECK (`soLuongThiSinh` <= `sucChua`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `quyentruycap` (
  `maQuyen` varchar(20) NOT NULL,
  `tenQuyen` varchar(100) NOT NULL,
  `moTaQuyen` varchar(255) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  PRIMARY KEY (`maQuyen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `taikhoan` (
  `maTaiKhoan` varchar(20) NOT NULL,
  `tenDangNhap` varchar(100) NOT NULL,
  `matKhau` varchar(255) NOT NULL,
  `trangThai` enum('Hoạt động','Bị khóa','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp(),
  `maVaiTro` varchar(20) NOT NULL,
  `maNhanSu` varchar(20) DEFAULT NULL,
  `maThiSinh` varchar(20) DEFAULT NULL,
  `maTruong` varchar(20) DEFAULT NULL,
  `soTaiKhoan` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tenDangNhapCu` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`maTaiKhoan`),
  UNIQUE KEY `tenDangNhap` (`tenDangNhap`),
  UNIQUE KEY `uq_TaiKhoan_soTaiKhoan` (`soTaiKhoan`),
  UNIQUE KEY `maNhanSu` (`maNhanSu`),
  UNIQUE KEY `maThiSinh` (`maThiSinh`),
  UNIQUE KEY `uq_TaiKhoan_tenDangNhapCu` (`tenDangNhapCu`),
  KEY `maVaiTro` (`maVaiTro`),
  KEY `maTruong` (`maTruong`),
  CONSTRAINT `taikhoan_ibfk_1` FOREIGN KEY (`maVaiTro`) REFERENCES `vaitro` (`maVaiTro`),
  CONSTRAINT `taikhoan_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  CONSTRAINT `taikhoan_ibfk_3` FOREIGN KEY (`maThiSinh`) REFERENCES `thisinh` (`maThiSinh`),
  CONSTRAINT `taikhoan_ibfk_4` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`),
  CONSTRAINT `CONSTRAINT_1` CHECK ((`maNhanSu` is not null) + (`maThiSinh` is not null) = 1)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `taikhoanquyen` (
  `maTaiKhoan` varchar(20) NOT NULL,
  `maQuyen` varchar(20) NOT NULL,
  PRIMARY KEY (`maTaiKhoan`,`maQuyen`),
  KEY `maQuyen` (`maQuyen`),
  CONSTRAINT `taikhoanquyen_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`),
  CONSTRAINT `taikhoanquyen_ibfk_2` FOREIGN KEY (`maQuyen`) REFERENCES `quyentruycap` (`maQuyen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `thisinh` (
  `maThiSinh` varchar(20) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `ngaySinh` date NOT NULL,
  `gioiTinh` tinyint(4) NOT NULL CHECK (`gioiTinh` in (0,1,2)),
  `CCCD` varchar(12) DEFAULT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `soThiSinh` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`maThiSinh`),
  UNIQUE KEY `uq_ThiSinh_soThiSinh` (`soThiSinh`),
  UNIQUE KEY `CCCD` (`CCCD`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `truongthcs` (
  `maTruong` varchar(20) NOT NULL,
  `tenTruong` varchar(200) NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  PRIMARY KEY (`maTruong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `truongthpt` (
  `maTruong` varchar(20) NOT NULL,
  `tenTruong` varchar(200) NOT NULL,
  `loaiTruong` varchar(50) DEFAULT NULL,
  `diaChi` varchar(255) NOT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  PRIMARY KEY (`maTruong`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_baocaothongke` AS SELECT
 1 AS `maKyTuyenSinh`,
  1 AS `namTuyenSinh`,
  1 AS `tongSoDangKy`,
  1 AS `tongSoDuThi`,
  1 AS `tongSoTrungTuyen` */;
SET character_set_client = @saved_cs_client;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_chamthiandanh` AS SELECT
 1 AS `maPhanCong`,
  1 AS `maNhanSu`,
  1 AS `maKyTuyenSinh`,
  1 AS `maMonThi`,
  1 AS `maPhach`,
  1 AS `diemSo`,
  1 AS `trangThai` */;
SET character_set_client = @saved_cs_client;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_chitieu` AS SELECT
 1 AS `maChiTieu`,
  1 AS `maKyTuyenSinh`,
  1 AS `maTruong`,
  1 AS `soLuongChiTieu`,
  1 AS `khaNangTiepNhan`,
  1 AS `trangThai`,
  1 AS `soDaTuyen` */;
SET character_set_client = @saved_cs_client;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_diemthicongbo` AS SELECT
 1 AS `maThiSinh`,
  1 AS `maKyTuyenSinh`,
  1 AS `soBaoDanh`,
  1 AS `maMonThi`,
  1 AS `diemSo`,
  1 AS `trangThai` */;
SET character_set_client = @saved_cs_client;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `v_ketquaxettuyencongbo` AS SELECT
 1 AS `maThiSinh`,
  1 AS `maKyTuyenSinh`,
  1 AS `maTruong`,
  1 AS `thuTuNguyenVong`,
  1 AS `tongDiem`,
  1 AS `ketQua`,
  1 AS `ngayXet` */;
SET character_set_client = @saved_cs_client;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vaitro` (
  `maVaiTro` varchar(20) NOT NULL,
  `tenVaiTro` varchar(100) NOT NULL,
  `moTa` varchar(255) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động',
  PRIMARY KEY (`maVaiTro`),
  UNIQUE KEY `tenVaiTro` (`tenVaiTro`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vaitroquyen` (
  `maVaiTro` varchar(20) NOT NULL,
  `maQuyen` varchar(20) NOT NULL,
  PRIMARY KEY (`maVaiTro`,`maQuyen`),
  KEY `maQuyen` (`maQuyen`),
  CONSTRAINT `vaitroquyen_ibfk_1` FOREIGN KEY (`maVaiTro`) REFERENCES `vaitro` (`maVaiTro`),
  CONSTRAINT `vaitroquyen_ibfk_2` FOREIGN KEY (`maQuyen`) REFERENCES `quyentruycap` (`maQuyen`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

USE `tuyensinh_lop10_demo`;
/*!50001 DROP VIEW IF EXISTS `v_baocaothongke`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `v_baocaothongke` AS select `k`.`maKyTuyenSinh` AS `maKyTuyenSinh`,`k`.`namTuyenSinh` AS `namTuyenSinh`,(select count(0) from `hosotuyensinh` `h` where `h`.`maKyTuyenSinh` = `k`.`maKyTuyenSinh` and `h`.`trangThaiDuThi` = 'Dự thi' and `h`.`trangThai` <> 'Đã hủy') AS `tongSoDangKy`,(select count(0) from `hosotuyensinh` `h` where `h`.`maKyTuyenSinh` = `k`.`maKyTuyenSinh` and `h`.`daDuThi` = 1 and `h`.`trangThai` <> 'Đã hủy') AS `tongSoDuThi`,(select count(0) from (`ketquaxettuyen` `q` join `nguyenvong` `n` on(`n`.`maNguyenVong` = `q`.`maNguyenVong`)) where `n`.`maKyTuyenSinh` = `k`.`maKyTuyenSinh` and `q`.`ketQua` = 'Đậu' and `q`.`trangThai` = 'Đã công bố') AS `tongSoTrungTuyen` from `kytuyensinh` `k` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `v_chamthiandanh`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `v_chamthiandanh` AS select `p`.`maPhanCong` AS `maPhanCong`,`p`.`maNhanSu` AS `maNhanSu`,`b`.`maKyTuyenSinh` AS `maKyTuyenSinh`,`b`.`maMonThi` AS `maMonThi`,`b`.`maPhach` AS `maPhach`,`b`.`diemSo` AS `diemSo`,`b`.`trangThai` AS `trangThai` from (((`phamvicham` `v` join `phancong` `p` on(`p`.`maPhanCong` = `v`.`maPhanCong`)) join `hoidong` `d` on(`d`.`maHoiDong` = `p`.`maHoiDong`)) join `baithi` `b` on(`b`.`maBaiThi` = `v`.`maBaiThi` and `b`.`maKyTuyenSinh` = `p`.`maKyTuyenSinh` and `b`.`maMonThi` = `p`.`maMonThi`)) where `d`.`loaiHoiDong` = 'Chấm thi' and `p`.`trangThai` <> 'Đã hủy' and `b`.`maPhach` is not null */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `v_chitieu`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `v_chitieu` AS select `c`.`maChiTieu` AS `maChiTieu`,`c`.`maKyTuyenSinh` AS `maKyTuyenSinh`,`c`.`maTruong` AS `maTruong`,`c`.`soLuongChiTieu` AS `soLuongChiTieu`,`c`.`khaNangTiepNhan` AS `khaNangTiepNhan`,`c`.`trangThai` AS `trangThai`,(select count(0) from (`nguyenvong` `n` join `ketquaxettuyen` `q` on(`q`.`maNguyenVong` = `n`.`maNguyenVong`)) where `n`.`maKyTuyenSinh` = `c`.`maKyTuyenSinh` and `n`.`maTruong` = `c`.`maTruong` and `q`.`ketQua` = 'Đậu') AS `soDaTuyen` from `chitieutuyensinh` `c` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `v_diemthicongbo`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `v_diemthicongbo` AS select `h`.`maThiSinh` AS `maThiSinh`,`h`.`maKyTuyenSinh` AS `maKyTuyenSinh`,`h`.`soBaoDanh` AS `soBaoDanh`,`b`.`maMonThi` AS `maMonThi`,`b`.`diemSo` AS `diemSo`,`b`.`trangThai` AS `trangThai` from ((`baithi` `b` join `hosotuyensinh` `h` on(`h`.`maHoSo` = `b`.`maHoSo`)) join `kytuyensinh` `k` on(`k`.`maKyTuyenSinh` = `h`.`maKyTuyenSinh`)) where `k`.`trangThaiCongBoDiem` = 1 and `h`.`trangThai` <> 'Đã hủy' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!50001 DROP VIEW IF EXISTS `v_ketquaxettuyencongbo`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 SQL SECURITY DEFINER */
/*!50001 VIEW `v_ketquaxettuyencongbo` AS select `h`.`maThiSinh` AS `maThiSinh`,`n`.`maKyTuyenSinh` AS `maKyTuyenSinh`,`n`.`maTruong` AS `maTruong`,`n`.`thuTuNguyenVong` AS `thuTuNguyenVong`,`q`.`tongDiem` AS `tongDiem`,`q`.`ketQua` AS `ketQua`,`q`.`ngayXet` AS `ngayXet` from (((`ketquaxettuyen` `q` join `nguyenvong` `n` on(`n`.`maNguyenVong` = `q`.`maNguyenVong`)) join `hosotuyensinh` `h` on(`h`.`maHoSo` = `n`.`maHoSo`)) join `kytuyensinh` `k` on(`k`.`maKyTuyenSinh` = `n`.`maKyTuyenSinh`)) where `k`.`trangThaiCongBoKetQua` = 1 and `q`.`trangThai` = 'Đã công bố' */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;


SET NAMES utf8mb4;
START TRANSACTION;

INSERT INTO `chucvu` (`maChucVu`, `tenChucVu`, `moTa`) VALUES
('CV01', 'Thành viên', NULL),
('CV02', 'Trưởng hội đồng', NULL);

INSERT INTO `chuyenmon` (`maChuyenMon`, `tenChuyenMon`, `moTa`) VALUES
('CM01', 'Toán', NULL),
('CM02', 'Ngữ văn', NULL),
('CM03', 'Tiếng Anh', NULL),
('CM04', 'Quản trị hệ thống', NULL);

INSERT INTO `donvicongtac` (`maDonVi`, `tenDonVi`, `diaChi`) VALUES
('DV01', 'Đơn vị minh họa', NULL),
('DVDEMO_BA', 'THPT Bình An', NULL),
('DVDEMO_HB', 'THPT Hòa Bình', NULL),
('DVDEMO_SO', 'Sở GD&ĐT (demo)', NULL),
('DVDEMO_TA', 'THPT Tân An', NULL);

INSERT INTO `monthi` (`maMonThi`, `tenMonThi`, `moTa`) VALUES
('ANH', 'Tiếng Anh', NULL),
('TOAN', 'Toán', NULL),
('VAN', 'Ngữ văn', NULL);

INSERT INTO `quyentruycap` (`maQuyen`, `tenQuyen`, `moTaQuyen`, `trangThai`) VALUES
('UC01', 'Đăng nhập tài khoản', NULL, 'Hoạt động'),
('UC02', 'Quản lý người dùng', NULL, 'Hoạt động'),
('UC03', 'Quản lý hồ sơ tuyển sinh', NULL, 'Hoạt động'),
('UC04', 'Xem hồ sơ thí sinh', NULL, 'Hoạt động'),
('UC05', 'Đăng ký nguyện vọng', NULL, 'Hoạt động'),
('UC06', 'Điều chỉnh nguyện vọng', NULL, 'Hoạt động'),
('UC07', 'Tra cứu điểm thi', NULL, 'Hoạt động'),
('UC08', 'Đăng ký phúc khảo', NULL, 'Hoạt động'),
('UC09', 'Xem kết quả xét tuyển', NULL, 'Hoạt động'),
('UC10', 'Thiết lập kỳ tuyển sinh', NULL, 'Hoạt động'),
('UC11', 'Quản lý danh mục trường', NULL, 'Hoạt động'),
('UC12', 'Phân bổ chỉ tiêu tuyển sinh', NULL, 'Hoạt động'),
('UC13', 'Quản lý điểm thi', NULL, 'Hoạt động'),
('UC14', 'Công bố kết quả xét tuyển', NULL, 'Hoạt động'),
('UC15', 'Quản lý hội đồng ra đề thi', NULL, 'Hoạt động'),
('UC16', 'Thống kê báo cáo kết quả tuyển sinh', NULL, 'Hoạt động'),
('UC17', 'Quản lý phách', NULL, 'Hoạt động'),
('UC18', 'Nhập điểm thi', NULL, 'Hoạt động'),
('UC19', 'Cập nhật điểm phúc khảo', NULL, 'Hoạt động'),
('UC20', 'Quản lý hội đồng coi thi', NULL, 'Hoạt động'),
('UC21', 'Quản lý hội đồng chấm thi', NULL, 'Hoạt động'),
('UC22', 'Quản lý nhân sự', NULL, 'Hoạt động'),
('UC23', 'Quản lý danh sách phúc khảo', NULL, 'Hoạt động'),
('UC24', 'Quản lý hội đồng phúc khảo', NULL, 'Hoạt động');

INSERT INTO `truongthcs` (`maTruong`, `tenTruong`, `diaChi`, `trangThai`) VALUES
('THCS01', 'THCS An Bình', NULL, 'Hoạt động'),
('THCS02', 'THCS Hòa An', 'Địa chỉ giả lập 02', 'Hoạt động'),
('THCS03', 'THCS Tân Bình', 'Địa chỉ giả lập 03', 'Hoạt động');

INSERT INTO `truongthpt` (`maTruong`, `tenTruong`, `loaiTruong`, `diaChi`, `trangThai`) VALUES
('THPT01', 'THPT Bình An', NULL, 'TP. Hồ Chí Minh', 'Hoạt động'),
('THPT02', 'THPT Hòa Bình', NULL, 'TP. Hồ Chí Minh', 'Hoạt động'),
('THPT03', 'THPT Tân An', NULL, 'TP. Hồ Chí Minh', 'Hoạt động'),
('THPT04', 'THPT An Phú', NULL, 'Địa chỉ giả lập 04', 'Hoạt động'),
('THPT05', 'THPT Phú An', NULL, 'Địa chỉ giả lập 05', 'Hoạt động'),
('THPT06', 'THPT Lê Quý Đôn', NULL, '12 đường Hoa Sen, phường An Phú, TP. Hồ Chí Minh', 'Hoạt động'),
('THPT07', 'THPT Nguyễn Trãi', NULL, '45 đường Bình Minh, phường Bình An, TP. Hồ Chí Minh', 'Hoạt động'),
('THPT08', 'THPT Trần Hưng Đạo', NULL, '78 đường Hướng Dương, phường Tân An, TP. Hồ Chí Minh', 'Hoạt động'),
('THPT09', 'THPT Nguyễn Du', NULL, '26 đường Hòa An, phường Hòa Bình, TP. Hồ Chí Minh', 'Hoạt động'),
('THPT10', 'THPT Phan Chu Trinh', NULL, '91 đường Thanh Xuân, phường Phú An, TP. Hồ Chí Minh', 'Hoạt động');

INSERT INTO `vaitro` (`maVaiTro`, `tenVaiTro`, `moTa`, `trangThai`) VALUES
('ADMIN', 'Quản trị viên', NULL, 'Hoạt động'),
('CHAM', 'Hội đồng chấm thi', NULL, 'Hoạt động'),
('PHACH', 'Cán bộ quản lý phách', NULL, 'Hoạt động'),
('PK', 'Hội đồng phúc khảo', NULL, 'Hoạt động'),
('SO', 'Sở GD&ĐT', NULL, 'Hoạt động'),
('THPT', 'Trường THPT', NULL, 'Hoạt động'),
('TS', 'Thí sinh/Phụ huynh', NULL, 'Hoạt động');

INSERT INTO `vaitroquyen` (`maVaiTro`, `maQuyen`) VALUES
('ADMIN', 'UC01'),
('ADMIN', 'UC02'),
('ADMIN', 'UC03'),
('ADMIN', 'UC22'),
('CHAM', 'UC01'),
('CHAM', 'UC18'),
('PHACH', 'UC01'),
('PHACH', 'UC17'),
('PK', 'UC01'),
('PK', 'UC19'),
('PK', 'UC23'),
('SO', 'UC01'),
('SO', 'UC10'),
('SO', 'UC11'),
('SO', 'UC12'),
('SO', 'UC13'),
('SO', 'UC14'),
('SO', 'UC15'),
('SO', 'UC16'),
('SO', 'UC20'),
('SO', 'UC21'),
('SO', 'UC24'),
('THPT', 'UC01'),
('THPT', 'UC16'),
('TS', 'UC01'),
('TS', 'UC04'),
('TS', 'UC05'),
('TS', 'UC06'),
('TS', 'UC07'),
('TS', 'UC08'),
('TS', 'UC09');

INSERT INTO `kytuyensinh` (`maKyTuyenSinh`, `tenKyTuyenSinh`, `namTuyenSinh`, `namHoc`, `ngayBatDau`, `ngayKetThuc`, `ngayBatDauDangKy`, `ngayKetThucDangKy`, `ngayBatDauDieuChinh`, `ngayKetThucDieuChinh`, `ngayBatDauThi`, `ngayKetThucThi`, `ngayBatDauPhucKhao`, `ngayKetThucPhucKhao`, `ngayBatDauXetTuyen`, `ngayKetThucXetTuyen`, `trangThaiCongBoDiem`, `ngayCongBoDiem`, `trangThaiCongBoKetQua`, `ngayCongBoKetQua`, `trangThai`) VALUES
('KY2026', 'Năm học 2026 - 2027', '2026', '2026-2027', '2026-12-01', '2027-03-31', '2026-12-04 07:00:00', '2026-12-05 02:00:00', '2026-12-05 03:00:00', '2027-01-12 05:00:00', '2027-02-06', '2027-02-07', '2027-02-20 07:00:00', '2027-02-25 17:00:00', '2027-03-01 07:00:00', '2027-03-10 17:00:00', '0', NULL, '0', NULL, 'Đang diễn ra');

INSERT INTO `khanangtiepnhan` (`maKyTuyenSinh`, `maTruong`, `sucChua`) VALUES
('KY2026', 'THPT01', '500'),
('KY2026', 'THPT02', '300'),
('KY2026', 'THPT03', '250'),
('KY2026', 'THPT04', '400'),
('KY2026', 'THPT05', '100'),
('KY2026', 'THPT06', '600'),
('KY2026', 'THPT07', '260'),
('KY2026', 'THPT08', '170'),
('KY2026', 'THPT09', '147'),
('KY2026', 'THPT10', '1000');

INSERT INTO `chitieutuyensinh` (`maChiTieu`, `maKyTuyenSinh`, `maTruong`, `soLuongChiTieu`, `khaNangTiepNhan`, `trangThai`) VALUES
('CT411B7165964D1A87', 'KY2026', 'THPT02', '300', '300', 'Đang áp dụng'),
('CT55A2CBF5C9862BA9', 'KY2026', 'THPT07', '260', '260', 'Đang áp dụng'),
('CT79F5BD743134772E', 'KY2026', 'THPT08', '170', '170', 'Đang áp dụng'),
('CT90A82ECDB4FEA775', 'KY2026', 'THPT03', '250', '250', 'Đang áp dụng'),
('CTA4EC67DEA00C61AA', 'KY2026', 'THPT09', '147', '147', 'Đang áp dụng'),
('CTAF8F621CF4AC8CA6', 'KY2026', 'THPT04', '400', '400', 'Đang áp dụng'),
('CTBD42E7CB92D0DA48', 'KY2026', 'THPT06', '600', '600', 'Đang áp dụng'),
('CTDF2981A64A561AD3', 'KY2026', 'THPT01', '500', '500', 'Đang áp dụng'),
('CTE439B48C353254D4', 'KY2026', 'THPT10', '1000', '1000', 'Đang áp dụng'),
('CTF6965E4E49305F5D', 'KY2026', 'THPT05', '100', '100', 'Đang áp dụng');

INSERT INTO nhansu (maNhanSu, hoTen, maDonVi, maChuyenMon)
VALUES ('NSADMIN', 'Quản trị hệ thống', 'DVDEMO_SO', 'CM04');
INSERT INTO taikhoan (maTaiKhoan, tenDangNhap, matKhau, maVaiTro, maNhanSu)
VALUES ('TK001', 'NSADMIN', '$2y$10$lII5lvk68JNmKnfz0Mnhqed3ZAx8HMMOJXLdEMpmnxt1aPgHkmTMW', 'ADMIN', 'NSADMIN');
INSERT INTO taikhoanquyen (maTaiKhoan, maQuyen)
SELECT 'TK001', maQuyen FROM vaitroquyen
WHERE maVaiTro='ADMIN' AND maQuyen IN ('UC01', 'UC02', 'UC03', 'UC22');

COMMIT;
