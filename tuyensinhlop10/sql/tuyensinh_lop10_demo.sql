-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 05, 2026 lúc 06:41 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `tuyensinh_lop10_demo`
--

CREATE DATABASE IF NOT EXISTS `tuyensinh_lop10_demo` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `tuyensinh_lop10_demo`;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `baithi`
--

CREATE TABLE `baithi` (
  `maBaiThi` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maMonThi` varchar(20) NOT NULL,
  `maPhongThi` varchar(20) NOT NULL,
  `ngayThi` date NOT NULL,
  `maPhach` varchar(20) DEFAULT NULL,
  `diemSo` decimal(4,2) DEFAULT NULL CHECK (`diemSo` between 0 and 10),
  `trangThai` enum('Chưa chấm','Đã chấm','Vắng thi') NOT NULL DEFAULT 'Chưa chấm'
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitieutuyensinh`
--

CREATE TABLE `chitieutuyensinh` (
  `maChiTieu` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `soLuongChiTieu` int(11) NOT NULL CHECK (`soLuongChiTieu` > 0),
  `khaNangTiepNhan` int(11) NOT NULL CHECK (`khaNangTiepNhan` > 0),
  `trangThai` enum('Đang áp dụng','Ngừng áp dụng') NOT NULL DEFAULT 'Đang áp dụng'
) ;

--
-- Đang đổ dữ liệu cho bảng `chitieutuyensinh`
--

INSERT INTO `chitieutuyensinh` (`maChiTieu`, `maKyTuyenSinh`, `maTruong`, `soLuongChiTieu`, `khaNangTiepNhan`, `trangThai`) VALUES
('CT411B7165964D1A87', 'KY2026', 'THPT02', 300, 300, 'Đang áp dụng'),
('CT55A2CBF5C9862BA9', 'KY2026', 'THPT07', 260, 260, 'Đang áp dụng'),
('CT79F5BD743134772E', 'KY2026', 'THPT08', 170, 170, 'Đang áp dụng'),
('CT90A82ECDB4FEA775', 'KY2026', 'THPT03', 250, 250, 'Đang áp dụng'),
('CTA4EC67DEA00C61AA', 'KY2026', 'THPT09', 147, 147, 'Đang áp dụng'),
('CTAF8F621CF4AC8CA6', 'KY2026', 'THPT04', 400, 400, 'Đang áp dụng'),
('CTBD42E7CB92D0DA48', 'KY2026', 'THPT06', 600, 600, 'Đang áp dụng'),
('CTDF2981A64A561AD3', 'KY2026', 'THPT01', 500, 500, 'Đang áp dụng'),
('CTE439B48C353254D4', 'KY2026', 'THPT10', 1000, 1000, 'Đang áp dụng'),
('CTF6965E4E49305F5D', 'KY2026', 'THPT05', 100, 100, 'Đang áp dụng');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chucvu`
--

CREATE TABLE `chucvu` (
  `maChucVu` varchar(20) NOT NULL,
  `tenChucVu` varchar(100) NOT NULL,
  `moTa` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chucvu`
--

INSERT INTO `chucvu` (`maChucVu`, `tenChucVu`, `moTa`) VALUES
('CV01', 'Thành viên', NULL),
('CV02', 'Trưởng hội đồng', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chuyenmon`
--

CREATE TABLE `chuyenmon` (
  `maChuyenMon` varchar(20) NOT NULL,
  `tenChuyenMon` varchar(100) NOT NULL,
  `moTa` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chuyenmon`
--

INSERT INTO `chuyenmon` (`maChuyenMon`, `tenChuyenMon`, `moTa`) VALUES
('CM01', 'Toán', NULL),
('CM02', 'Ngữ văn', NULL),
('CM03', 'Tiếng Anh', NULL),
('CM04', 'Quản trị hệ thống', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diemchuan`
--

CREATE TABLE `diemchuan` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `thuTuNguyenVong` tinyint(4) NOT NULL CHECK (`thuTuNguyenVong` between 1 and 3),
  `diemChuan` decimal(5,2) NOT NULL CHECK (`diemChuan` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `diemthi`
--

CREATE TABLE `diemthi` (
  `maDiemThi` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `tenDiemThi` varchar(200) NOT NULL,
  `diaChi` varchar(255) NOT NULL,
  `soPhongThi` int(11) NOT NULL DEFAULT 0 CHECK (`soPhongThi` >= 0),
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `donphuckhao`
--

CREATE TABLE `donphuckhao` (
  `maYeuCau` varchar(20) NOT NULL,
  `maBaiThi` varchar(20) NOT NULL,
  `ngayYeuCau` datetime NOT NULL DEFAULT current_timestamp(),
  `lyDo` varchar(500) NOT NULL,
  `trangThai` enum('Đã gửi','Đã tiếp nhận','Đang chấm','Đã hoàn thành','Từ chối') NOT NULL DEFAULT 'Đã gửi',
  `diemLucDangKy` decimal(4,2) DEFAULT NULL CHECK (`diemLucDangKy` between 0 and 10)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `donvicongtac`
--

CREATE TABLE `donvicongtac` (
  `maDonVi` varchar(20) NOT NULL,
  `tenDonVi` varchar(200) NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `donvicongtac`
--

INSERT INTO `donvicongtac` (`maDonVi`, `tenDonVi`, `diaChi`, `soDienThoai`, `email`) VALUES
('DV01', 'Đơn vị minh họa', NULL, NULL, NULL),
('DVDEMO_BA', 'THPT Bình An', NULL, NULL, NULL),
('DVDEMO_HB', 'THPT Hòa Bình', NULL, NULL, NULL),
('DVDEMO_SO', 'Sở GD&ĐT (demo)', NULL, NULL, NULL),
('DVDEMO_TA', 'THPT Tân An', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `dotnhapexcel`
--

CREATE TABLE `dotnhapexcel` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `maKyTuyenSinh` varchar(20) DEFAULT NULL,
  `maTaiKhoan` varchar(20) NOT NULL,
  `loaiNhap` varchar(50) NOT NULL,
  `tenFile` varchar(255) NOT NULL,
  `tongDong` int(11) NOT NULL DEFAULT 0,
  `soDongThanhCong` int(11) NOT NULL DEFAULT 0,
  `ngayNhap` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `dotnhapexcel`
--

INSERT INTO `dotnhapexcel` (`id`, `maKyTuyenSinh`, `maTaiKhoan`, `loaiNhap`, `tenFile`, `tongDong`, `soDongThanhCong`, `ngayNhap`) VALUES
(1, 'KY2026', 'TK01', 'Hồ sơ', 'Mau_20_ho_so_thi_sinh_2027_Moi.xlsx', 20, 20, '2026-12-05 01:57:23');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoidong`
--

CREATE TABLE `hoidong` (
  `maHoiDong` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `tenHoiDong` varchar(200) NOT NULL,
  `loaiHoiDong` enum('Ra đề','Coi thi','Chấm thi','Phúc khảo') NOT NULL,
  `ngayThanhLap` date NOT NULL,
  `trangThai` enum('Đang hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Đang hoạt động'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hosotuyensinh`
--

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
  `soHoSo` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `hosotuyensinh`
--

INSERT INTO `hosotuyensinh` (`maHoSo`, `maThiSinh`, `maKyTuyenSinh`, `maTruong`, `maPhongThi`, `soBaoDanh`, `ngayLap`, `trangThai`, `ketQuaXacNhan`, `ngayXacNhan`, `ghiChu`, `duDieuKien`, `thongTinHocTap`, `doiTuongUuTien`, `khuVucTuyenSinh`, `trangThaiUuTien`, `diemUuTien`, `trangThaiDuThi`, `daDuThi`, `soHoSo`) VALUES
('HS049D6BA9E087B0AB', 'TS784B73BB94952AF1', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 1),
('HS060B16F1B5D26252', 'TS4EB838ABA44ECA5A', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 2),
('HS20BBB10AA1DDEF4B', 'TSA5AFCB2D437A905A', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 3),
('HS2731423B2DBA5BBE', 'TSA8CA17EDCDC965EF', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 4),
('HS30A8F7BEDDA568FB', 'TS0FAE0F6DA52BCE58', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 5),
('HS3B8EFD9614344D83', 'TS93025E0BD84F20DA', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 6),
('HS4473986332A10AAC', 'TSF79DD31693274B4F', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 7),
('HS47A0D845D8C917A4', 'TS84D0C2363DC52A59', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 8),
('HS6C09E6383FCE4ADE', 'TS74D44AE891131DCC', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 9),
('HS79782FA22687AFDD', 'TS9B6DF680D4D6F6F6', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Dự thi', 0, 10),
('HS7D0BF1361D7F2214', 'TS8CD28325C6AC19E9', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 11),
('HS8220DCDB3830DAEB', 'TSD931C57987EB9934', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 12),
('HS886EE124AF4A45E6', 'TSEBA51B20ED4D53A4', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 13),
('HS9C376F4ECFEE90BF', 'TS5A4D0650EB755687', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 14),
('HS9F0DB29412EC829F', 'TSA83EFEC33BE39BA3', 'KY2026', 'THCS02', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 15),
('HSBCB66C52B1622CC5', 'TSC5263A9385DE0E61', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 16),
('HSC54552D75CD47D77', 'TS26A89C88795122E4', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 17),
('HSCABBA2019B910CD7', 'TS1713351D8C4C86B9', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 18),
('HSD2E204212747A5CB', 'TSDBCD83DD45D43FC6', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 19),
('HSE4F848C44223E29B', 'TS52B5F2F5DD04D72F', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 20);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ketquaphuckhao`
--

CREATE TABLE `ketquaphuckhao` (
  `maKetQuaPhucKhao` varchar(20) NOT NULL,
  `maYeuCauPhucKhao` varchar(20) NOT NULL,
  `diemTruocPhucKhao` decimal(4,2) NOT NULL CHECK (`diemTruocPhucKhao` between 0 and 10),
  `diemSauPhucKhao` decimal(4,2) NOT NULL CHECK (`diemSauPhucKhao` between 0 and 10),
  `ngayCapNhat` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `trangThai` enum('Chưa công bố','Đã công bố') NOT NULL DEFAULT 'Chưa công bố',
  `maNhanSu` varchar(20) NOT NULL,
  `maHoiDong` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ketquaxettuyen`
--

CREATE TABLE `ketquaxettuyen` (
  `maKetQua` varchar(20) NOT NULL,
  `maNguyenVong` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `tongDiem` decimal(5,2) NOT NULL CHECK (`tongDiem` >= 0),
  `ketQua` enum('Đậu','Không đậu') NOT NULL,
  `ngayXet` datetime NOT NULL DEFAULT current_timestamp(),
  `trangThai` enum('Chưa công bố','Đã công bố') NOT NULL DEFAULT 'Chưa công bố',
  `daKiemTra` tinyint(1) NOT NULL DEFAULT 0,
  `hoSoTrungTuyen` varchar(20) GENERATED ALWAYS AS (case when `ketQua` = 'Đậu' then `maHoSo` else NULL end) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khanangtiepnhan`
--

CREATE TABLE `khanangtiepnhan` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `sucChua` int(11) NOT NULL CHECK (`sucChua` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `khanangtiepnhan`
--

INSERT INTO `khanangtiepnhan` (`maKyTuyenSinh`, `maTruong`, `sucChua`) VALUES
('KY2026', 'THPT01', 500),
('KY2026', 'THPT02', 300),
('KY2026', 'THPT03', 250),
('KY2026', 'THPT04', 400),
('KY2026', 'THPT05', 100),
('KY2026', 'THPT06', 600),
('KY2026', 'THPT07', 260),
('KY2026', 'THPT08', 170),
('KY2026', 'THPT09', 147),
('KY2026', 'THPT10', 1000);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `kytuyensinh`
--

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
  `trangThai` enum('Chưa diễn ra','Đang diễn ra','Đã kết thúc') NOT NULL DEFAULT 'Chưa diễn ra'
) ;

--
-- Đang đổ dữ liệu cho bảng `kytuyensinh`
--

INSERT INTO `kytuyensinh` (`maKyTuyenSinh`, `tenKyTuyenSinh`, `namTuyenSinh`, `namHoc`, `ngayBatDau`, `ngayKetThuc`, `ngayBatDauDangKy`, `ngayKetThucDangKy`, `ngayBatDauDieuChinh`, `ngayKetThucDieuChinh`, `ngayBatDauThi`, `ngayKetThucThi`, `ngayBatDauPhucKhao`, `ngayKetThucPhucKhao`, `ngayBatDauXetTuyen`, `ngayKetThucXetTuyen`, `trangThaiCongBoDiem`, `ngayCongBoDiem`, `trangThaiCongBoKetQua`, `ngayCongBoKetQua`, `trangThai`) VALUES
('KY2026', 'Năm học 2026 - 2027', 2026, '2026-2027', '2026-12-01', '2027-03-31', '2026-12-04 07:00:00', '2026-12-05 02:00:00', '2026-12-05 03:00:00', '2027-01-12 05:00:00', '2027-02-06', '2027-02-07', '2027-02-20 07:00:00', '2027-02-25 17:00:00', '2027-03-01 07:00:00', '2027-03-10 17:00:00', 0, NULL, 0, NULL, 'Đang diễn ra');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lichthi`
--

CREATE TABLE `lichthi` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maMonThi` varchar(20) NOT NULL,
  `ngayThi` date NOT NULL,
  `gioBatDau` time NOT NULL,
  `buoiThi` enum('Sáng','Chiều') NOT NULL,
  `thoiGianLamBai` int(11) NOT NULL CHECK (`thoiGianLamBai` > 0),
  `heSo` decimal(4,2) NOT NULL DEFAULT 1.00 CHECK (`heSo` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `loinhapexcel`
--

CREATE TABLE `loinhapexcel` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `maDotNhap` bigint(20) UNSIGNED NOT NULL,
  `soDong` int(11) NOT NULL,
  `noiDungLoi` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `monthi`
--

CREATE TABLE `monthi` (
  `maMonThi` varchar(20) NOT NULL,
  `tenMonThi` varchar(100) NOT NULL,
  `moTa` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `monthi`
--

INSERT INTO `monthi` (`maMonThi`, `tenMonThi`, `moTa`) VALUES
('ANH', 'Tiếng Anh', NULL),
('TOAN', 'Toán', NULL),
('VAN', 'Ngữ văn', NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nguyenvong`
--

CREATE TABLE `nguyenvong` (
  `maNguyenVong` varchar(20) NOT NULL,
  `maHoSo` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  `thuTuNguyenVong` tinyint(4) NOT NULL CHECK (`thuTuNguyenVong` between 1 and 3),
  `ngayDangKy` datetime NOT NULL DEFAULT current_timestamp(),
  `ngayCapNhat` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `trangThai` enum('Đã đăng ký','Đã chốt') NOT NULL DEFAULT 'Đã đăng ký'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nguyenvong`
--

INSERT INTO `nguyenvong` (`maNguyenVong`, `maHoSo`, `maKyTuyenSinh`, `maTruong`, `thuTuNguyenVong`, `ngayDangKy`, `ngayCapNhat`, `trangThai`) VALUES
('NV4831F71FA23856A7', 'HS79782FA22687AFDD', 'KY2026', 'THPT01', 1, '2026-12-05 03:18:47', NULL, 'Đã đăng ký'),
('NVD5ABC0EEA0FBA5AB', 'HS79782FA22687AFDD', 'KY2026', 'THPT09', 3, '2026-12-05 03:18:47', NULL, 'Đã đăng ký'),
('NVE1BFD8B26D974211', 'HS79782FA22687AFDD', 'KY2026', 'THPT06', 2, '2026-12-05 03:18:47', NULL, 'Đã đăng ký');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhansu`
--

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
  `maChuyenMon` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhansu`
--

INSERT INTO `nhansu` (`maNhanSu`, `hoTen`, `ngaySinh`, `gioiTinh`, `CCCD`, `soDienThoai`, `email`, `diaChi`, `trangThaiHoatDong`, `maDonVi`, `maChucVu`, `maChuyenMon`) VALUES
('NS2027001', 'Nguyễn Hoàng Dũng', NULL, NULL, '999080482619', '0900000801', 'nguyenhoangdung80@example.com', NULL, 'Đang hoạt động', 'DVDEMO_BA', 'CV02', 'CM01'),
('NS2027002', 'Trần Thị Thanh Thủy', NULL, NULL, '999181730298', '0900000802', 'thanhthuy.tran@example.com', NULL, 'Đang hoạt động', 'DVDEMO_HB', 'CV01', 'CM01'),
('NS2027003', 'Lê Văn Khải', NULL, NULL, '999082159841', '0900000803', 'levankhai82@example.com', NULL, 'Đang hoạt động', 'DVDEMO_TA', 'CV01', 'CM01'),
('NS2027004', 'Phạm Ngọc Diệp', NULL, NULL, '999183624087', '0900000804', 'diep.pham83@example.com', NULL, 'Đang hoạt động', 'DVDEMO_BA', 'CV01', 'CM01'),
('NS2027005', 'Võ Minh Tuấn', NULL, NULL, '999084875136', '0900000805', 'vominhtuan@example.com', NULL, 'Đang hoạt động', 'DVDEMO_HB', 'CV01', 'CM01'),
('NS2027006', 'Đặng Thị Thu Hằng', NULL, NULL, '999185346729', '0900000806', 'thuhang.dang85@example.com', NULL, 'Đang hoạt động', 'DVDEMO_TA', 'CV02', 'CM02'),
('NS2027007', 'Bùi Quang Vinh', NULL, NULL, '999086905462', '0900000807', 'buiquangvinh@example.com', NULL, 'Đang hoạt động', 'DVDEMO_BA', 'CV01', 'CM02'),
('NS2027008', 'Huỳnh Ngọc Lan', NULL, NULL, '999187237851', '0900000808', 'ngoclan.huynh@example.com', NULL, 'Đang hoạt động', 'DVDEMO_HB', 'CV01', 'CM02'),
('NS2027009', 'Phan Thanh Hải', NULL, NULL, '999088591046', '0900000809', 'phanthanhhai88@example.com', NULL, 'Đang hoạt động', 'DVDEMO_TA', 'CV01', 'CM02'),
('NS2027010', 'Đỗ Thị Kim Oanh', NULL, NULL, '999189168391', '0900000810', 'kimoanh.do@example.com', NULL, 'Đang hoạt động', 'DVDEMO_BA', 'CV01', 'CM02'),
('NS2027011', 'Ngô Đức Thịnh', NULL, NULL, '999090742519', '0900000811', 'ngoducthinh90@example.com', NULL, 'Đang hoạt động', 'DVDEMO_HB', 'CV02', 'CM03'),
('NS2027012', 'Dương Thị Phương Mai', NULL, NULL, '999191389107', '0900000812', 'phuongmai.duong@example.com', NULL, 'Đang hoạt động', 'DVDEMO_TA', 'CV01', 'CM03'),
('NS2027014', 'Hồ Thị Bích Ngọc', NULL, NULL, '999193204968', '0900000814', 'bichngoc.ho@example.com', NULL, 'Đang hoạt động', 'DVDEMO_HB', 'CV01', 'CM03'),
('NS2027015', 'Đinh Quốc Huy', NULL, NULL, '999094856309', '0900000815', 'dinhquochuy94@example.com', NULL, 'Đang hoạt động', 'DVDEMO_TA', 'CV01', 'CM03'),
('NSADM_LOAN', 'Bùi Phương Loan', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSADM_THY', 'Nguyễn Bích Thy', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSADM_TRONG', 'Hồ Minh Trọng', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSADM_VI', 'Phùng Võ Việt Tường Vi', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSADMIN', 'Trương Thanh Tú', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSCHAM', 'Giáo viên chấm mẫu', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_BA', NULL, 'CM01'),
('NSPHACH', 'Cán bộ phách mẫu', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSPK1', 'Giáo viên Toán A', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_BA', NULL, 'CM01'),
('NSSO', 'Cán bộ Sở mẫu', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSTHPT', 'Cán bộ trường mẫu', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_BA', NULL, 'CM04');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhansukytuyensinh`
--

CREATE TABLE `nhansukytuyensinh` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `maNhanSu` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhansukytuyensinh`
--

INSERT INTO `nhansukytuyensinh` (`maKyTuyenSinh`, `maNhanSu`) VALUES
('KY2026', 'NS2027001'),
('KY2026', 'NS2027002'),
('KY2026', 'NS2027003'),
('KY2026', 'NS2027004'),
('KY2026', 'NS2027005'),
('KY2026', 'NS2027006'),
('KY2026', 'NS2027007'),
('KY2026', 'NS2027008'),
('KY2026', 'NS2027009'),
('KY2026', 'NS2027010'),
('KY2026', 'NS2027011'),
('KY2026', 'NS2027012'),
('KY2026', 'NS2027014'),
('KY2026', 'NS2027015');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhatkyhethong`
--

CREATE TABLE `nhatkyhethong` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `maTaiKhoan` varchar(20) DEFAULT NULL,
  `hanhDong` varchar(100) NOT NULL,
  `tenBang` varchar(100) NOT NULL,
  `maBanGhi` varchar(100) DEFAULT NULL,
  `duLieuCu` longtext DEFAULT NULL,
  `duLieuMoi` longtext DEFAULT NULL,
  `ngayTao` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhatkyhethong`
--

INSERT INTO `nhatkyhethong` (`id`, `maTaiKhoan`, `hanhDong`, `tenBang`, `maBanGhi`, `duLieuCu`, `duLieuMoi`, `ngayTao`) VALUES
(1, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-04 23:18:05'),
(2, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-04 23:25:05'),
(3, 'TKADM_TRONG', 'Đăng nhập', 'TaiKhoan', 'TKADM_TRONG', NULL, NULL, '2026-12-04 23:25:26'),
(4, 'TKADM_THY', 'Đăng nhập', 'TaiKhoan', 'TKADM_THY', NULL, NULL, '2026-12-04 23:25:49'),
(5, 'TKADM_LOAN', 'Đăng nhập', 'TaiKhoan', 'TKADM_LOAN', NULL, NULL, '2026-12-04 23:26:09'),
(6, 'TKADM_VI', 'Đăng nhập', 'TaiKhoan', 'TKADM_VI', NULL, NULL, '2026-12-04 23:26:32'),
(7, 'TKADM_TRONG', 'Đăng nhập', 'TaiKhoan', 'TKADM_TRONG', NULL, NULL, '2026-12-04 23:26:55'),
(8, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-04 23:27:26'),
(12, 'TK05', 'Đăng nhập', 'TaiKhoan', 'TK05', NULL, NULL, '2026-12-04 23:32:15'),
(13, 'TK06', 'Đăng nhập', 'TaiKhoan', 'TK06', NULL, NULL, '2026-12-04 23:32:42'),
(14, 'TK04', 'Đăng nhập', 'TaiKhoan', 'TK04', NULL, NULL, '2026-12-04 23:33:14'),
(17, 'TK07', 'Đăng nhập', 'TaiKhoan', 'TK07', NULL, NULL, '2026-12-04 23:34:36'),
(18, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-04 23:35:21'),
(19, 'TKADM_THY', 'Đăng nhập', 'TaiKhoan', 'TKADM_THY', NULL, NULL, '2026-12-05 00:23:44'),
(20, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 00:30:21'),
(36, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 01:26:31'),
(37, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 01:43:32'),
(38, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 01:43:47'),
(39, 'TK02', 'kythi - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 01:48:25'),
(40, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 01:48:51'),
(41, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 01:51:46'),
(42, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 01:52:14'),
(43, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS79782FA22687AFDD', NULL, NULL, '2026-12-05 01:57:23'),
(44, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS6C09E6383FCE4ADE', NULL, NULL, '2026-12-05 01:57:23'),
(45, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS886EE124AF4A45E6', NULL, NULL, '2026-12-05 01:57:23'),
(46, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HSBCB66C52B1622CC5', NULL, NULL, '2026-12-05 01:57:23'),
(47, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS9F0DB29412EC829F', NULL, NULL, '2026-12-05 01:57:23'),
(48, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HSC54552D75CD47D77', NULL, NULL, '2026-12-05 01:57:23'),
(49, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS2731423B2DBA5BBE', NULL, NULL, '2026-12-05 01:57:23'),
(50, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS7D0BF1361D7F2214', NULL, NULL, '2026-12-05 01:57:23'),
(51, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS060B16F1B5D26252', NULL, NULL, '2026-12-05 01:57:23'),
(52, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HSCABBA2019B910CD7', NULL, NULL, '2026-12-05 01:57:23'),
(53, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS47A0D845D8C917A4', NULL, NULL, '2026-12-05 01:57:23'),
(54, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HSD2E204212747A5CB', NULL, NULL, '2026-12-05 01:57:23'),
(55, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS049D6BA9E087B0AB', NULL, NULL, '2026-12-05 01:57:23'),
(56, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS20BBB10AA1DDEF4B', NULL, NULL, '2026-12-05 01:57:23'),
(57, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HSE4F848C44223E29B', NULL, NULL, '2026-12-05 01:57:23'),
(58, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS9C376F4ECFEE90BF', NULL, NULL, '2026-12-05 01:57:23'),
(59, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS4473986332A10AAC', NULL, NULL, '2026-12-05 01:57:23'),
(60, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS30A8F7BEDDA568FB', NULL, NULL, '2026-12-05 01:57:23'),
(61, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS3B8EFD9614344D83', NULL, NULL, '2026-12-05 01:57:23'),
(62, 'TK01', 'Tạo hồ sơ', 'HoSoTuyenSinh', 'HS8220DCDB3830DAEB', NULL, NULL, '2026-12-05 01:57:23'),
(63, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK73C6BABDEF20AE20', NULL, NULL, '2026-12-05 02:09:57'),
(64, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKBE362096A1EADB72', NULL, NULL, '2026-12-05 02:09:57'),
(65, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK60C0EDF28859D7C2', NULL, NULL, '2026-12-05 02:09:57'),
(66, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK17038F7CB8585F54', NULL, NULL, '2026-12-05 02:09:57'),
(67, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK31AB30E840BFC895', NULL, NULL, '2026-12-05 02:09:57'),
(68, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK920F919B748282F1', NULL, NULL, '2026-12-05 02:09:57'),
(69, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKBC5267174131EDAE', NULL, NULL, '2026-12-05 02:09:57'),
(70, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKC76F52BAE34D2F4C', NULL, NULL, '2026-12-05 02:09:57'),
(71, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKF3EBF763CE3B5127', NULL, NULL, '2026-12-05 02:09:57'),
(72, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:09:57'),
(73, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK76D0F875F8EB75A0', NULL, NULL, '2026-12-05 02:09:57'),
(74, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKE781131974B7C334', NULL, NULL, '2026-12-05 02:09:57'),
(75, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKA4C597D9F3BCB980', NULL, NULL, '2026-12-05 02:09:58'),
(76, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKACC53EC48CA6B1D4', NULL, NULL, '2026-12-05 02:09:58'),
(77, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK561B73D81DC7EECB', NULL, NULL, '2026-12-05 02:09:58'),
(78, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKFBE8D7535B12C6D9', NULL, NULL, '2026-12-05 02:09:58'),
(79, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK3D13418059977F05', NULL, NULL, '2026-12-05 02:09:58'),
(80, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TK222F6DD4484EF7FD', NULL, NULL, '2026-12-05 02:09:58'),
(81, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKD2B886752B29F80D', NULL, NULL, '2026-12-05 02:09:58'),
(82, 'TK01', 'Cấp tài khoản thí sinh', 'TaiKhoan', 'TKC4BE4A3ACA6C5B91', NULL, NULL, '2026-12-05 02:09:58'),
(83, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:15:16'),
(84, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 02:15:34'),
(115, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027001', NULL, NULL, '2026-12-05 02:20:56'),
(116, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027002', NULL, NULL, '2026-12-05 02:20:56'),
(117, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027003', NULL, NULL, '2026-12-05 02:20:56'),
(118, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027004', NULL, NULL, '2026-12-05 02:20:56'),
(119, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027005', NULL, NULL, '2026-12-05 02:20:56'),
(120, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027006', NULL, NULL, '2026-12-05 02:20:56'),
(121, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027007', NULL, NULL, '2026-12-05 02:20:56'),
(122, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027008', NULL, NULL, '2026-12-05 02:20:56'),
(123, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027009', NULL, NULL, '2026-12-05 02:20:56'),
(124, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027010', NULL, NULL, '2026-12-05 02:20:56'),
(125, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027011', NULL, NULL, '2026-12-05 02:20:56'),
(126, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027012', NULL, NULL, '2026-12-05 02:20:56'),
(127, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027013', NULL, NULL, '2026-12-05 02:20:56'),
(128, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027014', NULL, NULL, '2026-12-05 02:20:56'),
(129, 'TK01', 'nhansu - save', 'NghiepVu', 'NS2027015', NULL, NULL, '2026-12-05 02:20:56'),
(130, 'TK01', 'nhansu - update', 'NghiepVu', 'NS2027007', NULL, NULL, '2026-12-05 02:21:12'),
(131, 'TK01', 'nhansu - delete', 'NghiepVu', 'NS2027013', NULL, NULL, '2026-12-05 02:22:14'),
(132, 'TK01', 'Quản lý tài khoản - save', 'TaiKhoan', 'TK7584158964830997', NULL, NULL, '2026-12-05 02:25:00'),
(133, 'TK7584158964830997', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830997', NULL, NULL, '2026-12-05 02:25:11'),
(134, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 02:25:17'),
(135, 'TK7584158964830997', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830997', NULL, NULL, '2026-12-05 02:31:11'),
(136, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:31:18'),
(137, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 02:32:22'),
(138, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT01', NULL, NULL, '2026-12-05 02:33:42'),
(144, 'TK02', 'truong - create', 'NghiepVu', 'THPT06', NULL, NULL, '2026-12-05 02:34:26'),
(145, 'TK02', 'truong - create', 'NghiepVu', 'THPT07', NULL, NULL, '2026-12-05 02:34:26'),
(146, 'TK02', 'truong - create', 'NghiepVu', 'THPT08', NULL, NULL, '2026-12-05 02:34:26'),
(147, 'TK02', 'truong - create', 'NghiepVu', 'THPT09', NULL, NULL, '2026-12-05 02:34:26'),
(148, 'TK02', 'truong - create', 'NghiepVu', 'THPT10', NULL, NULL, '2026-12-05 02:34:26'),
(149, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:34:35'),
(150, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 02:44:05'),
(151, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:46:29'),
(152, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 02:46:42'),
(153, 'TK02', 'kythi - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 02:49:28'),
(154, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:49:41'),
(155, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 02:50:01'),
(156, 'TK02', 'kythi - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 02:50:20'),
(157, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:50:24'),
(158, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 02:50:51'),
(159, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CTDF2981A64A561AD3', NULL, NULL, '2026-12-05 02:51:13'),
(160, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT02', NULL, NULL, '2026-12-05 02:51:33'),
(161, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT03', NULL, NULL, '2026-12-05 02:51:40'),
(162, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT04', NULL, NULL, '2026-12-05 02:51:45'),
(163, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT05', NULL, NULL, '2026-12-05 02:51:55'),
(164, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT06', NULL, NULL, '2026-12-05 02:52:01'),
(165, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT07', NULL, NULL, '2026-12-05 02:52:08'),
(166, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT08', NULL, NULL, '2026-12-05 02:52:13'),
(167, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT09', NULL, NULL, '2026-12-05 02:52:18'),
(168, 'TK02', 'truong - capacity', 'NghiepVu', 'THPT10', NULL, NULL, '2026-12-05 02:52:24'),
(169, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CTAF8F621CF4AC8CA6', NULL, NULL, '2026-12-05 02:52:34'),
(170, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CT411B7165964D1A87', NULL, NULL, '2026-12-05 02:52:38'),
(171, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CTBD42E7CB92D0DA48', NULL, NULL, '2026-12-05 02:52:42'),
(172, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CT55A2CBF5C9862BA9', NULL, NULL, '2026-12-05 02:52:48'),
(173, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CT90A82ECDB4FEA775', NULL, NULL, '2026-12-05 02:52:52'),
(174, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CT79F5BD743134772E', NULL, NULL, '2026-12-05 02:52:56'),
(175, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CTF6965E4E49305F5D', NULL, NULL, '2026-12-05 02:53:02'),
(176, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CTE439B48C353254D4', NULL, NULL, '2026-12-05 02:53:07'),
(177, 'TK02', 'Phân bổ chỉ tiêu', 'ChiTieuTuyenSinh', 'CTA4EC67DEA00C61AA', NULL, NULL, '2026-12-05 02:53:11'),
(178, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 02:53:17'),
(179, 'TK0F357BF84C40BF6E', 'nguyenvong - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 02:53:42'),
(180, 'TK0F357BF84C40BF6E', 'nguyenvong - bosung', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 03:13:45'),
(181, 'TK0F357BF84C40BF6E', 'nguyenvong - delete', 'NguyenVong', 'NV044926F664E1EF57', NULL, NULL, '2026-12-05 03:14:41'),
(182, 'TK0F357BF84C40BF6E', 'nguyenvong - bosung', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 03:14:48'),
(183, 'TK0F357BF84C40BF6E', 'nguyenvong - edit', 'NguyenVong', 'NV1A946218FC1790BA', NULL, NULL, '2026-12-05 03:17:11'),
(184, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 03:17:22'),
(185, 'TK02', 'kythi - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 03:18:30'),
(186, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 03:18:35'),
(187, 'TK0F357BF84C40BF6E', 'dieuchinh - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 03:18:47'),
(188, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 03:23:58'),
(189, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 11:17:26'),
(190, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 11:32:40'),
(191, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 11:53:20'),
(192, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 11:54:57');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phamvicham`
--

CREATE TABLE `phamvicham` (
  `maPhanCong` varchar(20) NOT NULL,
  `maBaiThi` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phancong`
--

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
  `ghiChu` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phancongphuckhao`
--

CREATE TABLE `phancongphuckhao` (
  `maYeuCau` varchar(20) NOT NULL,
  `viTri` tinyint(4) NOT NULL CHECK (`viTri` in (1,2)),
  `maNhanSu` varchar(20) NOT NULL,
  `maPhanCong` varchar(20) NOT NULL,
  `diemCham` decimal(4,2) DEFAULT NULL CHECK (`diemCham` between 0 and 10),
  `ngayPhanCong` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phongthi`
--

CREATE TABLE `phongthi` (
  `maPhongThi` varchar(20) NOT NULL,
  `maDiemThi` varchar(20) NOT NULL,
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `tenPhongThi` varchar(100) NOT NULL,
  `soLuongThiSinh` int(11) NOT NULL DEFAULT 0 CHECK (`soLuongThiSinh` >= 0),
  `sucChua` int(11) NOT NULL DEFAULT 24 CHECK (`sucChua` > 0),
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động'
) ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `quyentruycap`
--

CREATE TABLE `quyentruycap` (
  `maQuyen` varchar(20) NOT NULL,
  `tenQuyen` varchar(100) NOT NULL,
  `moTaQuyen` varchar(255) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `quyentruycap`
--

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

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoan`
--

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
  `soTaiKhoan` bigint(20) UNSIGNED NOT NULL,
  `tenDangNhapCu` varchar(100) DEFAULT NULL
) ;

--
-- Đang đổ dữ liệu cho bảng `taikhoan`
--

INSERT INTO `taikhoan` (`maTaiKhoan`, `tenDangNhap`, `matKhau`, `trangThai`, `ngayTao`, `maVaiTro`, `maNhanSu`, `maThiSinh`, `maTruong`, `soTaiKhoan`, `tenDangNhapCu`) VALUES
('TK01', 'NSADMIN', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'ADMIN', 'NSADMIN', NULL, NULL, 1, 'admin'),
('TK02', 'NSSO', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'SO', 'NSSO', NULL, NULL, 2, 'sogd'),
('TK04', 'NSPK1', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'PK', 'NSPK1', NULL, NULL, 3, 'phuckhao'),
('TK05', 'NSPHACH', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'PHACH', 'NSPHACH', NULL, NULL, 4, 'phach'),
('TK06', 'NSCHAM', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'CHAM', 'NSCHAM', NULL, NULL, 5, 'chamthi'),
('TK07', 'NSTHPT', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'THPT', 'NSTHPT', NULL, 'THPT01', 6, 'truong'),
('TK0F357BF84C40BF6E', 'TS012', '$2y$10$YN5RQ9HlvESMaRGcgKt5X.tYE0KDUh1Kgh620n27Uyhh6vuqLBq8u', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS9B6DF680D4D6F6F6', NULL, 7, 'TS9B6DF680D4D6F6F6'),
('TK17038F7CB8585F54', 'TS015', '$2y$10$4TEUiCvkckYe2wboJQ20n.iNfxDby4siZ4iPI5FjWFkOp7RiNJDfm', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TSA8CA17EDCDC965EF', NULL, 8, 'TSA8CA17EDCDC965EF'),
('TK222F6DD4484EF7FD', 'TS002', '$2y$10$ntRXQyMORxWj/42fLaS51OyOA81M7VVL5HGVRLPQeRgxj8ymfT.Ve', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TS1713351D8C4C86B9', NULL, 9, 'TS1713351D8C4C86B9'),
('TK31AB30E840BFC895', 'TS001', '$2y$10$FLcp5q579LbR./tjbwCaduh9Vg7x53jP9A8nmPQ7wR7bmjBm4.a1a', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS0FAE0F6DA52BCE58', NULL, 10, 'TS0FAE0F6DA52BCE58'),
('TK3D13418059977F05', 'TS003', '$2y$10$yC0WTx/AWqJ84MXQm5IVieV5IqNFZ7I56z6lj/OxAsOQCV/B4TG7.', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TS26A89C88795122E4', NULL, 11, 'TS26A89C88795122E4'),
('TK561B73D81DC7EECB', 'TS014', '$2y$10$QQ03pqeU4r5T8tqZbmBk0epN4R8IVmOYxIKJvADKEtXFJ4KZD6jF6', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TSA83EFEC33BE39BA3', NULL, 12, 'TSA83EFEC33BE39BA3'),
('TK60C0EDF28859D7C2', 'TS013', '$2y$10$MV0vyuZ9yuDOcOKAG0j9HuAvjp70KbTi443LGOUjTXu12iqRuhRB2', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TSA5AFCB2D437A905A', NULL, 13, 'TSA5AFCB2D437A905A'),
('TK73C6BABDEF20AE20', 'TS008', '$2y$10$NTi/UXwYcXKrtBCOnfVpQOrDYHRKKVnq0z4Z.Xn2KBsuhcXjnnMbm', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS784B73BB94952AF1', NULL, 14, 'TS784B73BB94952AF1'),
('TK7584158964830997', 'NS2027010', '$2y$10$AN58SQuvcPBR.FlVUa/L2u81UJcE0uc5hKzonmIWBAoCPt6.noj8W', 'Hoạt động', '2026-12-05 02:25:00', 'CHAM', 'NS2027010', NULL, NULL, 31, NULL),
('TK76D0F875F8EB75A0', 'TS010', '$2y$10$f4hKUWMprwJxbizHx8x.T.WHrKwn7WGJkPZPy4vrSugqYRP/judKi', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS8CD28325C6AC19E9', NULL, 15, 'TS8CD28325C6AC19E9'),
('TK920F919B748282F1', 'TS011', '$2y$10$jZimhpxU54iOeCNcsXl51e.Ac3d.bv44ptflAxvEcZqRMCHfu/Uc.', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS93025E0BD84F20DA', NULL, 16, 'TS93025E0BD84F20DA'),
('TKA4C597D9F3BCB980', 'TS019', '$2y$10$q4HWNw4zKgXML.weXwtH8eBDGFfVwmwAai7CHxtrE2Dy9xJlVdQ3a', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TSEBA51B20ED4D53A4', NULL, 17, 'TSEBA51B20ED4D53A4'),
('TKACC53EC48CA6B1D4', 'TS006', '$2y$10$C2QyPMeHLcG38T.xoaGXo.tYV27m5rsszzVKgr23HGi7yS72km8dK', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TS5A4D0650EB755687', NULL, 18, 'TS5A4D0650EB755687'),
('TKADM_LOAN', 'NSADM_LOAN', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:05', 'ADMIN', 'NSADM_LOAN', NULL, NULL, 19, 'loan'),
('TKADM_THY', 'NSADM_THY', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:05', 'ADMIN', 'NSADM_THY', NULL, NULL, 20, 'thy'),
('TKADM_TRONG', 'NSADM_TRONG', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:05', 'ADMIN', 'NSADM_TRONG', NULL, NULL, 21, 'trong'),
('TKADM_VI', 'NSADM_VI', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:05', 'ADMIN', 'NSADM_VI', NULL, NULL, 22, 'vi'),
('TKBC5267174131EDAE', 'TS020', '$2y$10$J7zg05Wf3ogzHh7JV/7gpeIHpQM/QkO04SjWwnJug7cWUPDPtDXPC', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TSF79DD31693274B4F', NULL, 23, 'TSF79DD31693274B4F'),
('TKBE362096A1EADB72', 'TS004', '$2y$10$DSGbJeaF2YyEudnmlOxbp.QYeioLQ3RuQIxbhIFaFvjKwYWI3H69m', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS4EB838ABA44ECA5A', NULL, 24, 'TS4EB838ABA44ECA5A'),
('TKC4BE4A3ACA6C5B91', 'TS005', '$2y$10$qtujCKBClVYDpQTsyKJAGO0kxrY/rypkoqKCcZ7J0Nxz4dpZkn3Im', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TS52B5F2F5DD04D72F', NULL, 25, 'TS52B5F2F5DD04D72F'),
('TKC76F52BAE34D2F4C', 'TS009', '$2y$10$nHEkJ6IN3acAjWYxIB5NLeqBjeQMZo.epe0Gsjj.nZSB19fnTTyjm', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS84D0C2363DC52A59', NULL, 26, 'TS84D0C2363DC52A59'),
('TKD2B886752B29F80D', 'TS018', '$2y$10$LTFpPDsFcMpWIHjh9ULvce..9.DePTi1IoTw.aZj5Bbnqa5Z4P8YC', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TSDBCD83DD45D43FC6', NULL, 27, 'TSDBCD83DD45D43FC6'),
('TKE781131974B7C334', 'TS017', '$2y$10$ly1QAi9GkkIOZGzCMnzkQ.YdWR.zazRJj9pkb2VKcHcWopWebyriq', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TSD931C57987EB9934', NULL, 28, 'TSD931C57987EB9934'),
('TKF3EBF763CE3B5127', 'TS007', '$2y$10$0GRXFfPyD5sYzfToO0W.qOoylfcdVxXGwpC9RXoBcKf9TrFHxfnwm', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS74D44AE891131DCC', NULL, 29, 'TS74D44AE891131DCC'),
('TKFBE8D7535B12C6D9', 'TS016', '$2y$10$i7ifCiKU0txfIzrExr3JAu98rYKX40YjGOa4JXlnMiGQ3LsMLUGT.', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TSC5263A9385DE0E61', NULL, 30, 'TSC5263A9385DE0E61');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoanquyen`
--

CREATE TABLE `taikhoanquyen` (
  `maTaiKhoan` varchar(20) NOT NULL,
  `maQuyen` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoanquyen`
--

INSERT INTO `taikhoanquyen` (`maTaiKhoan`, `maQuyen`) VALUES
('TK01', 'UC01'),
('TK01', 'UC02'),
('TK01', 'UC03'),
('TK01', 'UC22'),
('TKADM_LOAN', 'UC01'),
('TKADM_LOAN', 'UC03'),
('TKADM_THY', 'UC01'),
('TKADM_THY', 'UC22'),
('TKADM_TRONG', 'UC01'),
('TKADM_TRONG', 'UC02'),
('TKADM_VI', 'UC01'),
('TKADM_VI', 'UC02'),
('TKADM_VI', 'UC22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thisinh`
--

CREATE TABLE `thisinh` (
  `maThiSinh` varchar(20) NOT NULL,
  `hoTen` varchar(100) NOT NULL,
  `ngaySinh` date NOT NULL,
  `gioiTinh` tinyint(4) NOT NULL CHECK (`gioiTinh` in (0,1,2)),
  `CCCD` varchar(12) DEFAULT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `soThiSinh` bigint(20) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thisinh`
--

INSERT INTO `thisinh` (`maThiSinh`, `hoTen`, `ngaySinh`, `gioiTinh`, `CCCD`, `diaChi`, `soDienThoai`, `email`, `soThiSinh`) VALUES
('TS0FAE0F6DA52BCE58', 'Hồ Ngọc Trâm', '2012-07-02', 0, '999312408629', NULL, NULL, NULL, 1),
('TS1713351D8C4C86B9', 'Đỗ Yến Nhi', '2012-10-05', 0, '999312168395', NULL, NULL, NULL, 2),
('TS26A89C88795122E4', 'Đặng Thảo Vy', '2012-06-04', 0, '999312346720', NULL, NULL, NULL, 3),
('TS4EB838ABA44ECA5A', 'Phan Đức Huy', '2012-09-11', 1, '999212591042', NULL, NULL, NULL, 4),
('TS52B5F2F5DD04D72F', 'Lê Anh Khoa', '2012-04-25', 1, '999212856302', NULL, NULL, NULL, 5),
('TS5A4D0650EB755687', 'Phạm Minh Châu', '2012-05-10', 0, '999312973615', NULL, NULL, NULL, 6),
('TS74D44AE891131DCC', 'Trần Khánh Linh', '2012-02-09', 0, '999312730294', NULL, NULL, NULL, 7),
('TS784B73BB94952AF1', 'Nguyễn Bảo Long', '2012-01-29', 1, '999212615728', NULL, NULL, NULL, 8),
('TS84D0C2363DC52A59', 'Ngô Thành Đạt', '2012-11-19', 1, '999212742516', NULL, NULL, NULL, 9),
('TS8CD28325C6AC19E9', 'Huỳnh Mai Anh', '2012-08-23', 0, '999312237856', NULL, NULL, NULL, 10),
('TS93025E0BD84F20DA', 'Đinh Quốc Khánh', '2012-08-28', 1, '999212687213', NULL, NULL, NULL, 11),
('TS9B6DF680D4D6F6F6', 'Nguyễn Gia Bảo', '2012-01-18', 1, '999212482615', NULL, NULL, NULL, 12),
('TSA5AFCB2D437A905A', 'Trần Mỹ Duyên', '2012-03-08', 0, '999312204963', NULL, NULL, NULL, 13),
('TSA83EFEC33BE39BA3', 'Võ Hoàng Phúc', '2012-05-27', 1, '999212875139', NULL, NULL, NULL, 14),
('TSA8CA17EDCDC965EF', 'Bùi Nhật Minh', '2012-07-16', 1, '999212905461', NULL, NULL, NULL, 15),
('TSC5263A9385DE0E61', 'Phạm Ngọc Bích', '2012-04-13', 0, '999312624083', NULL, NULL, NULL, 16),
('TSD931C57987EB9934', 'Tạ Hà My', '2012-10-14', 0, '999312135796', NULL, NULL, NULL, 17),
('TSDBCD83DD45D43FC6', 'Dương Tú Anh', '2012-12-07', 0, '999312389104', NULL, NULL, NULL, 18),
('TSEBA51B20ED4D53A4', 'Lê Minh Quân', '2012-03-21', 1, '999212159847', NULL, NULL, NULL, 19),
('TSF79DD31693274B4F', 'Vũ Quang Hưng', '2012-06-15', 1, '999212521487', NULL, NULL, NULL, 20);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `truongthcs`
--

CREATE TABLE `truongthcs` (
  `maTruong` varchar(20) NOT NULL,
  `tenTruong` varchar(200) NOT NULL,
  `diaChi` varchar(255) DEFAULT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `truongthcs`
--

INSERT INTO `truongthcs` (`maTruong`, `tenTruong`, `diaChi`, `soDienThoai`, `email`, `trangThai`) VALUES
('THCS01', 'THCS An Bình', NULL, NULL, NULL, 'Hoạt động'),
('THCS02', 'THCS Hòa An', 'Địa chỉ giả lập 02', NULL, NULL, 'Hoạt động'),
('THCS03', 'THCS Tân Bình', 'Địa chỉ giả lập 03', NULL, NULL, 'Hoạt động');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `truongthpt`
--

CREATE TABLE `truongthpt` (
  `maTruong` varchar(20) NOT NULL,
  `tenTruong` varchar(200) NOT NULL,
  `loaiTruong` varchar(50) DEFAULT NULL,
  `diaChi` varchar(255) NOT NULL,
  `soDienThoai` varchar(15) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `truongthpt`
--

INSERT INTO `truongthpt` (`maTruong`, `tenTruong`, `loaiTruong`, `diaChi`, `soDienThoai`, `email`, `trangThai`) VALUES
('THPT01', 'THPT Bình An', NULL, 'TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT02', 'THPT Hòa Bình', NULL, 'TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT03', 'THPT Tân An', NULL, 'TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT04', 'THPT An Phú', NULL, 'Địa chỉ giả lập 04', NULL, NULL, 'Hoạt động'),
('THPT05', 'THPT Phú An', NULL, 'Địa chỉ giả lập 05', NULL, NULL, 'Hoạt động'),
('THPT06', 'THPT Lê Quý Đôn', NULL, '12 đường Hoa Sen, phường An Phú, TP. Hồ Chí Minh', '0280000601', 'lequydon@example.com', 'Hoạt động'),
('THPT07', 'THPT Nguyễn Trãi', NULL, '45 đường Bình Minh, phường Bình An, TP. Hồ Chí Minh', '0280000602', 'nguyentrai@example.com', 'Hoạt động'),
('THPT08', 'THPT Trần Hưng Đạo', NULL, '78 đường Hướng Dương, phường Tân An, TP. Hồ Chí Minh', '0280000603', 'tranhungdao@example.com', 'Hoạt động'),
('THPT09', 'THPT Nguyễn Du', NULL, '26 đường Hòa An, phường Hòa Bình, TP. Hồ Chí Minh', '0280000604', 'nguyendu@example.com', 'Hoạt động'),
('THPT10', 'THPT Phan Chu Trinh', NULL, '91 đường Thanh Xuân, phường Phú An, TP. Hồ Chí Minh', '0280000605', 'phanchutrinh@example.com', 'Hoạt động');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaitro`
--

CREATE TABLE `vaitro` (
  `maVaiTro` varchar(20) NOT NULL,
  `tenVaiTro` varchar(100) NOT NULL,
  `moTa` varchar(255) DEFAULT NULL,
  `trangThai` enum('Hoạt động','Ngừng hoạt động') NOT NULL DEFAULT 'Hoạt động'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vaitro`
--

INSERT INTO `vaitro` (`maVaiTro`, `tenVaiTro`, `moTa`, `trangThai`) VALUES
('ADMIN', 'Quản trị viên', NULL, 'Hoạt động'),
('CHAM', 'Hội đồng chấm thi', NULL, 'Hoạt động'),
('PHACH', 'Cán bộ quản lý phách', NULL, 'Hoạt động'),
('PK', 'Hội đồng phúc khảo', NULL, 'Hoạt động'),
('SO', 'Sở GD&ĐT', NULL, 'Hoạt động'),
('THPT', 'Trường THPT', NULL, 'Hoạt động'),
('TS', 'Thí sinh/Phụ huynh', NULL, 'Hoạt động');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `vaitroquyen`
--

CREATE TABLE `vaitroquyen` (
  `maVaiTro` varchar(20) NOT NULL,
  `maQuyen` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `vaitroquyen`
--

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

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_baocaothongke`
-- (See below for the actual view)
--
CREATE TABLE `v_baocaothongke` (
`maKyTuyenSinh` varchar(20)
,`namTuyenSinh` int(11)
,`tongSoDangKy` bigint(21)
,`tongSoDuThi` bigint(21)
,`tongSoTrungTuyen` bigint(21)
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_chamthiandanh`
-- (See below for the actual view)
--
CREATE TABLE `v_chamthiandanh` (
`maPhanCong` varchar(20)
,`maNhanSu` varchar(20)
,`maKyTuyenSinh` varchar(20)
,`maMonThi` varchar(20)
,`maPhach` varchar(20)
,`diemSo` decimal(4,2)
,`trangThai` enum('Chưa chấm','Đã chấm','Vắng thi')
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_chitieu`
-- (See below for the actual view)
--
CREATE TABLE `v_chitieu` (
`maChiTieu` varchar(20)
,`maKyTuyenSinh` varchar(20)
,`maTruong` varchar(20)
,`soLuongChiTieu` int(11)
,`khaNangTiepNhan` int(11)
,`trangThai` enum('Đang áp dụng','Ngừng áp dụng')
,`soDaTuyen` bigint(21)
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_diemthicongbo`
-- (See below for the actual view)
--
CREATE TABLE `v_diemthicongbo` (
`maThiSinh` varchar(20)
,`maKyTuyenSinh` varchar(20)
,`soBaoDanh` varchar(20)
,`maMonThi` varchar(20)
,`diemSo` decimal(4,2)
,`trangThai` enum('Chưa chấm','Đã chấm','Vắng thi')
);

-- --------------------------------------------------------

--
-- Cấu trúc đóng vai cho view `v_ketquaxettuyencongbo`
-- (See below for the actual view)
--
CREATE TABLE `v_ketquaxettuyencongbo` (
`maThiSinh` varchar(20)
,`maKyTuyenSinh` varchar(20)
,`maTruong` varchar(20)
,`thuTuNguyenVong` tinyint(4)
,`tongDiem` decimal(5,2)
,`ketQua` enum('Đậu','Không đậu')
,`ngayXet` datetime
);

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_baocaothongke`
--
DROP TABLE IF EXISTS `v_baocaothongke`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_baocaothongke`  AS SELECT `k`.`maKyTuyenSinh` AS `maKyTuyenSinh`, `k`.`namTuyenSinh` AS `namTuyenSinh`, (select count(0) from `hosotuyensinh` `h` where `h`.`maKyTuyenSinh` = `k`.`maKyTuyenSinh` and `h`.`trangThaiDuThi` = 'Dự thi' and `h`.`trangThai` <> 'Đã hủy') AS `tongSoDangKy`, (select count(0) from `hosotuyensinh` `h` where `h`.`maKyTuyenSinh` = `k`.`maKyTuyenSinh` and `h`.`daDuThi` = 1 and `h`.`trangThai` <> 'Đã hủy') AS `tongSoDuThi`, (select count(0) from (`ketquaxettuyen` `q` join `nguyenvong` `n` on(`n`.`maNguyenVong` = `q`.`maNguyenVong`)) where `n`.`maKyTuyenSinh` = `k`.`maKyTuyenSinh` and `q`.`ketQua` = 'Đậu' and `q`.`trangThai` = 'Đã công bố') AS `tongSoTrungTuyen` FROM `kytuyensinh` AS `k` ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_chamthiandanh`
--
DROP TABLE IF EXISTS `v_chamthiandanh`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_chamthiandanh`  AS SELECT `p`.`maPhanCong` AS `maPhanCong`, `p`.`maNhanSu` AS `maNhanSu`, `b`.`maKyTuyenSinh` AS `maKyTuyenSinh`, `b`.`maMonThi` AS `maMonThi`, `b`.`maPhach` AS `maPhach`, `b`.`diemSo` AS `diemSo`, `b`.`trangThai` AS `trangThai` FROM (((`phamvicham` `v` join `phancong` `p` on(`p`.`maPhanCong` = `v`.`maPhanCong`)) join `hoidong` `d` on(`d`.`maHoiDong` = `p`.`maHoiDong`)) join `baithi` `b` on(`b`.`maBaiThi` = `v`.`maBaiThi` and `b`.`maKyTuyenSinh` = `p`.`maKyTuyenSinh` and `b`.`maMonThi` = `p`.`maMonThi`)) WHERE `d`.`loaiHoiDong` = 'Chấm thi' AND `p`.`trangThai` <> 'Đã hủy' AND `b`.`maPhach` is not null ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_chitieu`
--
DROP TABLE IF EXISTS `v_chitieu`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_chitieu`  AS SELECT `c`.`maChiTieu` AS `maChiTieu`, `c`.`maKyTuyenSinh` AS `maKyTuyenSinh`, `c`.`maTruong` AS `maTruong`, `c`.`soLuongChiTieu` AS `soLuongChiTieu`, `c`.`khaNangTiepNhan` AS `khaNangTiepNhan`, `c`.`trangThai` AS `trangThai`, (select count(0) from (`nguyenvong` `n` join `ketquaxettuyen` `q` on(`q`.`maNguyenVong` = `n`.`maNguyenVong`)) where `n`.`maKyTuyenSinh` = `c`.`maKyTuyenSinh` and `n`.`maTruong` = `c`.`maTruong` and `q`.`ketQua` = 'Đậu') AS `soDaTuyen` FROM `chitieutuyensinh` AS `c` ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_diemthicongbo`
--
DROP TABLE IF EXISTS `v_diemthicongbo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_diemthicongbo`  AS SELECT `h`.`maThiSinh` AS `maThiSinh`, `h`.`maKyTuyenSinh` AS `maKyTuyenSinh`, `h`.`soBaoDanh` AS `soBaoDanh`, `b`.`maMonThi` AS `maMonThi`, `b`.`diemSo` AS `diemSo`, `b`.`trangThai` AS `trangThai` FROM ((`baithi` `b` join `hosotuyensinh` `h` on(`h`.`maHoSo` = `b`.`maHoSo`)) join `kytuyensinh` `k` on(`k`.`maKyTuyenSinh` = `h`.`maKyTuyenSinh`)) WHERE `k`.`trangThaiCongBoDiem` = 1 AND `h`.`trangThai` <> 'Đã hủy' ;

-- --------------------------------------------------------

--
-- Cấu trúc cho view `v_ketquaxettuyencongbo`
--
DROP TABLE IF EXISTS `v_ketquaxettuyencongbo`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `v_ketquaxettuyencongbo`  AS SELECT `h`.`maThiSinh` AS `maThiSinh`, `n`.`maKyTuyenSinh` AS `maKyTuyenSinh`, `n`.`maTruong` AS `maTruong`, `n`.`thuTuNguyenVong` AS `thuTuNguyenVong`, `q`.`tongDiem` AS `tongDiem`, `q`.`ketQua` AS `ketQua`, `q`.`ngayXet` AS `ngayXet` FROM (((`ketquaxettuyen` `q` join `nguyenvong` `n` on(`n`.`maNguyenVong` = `q`.`maNguyenVong`)) join `hosotuyensinh` `h` on(`h`.`maHoSo` = `n`.`maHoSo`)) join `kytuyensinh` `k` on(`k`.`maKyTuyenSinh` = `n`.`maKyTuyenSinh`)) WHERE `k`.`trangThaiCongBoKetQua` = 1 AND `q`.`trangThai` = 'Đã công bố' ;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `baithi`
--
ALTER TABLE `baithi`
  ADD PRIMARY KEY (`maBaiThi`),
  ADD UNIQUE KEY `maHoSo` (`maHoSo`,`maMonThi`),
  ADD UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maMonThi`,`maPhach`),
  ADD KEY `maHoSo_2` (`maHoSo`,`maKyTuyenSinh`),
  ADD KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`);

--
-- Chỉ mục cho bảng `chitieutuyensinh`
--
ALTER TABLE `chitieutuyensinh`
  ADD PRIMARY KEY (`maChiTieu`),
  ADD UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maTruong`),
  ADD KEY `maTruong` (`maTruong`);

--
-- Chỉ mục cho bảng `chucvu`
--
ALTER TABLE `chucvu`
  ADD PRIMARY KEY (`maChucVu`),
  ADD UNIQUE KEY `tenChucVu` (`tenChucVu`);

--
-- Chỉ mục cho bảng `chuyenmon`
--
ALTER TABLE `chuyenmon`
  ADD PRIMARY KEY (`maChuyenMon`),
  ADD UNIQUE KEY `tenChuyenMon` (`tenChuyenMon`);

--
-- Chỉ mục cho bảng `diemchuan`
--
ALTER TABLE `diemchuan`
  ADD PRIMARY KEY (`maKyTuyenSinh`,`maTruong`,`thuTuNguyenVong`);

--
-- Chỉ mục cho bảng `diemthi`
--
ALTER TABLE `diemthi`
  ADD PRIMARY KEY (`maDiemThi`),
  ADD UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maTruong`),
  ADD UNIQUE KEY `maDiemThi` (`maDiemThi`,`maKyTuyenSinh`),
  ADD KEY `maTruong` (`maTruong`);

--
-- Chỉ mục cho bảng `donphuckhao`
--
ALTER TABLE `donphuckhao`
  ADD PRIMARY KEY (`maYeuCau`),
  ADD UNIQUE KEY `maBaiThi` (`maBaiThi`);

--
-- Chỉ mục cho bảng `donvicongtac`
--
ALTER TABLE `donvicongtac`
  ADD PRIMARY KEY (`maDonVi`);

--
-- Chỉ mục cho bảng `dotnhapexcel`
--
ALTER TABLE `dotnhapexcel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `maKyTuyenSinh` (`maKyTuyenSinh`),
  ADD KEY `maTaiKhoan` (`maTaiKhoan`);

--
-- Chỉ mục cho bảng `hoidong`
--
ALTER TABLE `hoidong`
  ADD PRIMARY KEY (`maHoiDong`),
  ADD UNIQUE KEY `maHoiDong` (`maHoiDong`,`maKyTuyenSinh`),
  ADD KEY `maKyTuyenSinh` (`maKyTuyenSinh`);

--
-- Chỉ mục cho bảng `hosotuyensinh`
--
ALTER TABLE `hosotuyensinh`
  ADD PRIMARY KEY (`maHoSo`),
  ADD UNIQUE KEY `maThiSinh` (`maThiSinh`,`maKyTuyenSinh`),
  ADD UNIQUE KEY `maHoSo` (`maHoSo`,`maKyTuyenSinh`),
  ADD UNIQUE KEY `uq_HoSoTuyenSinh_soHoSo` (`soHoSo`),
  ADD UNIQUE KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`soBaoDanh`),
  ADD KEY `maTruong` (`maTruong`),
  ADD KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`);

--
-- Chỉ mục cho bảng `ketquaphuckhao`
--
ALTER TABLE `ketquaphuckhao`
  ADD PRIMARY KEY (`maKetQuaPhucKhao`),
  ADD UNIQUE KEY `maYeuCauPhucKhao` (`maYeuCauPhucKhao`),
  ADD KEY `maNhanSu` (`maNhanSu`),
  ADD KEY `maHoiDong` (`maHoiDong`);

--
-- Chỉ mục cho bảng `ketquaxettuyen`
--
ALTER TABLE `ketquaxettuyen`
  ADD PRIMARY KEY (`maKetQua`),
  ADD UNIQUE KEY `maNguyenVong` (`maNguyenVong`),
  ADD UNIQUE KEY `hoSoTrungTuyen` (`hoSoTrungTuyen`),
  ADD KEY `maNguyenVong_2` (`maNguyenVong`,`maHoSo`);

--
-- Chỉ mục cho bảng `khanangtiepnhan`
--
ALTER TABLE `khanangtiepnhan`
  ADD PRIMARY KEY (`maKyTuyenSinh`,`maTruong`),
  ADD KEY `maTruong` (`maTruong`);

--
-- Chỉ mục cho bảng `kytuyensinh`
--
ALTER TABLE `kytuyensinh`
  ADD PRIMARY KEY (`maKyTuyenSinh`);

--
-- Chỉ mục cho bảng `lichthi`
--
ALTER TABLE `lichthi`
  ADD PRIMARY KEY (`maKyTuyenSinh`,`maMonThi`),
  ADD KEY `maMonThi` (`maMonThi`);

--
-- Chỉ mục cho bảng `loinhapexcel`
--
ALTER TABLE `loinhapexcel`
  ADD PRIMARY KEY (`id`),
  ADD KEY `maDotNhap` (`maDotNhap`);

--
-- Chỉ mục cho bảng `monthi`
--
ALTER TABLE `monthi`
  ADD PRIMARY KEY (`maMonThi`),
  ADD UNIQUE KEY `tenMonThi` (`tenMonThi`);

--
-- Chỉ mục cho bảng `nguyenvong`
--
ALTER TABLE `nguyenvong`
  ADD PRIMARY KEY (`maNguyenVong`),
  ADD UNIQUE KEY `maHoSo` (`maHoSo`,`maTruong`),
  ADD UNIQUE KEY `maHoSo_2` (`maHoSo`,`thuTuNguyenVong`),
  ADD UNIQUE KEY `maNguyenVong` (`maNguyenVong`,`maHoSo`),
  ADD KEY `maHoSo_3` (`maHoSo`,`maKyTuyenSinh`),
  ADD KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maTruong`);

--
-- Chỉ mục cho bảng `nhansu`
--
ALTER TABLE `nhansu`
  ADD PRIMARY KEY (`maNhanSu`),
  ADD UNIQUE KEY `CCCD` (`CCCD`),
  ADD KEY `maDonVi` (`maDonVi`),
  ADD KEY `maChucVu` (`maChucVu`),
  ADD KEY `maChuyenMon` (`maChuyenMon`);

--
-- Chỉ mục cho bảng `nhansukytuyensinh`
--
ALTER TABLE `nhansukytuyensinh`
  ADD PRIMARY KEY (`maKyTuyenSinh`,`maNhanSu`),
  ADD KEY `maNhanSu` (`maNhanSu`);

--
-- Chỉ mục cho bảng `nhatkyhethong`
--
ALTER TABLE `nhatkyhethong`
  ADD PRIMARY KEY (`id`),
  ADD KEY `maTaiKhoan` (`maTaiKhoan`),
  ADD KEY `tenBang` (`tenBang`,`maBanGhi`);

--
-- Chỉ mục cho bảng `phamvicham`
--
ALTER TABLE `phamvicham`
  ADD PRIMARY KEY (`maPhanCong`,`maBaiThi`),
  ADD KEY `maBaiThi` (`maBaiThi`);

--
-- Chỉ mục cho bảng `phancong`
--
ALTER TABLE `phancong`
  ADD PRIMARY KEY (`maPhanCong`),
  ADD KEY `maHoiDong` (`maHoiDong`,`maKyTuyenSinh`),
  ADD KEY `maKyTuyenSinh` (`maKyTuyenSinh`,`maMonThi`),
  ADD KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`),
  ADD KEY `maDiemThi` (`maDiemThi`,`maKyTuyenSinh`),
  ADD KEY `maNhanSu` (`maNhanSu`,`maKyTuyenSinh`,`maMonThi`);

--
-- Chỉ mục cho bảng `phancongphuckhao`
--
ALTER TABLE `phancongphuckhao`
  ADD PRIMARY KEY (`maYeuCau`,`viTri`),
  ADD UNIQUE KEY `maYeuCau` (`maYeuCau`,`maNhanSu`),
  ADD KEY `maNhanSu` (`maNhanSu`),
  ADD KEY `maPhanCong` (`maPhanCong`);

--
-- Chỉ mục cho bảng `phongthi`
--
ALTER TABLE `phongthi`
  ADD PRIMARY KEY (`maPhongThi`),
  ADD UNIQUE KEY `maDiemThi` (`maDiemThi`,`tenPhongThi`),
  ADD UNIQUE KEY `maPhongThi` (`maPhongThi`,`maKyTuyenSinh`),
  ADD KEY `maDiemThi_2` (`maDiemThi`,`maKyTuyenSinh`);

--
-- Chỉ mục cho bảng `quyentruycap`
--
ALTER TABLE `quyentruycap`
  ADD PRIMARY KEY (`maQuyen`);

--
-- Chỉ mục cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD PRIMARY KEY (`maTaiKhoan`),
  ADD UNIQUE KEY `tenDangNhap` (`tenDangNhap`),
  ADD UNIQUE KEY `uq_TaiKhoan_soTaiKhoan` (`soTaiKhoan`),
  ADD UNIQUE KEY `maNhanSu` (`maNhanSu`),
  ADD UNIQUE KEY `maThiSinh` (`maThiSinh`),
  ADD UNIQUE KEY `uq_TaiKhoan_tenDangNhapCu` (`tenDangNhapCu`),
  ADD KEY `maVaiTro` (`maVaiTro`),
  ADD KEY `maTruong` (`maTruong`);

--
-- Chỉ mục cho bảng `taikhoanquyen`
--
ALTER TABLE `taikhoanquyen`
  ADD PRIMARY KEY (`maTaiKhoan`,`maQuyen`),
  ADD KEY `maQuyen` (`maQuyen`);

--
-- Chỉ mục cho bảng `thisinh`
--
ALTER TABLE `thisinh`
  ADD PRIMARY KEY (`maThiSinh`),
  ADD UNIQUE KEY `uq_ThiSinh_soThiSinh` (`soThiSinh`),
  ADD UNIQUE KEY `CCCD` (`CCCD`);

--
-- Chỉ mục cho bảng `truongthcs`
--
ALTER TABLE `truongthcs`
  ADD PRIMARY KEY (`maTruong`);

--
-- Chỉ mục cho bảng `truongthpt`
--
ALTER TABLE `truongthpt`
  ADD PRIMARY KEY (`maTruong`);

--
-- Chỉ mục cho bảng `vaitro`
--
ALTER TABLE `vaitro`
  ADD PRIMARY KEY (`maVaiTro`),
  ADD UNIQUE KEY `tenVaiTro` (`tenVaiTro`);

--
-- Chỉ mục cho bảng `vaitroquyen`
--
ALTER TABLE `vaitroquyen`
  ADD PRIMARY KEY (`maVaiTro`,`maQuyen`),
  ADD KEY `maQuyen` (`maQuyen`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `dotnhapexcel`
--
ALTER TABLE `dotnhapexcel`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `hosotuyensinh`
--
ALTER TABLE `hosotuyensinh`
  MODIFY `soHoSo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT cho bảng `loinhapexcel`
--
ALTER TABLE `loinhapexcel`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nhatkyhethong`
--
ALTER TABLE `nhatkyhethong`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=193;

--
-- AUTO_INCREMENT cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `soTaiKhoan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `thisinh`
--
ALTER TABLE `thisinh`
  MODIFY `soThiSinh` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `baithi`
--
ALTER TABLE `baithi`
  ADD CONSTRAINT `baithi_ibfk_1` FOREIGN KEY (`maHoSo`,`maKyTuyenSinh`) REFERENCES `hosotuyensinh` (`maHoSo`, `maKyTuyenSinh`),
  ADD CONSTRAINT `baithi_ibfk_2` FOREIGN KEY (`maKyTuyenSinh`,`maMonThi`) REFERENCES `lichthi` (`maKyTuyenSinh`, `maMonThi`),
  ADD CONSTRAINT `baithi_ibfk_3` FOREIGN KEY (`maPhongThi`,`maKyTuyenSinh`) REFERENCES `phongthi` (`maPhongThi`, `maKyTuyenSinh`);

--
-- Các ràng buộc cho bảng `chitieutuyensinh`
--
ALTER TABLE `chitieutuyensinh`
  ADD CONSTRAINT `chitieutuyensinh_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  ADD CONSTRAINT `chitieutuyensinh_ibfk_2` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`);

--
-- Các ràng buộc cho bảng `diemchuan`
--
ALTER TABLE `diemchuan`
  ADD CONSTRAINT `diemchuan_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`,`maTruong`) REFERENCES `chitieutuyensinh` (`maKyTuyenSinh`, `maTruong`);

--
-- Các ràng buộc cho bảng `diemthi`
--
ALTER TABLE `diemthi`
  ADD CONSTRAINT `diemthi_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  ADD CONSTRAINT `diemthi_ibfk_2` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`);

--
-- Các ràng buộc cho bảng `donphuckhao`
--
ALTER TABLE `donphuckhao`
  ADD CONSTRAINT `donphuckhao_ibfk_1` FOREIGN KEY (`maBaiThi`) REFERENCES `baithi` (`maBaiThi`);

--
-- Các ràng buộc cho bảng `dotnhapexcel`
--
ALTER TABLE `dotnhapexcel`
  ADD CONSTRAINT `dotnhapexcel_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  ADD CONSTRAINT `dotnhapexcel_ibfk_2` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`);

--
-- Các ràng buộc cho bảng `hoidong`
--
ALTER TABLE `hoidong`
  ADD CONSTRAINT `hoidong_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`);

--
-- Các ràng buộc cho bảng `hosotuyensinh`
--
ALTER TABLE `hosotuyensinh`
  ADD CONSTRAINT `hosotuyensinh_ibfk_1` FOREIGN KEY (`maThiSinh`) REFERENCES `thisinh` (`maThiSinh`),
  ADD CONSTRAINT `hosotuyensinh_ibfk_2` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  ADD CONSTRAINT `hosotuyensinh_ibfk_3` FOREIGN KEY (`maTruong`) REFERENCES `truongthcs` (`maTruong`),
  ADD CONSTRAINT `hosotuyensinh_ibfk_4` FOREIGN KEY (`maPhongThi`,`maKyTuyenSinh`) REFERENCES `phongthi` (`maPhongThi`, `maKyTuyenSinh`);

--
-- Các ràng buộc cho bảng `ketquaphuckhao`
--
ALTER TABLE `ketquaphuckhao`
  ADD CONSTRAINT `ketquaphuckhao_ibfk_1` FOREIGN KEY (`maYeuCauPhucKhao`) REFERENCES `donphuckhao` (`maYeuCau`),
  ADD CONSTRAINT `ketquaphuckhao_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  ADD CONSTRAINT `ketquaphuckhao_ibfk_3` FOREIGN KEY (`maHoiDong`) REFERENCES `hoidong` (`maHoiDong`);

--
-- Các ràng buộc cho bảng `ketquaxettuyen`
--
ALTER TABLE `ketquaxettuyen`
  ADD CONSTRAINT `ketquaxettuyen_ibfk_1` FOREIGN KEY (`maNguyenVong`,`maHoSo`) REFERENCES `nguyenvong` (`maNguyenVong`, `maHoSo`);

--
-- Các ràng buộc cho bảng `khanangtiepnhan`
--
ALTER TABLE `khanangtiepnhan`
  ADD CONSTRAINT `khanangtiepnhan_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  ADD CONSTRAINT `khanangtiepnhan_ibfk_2` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`);

--
-- Các ràng buộc cho bảng `lichthi`
--
ALTER TABLE `lichthi`
  ADD CONSTRAINT `lichthi_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`),
  ADD CONSTRAINT `lichthi_ibfk_2` FOREIGN KEY (`maMonThi`) REFERENCES `monthi` (`maMonThi`);

--
-- Các ràng buộc cho bảng `loinhapexcel`
--
ALTER TABLE `loinhapexcel`
  ADD CONSTRAINT `loinhapexcel_ibfk_1` FOREIGN KEY (`maDotNhap`) REFERENCES `dotnhapexcel` (`id`);

--
-- Các ràng buộc cho bảng `nguyenvong`
--
ALTER TABLE `nguyenvong`
  ADD CONSTRAINT `nguyenvong_ibfk_1` FOREIGN KEY (`maHoSo`,`maKyTuyenSinh`) REFERENCES `hosotuyensinh` (`maHoSo`, `maKyTuyenSinh`),
  ADD CONSTRAINT `nguyenvong_ibfk_2` FOREIGN KEY (`maKyTuyenSinh`,`maTruong`) REFERENCES `chitieutuyensinh` (`maKyTuyenSinh`, `maTruong`);

--
-- Các ràng buộc cho bảng `nhansu`
--
ALTER TABLE `nhansu`
  ADD CONSTRAINT `nhansu_ibfk_1` FOREIGN KEY (`maDonVi`) REFERENCES `donvicongtac` (`maDonVi`),
  ADD CONSTRAINT `nhansu_ibfk_2` FOREIGN KEY (`maChucVu`) REFERENCES `chucvu` (`maChucVu`),
  ADD CONSTRAINT `nhansu_ibfk_3` FOREIGN KEY (`maChuyenMon`) REFERENCES `chuyenmon` (`maChuyenMon`);

--
-- Các ràng buộc cho bảng `nhansukytuyensinh`
--
ALTER TABLE `nhansukytuyensinh`
  ADD CONSTRAINT `nhansukytuyensinh_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`) ON DELETE CASCADE,
  ADD CONSTRAINT `nhansukytuyensinh_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`);

--
-- Các ràng buộc cho bảng `nhatkyhethong`
--
ALTER TABLE `nhatkyhethong`
  ADD CONSTRAINT `nhatkyhethong_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`);

--
-- Các ràng buộc cho bảng `phamvicham`
--
ALTER TABLE `phamvicham`
  ADD CONSTRAINT `phamvicham_ibfk_1` FOREIGN KEY (`maPhanCong`) REFERENCES `phancong` (`maPhanCong`),
  ADD CONSTRAINT `phamvicham_ibfk_2` FOREIGN KEY (`maBaiThi`) REFERENCES `baithi` (`maBaiThi`);

--
-- Các ràng buộc cho bảng `phancong`
--
ALTER TABLE `phancong`
  ADD CONSTRAINT `phancong_ibfk_1` FOREIGN KEY (`maHoiDong`,`maKyTuyenSinh`) REFERENCES `hoidong` (`maHoiDong`, `maKyTuyenSinh`),
  ADD CONSTRAINT `phancong_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  ADD CONSTRAINT `phancong_ibfk_3` FOREIGN KEY (`maKyTuyenSinh`,`maMonThi`) REFERENCES `lichthi` (`maKyTuyenSinh`, `maMonThi`),
  ADD CONSTRAINT `phancong_ibfk_4` FOREIGN KEY (`maPhongThi`,`maKyTuyenSinh`) REFERENCES `phongthi` (`maPhongThi`, `maKyTuyenSinh`),
  ADD CONSTRAINT `phancong_ibfk_5` FOREIGN KEY (`maDiemThi`,`maKyTuyenSinh`) REFERENCES `diemthi` (`maDiemThi`, `maKyTuyenSinh`);

--
-- Các ràng buộc cho bảng `phancongphuckhao`
--
ALTER TABLE `phancongphuckhao`
  ADD CONSTRAINT `phancongphuckhao_ibfk_1` FOREIGN KEY (`maYeuCau`) REFERENCES `donphuckhao` (`maYeuCau`),
  ADD CONSTRAINT `phancongphuckhao_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  ADD CONSTRAINT `phancongphuckhao_ibfk_3` FOREIGN KEY (`maPhanCong`) REFERENCES `phancong` (`maPhanCong`);

--
-- Các ràng buộc cho bảng `phongthi`
--
ALTER TABLE `phongthi`
  ADD CONSTRAINT `phongthi_ibfk_1` FOREIGN KEY (`maDiemThi`,`maKyTuyenSinh`) REFERENCES `diemthi` (`maDiemThi`, `maKyTuyenSinh`);

--
-- Các ràng buộc cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  ADD CONSTRAINT `taikhoan_ibfk_1` FOREIGN KEY (`maVaiTro`) REFERENCES `vaitro` (`maVaiTro`),
  ADD CONSTRAINT `taikhoan_ibfk_2` FOREIGN KEY (`maNhanSu`) REFERENCES `nhansu` (`maNhanSu`),
  ADD CONSTRAINT `taikhoan_ibfk_3` FOREIGN KEY (`maThiSinh`) REFERENCES `thisinh` (`maThiSinh`),
  ADD CONSTRAINT `taikhoan_ibfk_4` FOREIGN KEY (`maTruong`) REFERENCES `truongthpt` (`maTruong`);

--
-- Các ràng buộc cho bảng `taikhoanquyen`
--
ALTER TABLE `taikhoanquyen`
  ADD CONSTRAINT `taikhoanquyen_ibfk_1` FOREIGN KEY (`maTaiKhoan`) REFERENCES `taikhoan` (`maTaiKhoan`),
  ADD CONSTRAINT `taikhoanquyen_ibfk_2` FOREIGN KEY (`maQuyen`) REFERENCES `quyentruycap` (`maQuyen`);

--
-- Các ràng buộc cho bảng `vaitroquyen`
--
ALTER TABLE `vaitroquyen`
  ADD CONSTRAINT `vaitroquyen_ibfk_1` FOREIGN KEY (`maVaiTro`) REFERENCES `vaitro` (`maVaiTro`),
  ADD CONSTRAINT `vaitroquyen_ibfk_2` FOREIGN KEY (`maQuyen`) REFERENCES `quyentruycap` (`maQuyen`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
