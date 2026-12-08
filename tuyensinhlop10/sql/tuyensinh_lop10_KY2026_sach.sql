-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: localhost
-- Thời gian đã tạo: Th12 08, 2026 lúc 10:42 AM
-- Phiên bản máy phục vụ: 10.4.28-MariaDB
-- Phiên bản PHP: 8.2.4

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `baithi`
--

INSERT INTO `baithi` (`maBaiThi`, `maHoSo`, `maKyTuyenSinh`, `maMonThi`, `maPhongThi`, `ngayThi`, `maPhach`, `diemSo`, `trangThai`) VALUES
('BT001', 'HS021', 'KY2024', 'TOAN', 'PT001', '2024-06-06', '101001', 9.25, 'Đã chấm'),
('BT002', 'HS021', 'KY2024', 'VAN', 'PT001', '2024-06-06', '101001', 8.25, 'Đã chấm'),
('BT003', 'HS021', 'KY2024', 'ANH', 'PT001', '2024-06-07', '101001', 8.50, 'Đã chấm'),
('BT004', 'HS022', 'KY2024', 'TOAN', 'PT002', '2024-06-06', '101002', 6.25, 'Đã chấm'),
('BT005', 'HS022', 'KY2024', 'VAN', 'PT002', '2024-06-06', '101002', 7.25, 'Đã chấm'),
('BT006', 'HS022', 'KY2024', 'ANH', 'PT002', '2024-06-07', '101002', 6.75, 'Đã chấm'),
('BT007', 'HS023', 'KY2024', 'TOAN', 'PT001', '2024-06-06', '101003', 5.25, 'Đã chấm'),
('BT008', 'HS023', 'KY2024', 'VAN', 'PT001', '2024-06-06', '101003', 6.50, 'Đã chấm'),
('BT009', 'HS023', 'KY2024', 'ANH', 'PT001', '2024-06-07', '101003', 6.00, 'Đã chấm'),
('BT010', 'HS024', 'KY2024', 'TOAN', 'PT002', '2024-06-06', '101004', 4.50, 'Đã chấm'),
('BT011', 'HS024', 'KY2024', 'VAN', 'PT002', '2024-06-06', '101004', 5.75, 'Đã chấm'),
('BT012', 'HS024', 'KY2024', 'ANH', 'PT002', '2024-06-07', '101004', 5.25, 'Đã chấm'),
('BT013', 'HS025', 'KY2024', 'TOAN', 'PT001', '2024-06-06', '101005', 7.75, 'Đã chấm'),
('BT014', 'HS025', 'KY2024', 'VAN', 'PT001', '2024-06-06', '101005', 7.25, 'Đã chấm'),
('BT015', 'HS025', 'KY2024', 'ANH', 'PT001', '2024-06-07', '101005', 8.00, 'Đã chấm'),
('BT016', 'HS026', 'KY2024', 'TOAN', 'PT002', '2024-06-06', '101006', 8.00, 'Đã chấm'),
('BT017', 'HS026', 'KY2024', 'VAN', 'PT002', '2024-06-06', '101006', 7.75, 'Đã chấm'),
('BT018', 'HS026', 'KY2024', 'ANH', 'PT002', '2024-06-07', '101006', 7.50, 'Đã chấm'),
('BT019', 'HS027', 'KY2024', 'TOAN', 'PT001', '2024-06-06', '101007', 6.50, 'Đã chấm'),
('BT020', 'HS027', 'KY2024', 'VAN', 'PT001', '2024-06-06', '101007', 6.25, 'Đã chấm'),
('BT021', 'HS027', 'KY2024', 'ANH', 'PT001', '2024-06-07', '101007', 6.75, 'Đã chấm'),
('BT022', 'HS028', 'KY2024', 'TOAN', 'PT002', '2024-06-06', '101008', 7.25, 'Đã chấm'),
('BT023', 'HS028', 'KY2024', 'VAN', 'PT002', '2024-06-06', '101008', 8.00, 'Đã chấm'),
('BT024', 'HS028', 'KY2024', 'ANH', 'PT002', '2024-06-07', '101008', 7.50, 'Đã chấm'),
('BT025', 'HS029', 'KY2024', 'TOAN', 'PT001', '2024-06-06', '101009', 8.75, 'Đã chấm'),
('BT026', 'HS029', 'KY2024', 'VAN', 'PT001', '2024-06-06', '101009', 8.25, 'Đã chấm'),
('BT027', 'HS029', 'KY2024', 'ANH', 'PT001', '2024-06-07', '101009', 8.50, 'Đã chấm'),
('BT028', 'HS030', 'KY2024', 'TOAN', 'PT002', '2024-06-06', '101010', 6.25, 'Đã chấm'),
('BT029', 'HS030', 'KY2024', 'VAN', 'PT002', '2024-06-06', '101010', 7.25, 'Đã chấm'),
('BT030', 'HS030', 'KY2024', 'ANH', 'PT002', '2024-06-07', '101010', 6.75, 'Đã chấm'),
('BT031', 'HS031', 'KY2024', 'TOAN', 'PT001', '2024-06-06', NULL, NULL, 'Vắng thi'),
('BT032', 'HS031', 'KY2024', 'VAN', 'PT001', '2024-06-06', NULL, NULL, 'Vắng thi'),
('BT033', 'HS031', 'KY2024', 'ANH', 'PT001', '2024-06-07', NULL, NULL, 'Vắng thi'),
('BT034', 'HS033', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102001', 6.75, 'Đã chấm'),
('BT035', 'HS033', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102001', 7.25, 'Đã chấm'),
('BT036', 'HS033', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102001', 6.75, 'Đã chấm'),
('BT037', 'HS034', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102002', 5.25, 'Đã chấm'),
('BT038', 'HS034', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102002', 6.50, 'Đã chấm'),
('BT039', 'HS034', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102002', 6.00, 'Đã chấm'),
('BT040', 'HS035', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102003', 4.50, 'Đã chấm'),
('BT041', 'HS035', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102003', 5.75, 'Đã chấm'),
('BT042', 'HS035', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102003', 5.25, 'Đã chấm'),
('BT043', 'HS036', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102004', 7.75, 'Đã chấm'),
('BT044', 'HS036', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102004', 7.25, 'Đã chấm'),
('BT045', 'HS036', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102004', 8.00, 'Đã chấm'),
('BT046', 'HS037', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102005', 8.00, 'Đã chấm'),
('BT047', 'HS037', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102005', 7.75, 'Đã chấm'),
('BT048', 'HS037', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102005', 7.50, 'Đã chấm'),
('BT049', 'HS038', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102006', 6.50, 'Đã chấm'),
('BT050', 'HS038', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102006', 6.25, 'Đã chấm'),
('BT051', 'HS038', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102006', 6.75, 'Đã chấm'),
('BT052', 'HS039', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102007', 7.25, 'Đã chấm'),
('BT053', 'HS039', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102007', 8.00, 'Đã chấm'),
('BT054', 'HS039', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102007', 7.50, 'Đã chấm'),
('BT055', 'HS040', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102008', 8.75, 'Đã chấm'),
('BT056', 'HS040', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102008', 8.25, 'Đã chấm'),
('BT057', 'HS040', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102008', 8.50, 'Đã chấm'),
('BT058', 'HS041', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102009', 6.25, 'Đã chấm'),
('BT059', 'HS041', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102009', 7.25, 'Đã chấm'),
('BT060', 'HS041', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102009', 6.75, 'Đã chấm'),
('BT061', 'HS042', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102010', 5.25, 'Đã chấm'),
('BT062', 'HS042', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102010', 6.50, 'Đã chấm'),
('BT063', 'HS042', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102010', 6.00, 'Đã chấm'),
('BT064', 'HS043', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102011', 4.50, 'Đã chấm'),
('BT065', 'HS043', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102011', 5.75, 'Đã chấm'),
('BT066', 'HS043', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102011', 5.25, 'Đã chấm'),
('BT067', 'HS044', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102012', 7.75, 'Đã chấm'),
('BT068', 'HS044', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102012', 7.25, 'Đã chấm'),
('BT069', 'HS044', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102012', 8.00, 'Đã chấm'),
('BT070', 'HS045', 'KY2025', 'TOAN', 'PT003', '2025-06-06', '102013', 8.00, 'Đã chấm'),
('BT071', 'HS045', 'KY2025', 'VAN', 'PT003', '2025-06-06', '102013', 7.75, 'Đã chấm'),
('BT072', 'HS045', 'KY2025', 'ANH', 'PT003', '2025-06-07', '102013', 7.50, 'Đã chấm'),
('BT073', 'HS046', 'KY2025', 'TOAN', 'PT004', '2025-06-06', '102014', 6.50, 'Đã chấm'),
('BT074', 'HS046', 'KY2025', 'VAN', 'PT004', '2025-06-06', '102014', 6.25, 'Đã chấm'),
('BT075', 'HS046', 'KY2025', 'ANH', 'PT004', '2025-06-07', '102014', 6.75, 'Đã chấm'),
('BT076', 'HS047', 'KY2025', 'TOAN', 'PT003', '2025-06-06', NULL, NULL, 'Vắng thi'),
('BT077', 'HS047', 'KY2025', 'VAN', 'PT003', '2025-06-06', NULL, NULL, 'Vắng thi'),
('BT078', 'HS047', 'KY2025', 'ANH', 'PT003', '2025-06-07', NULL, NULL, 'Vắng thi'),
('BT274', 'HS169', 'KY2024', 'TOAN', 'PT001', '2024-06-06', 'P15D0BB3442D4698D', 8.25, 'Đã chấm'),
('BT275', 'HS169', 'KY2024', 'VAN', 'PT001', '2024-06-06', 'P342C5CEDDA92FA04', 7.50, 'Đã chấm'),
('BT276', 'HS169', 'KY2024', 'ANH', 'PT001', '2024-06-07', 'PDAAF2E43117A895E', 8.00, 'Đã chấm'),
('BT277', 'HS170', 'KY2024', 'TOAN', 'PT002', '2024-06-06', 'P09EA3650F863A769', 6.75, 'Đã chấm'),
('BT278', 'HS170', 'KY2024', 'VAN', 'PT002', '2024-06-06', 'P97B632AD132A2443', 6.25, 'Đã chấm'),
('BT279', 'HS170', 'KY2024', 'ANH', 'PT002', '2024-06-07', 'PA970E4BE42D2C6F5', 7.50, 'Đã chấm'),
('BT280', 'HS171', 'KY2024', 'TOAN', 'PT001', '2024-06-06', 'PAA39E0974B68B5BA', 6.25, 'Đã chấm'),
('BT281', 'HS171', 'KY2024', 'VAN', 'PT001', '2024-06-06', 'P3FC2918E57C7217E', 5.50, 'Đã chấm'),
('BT282', 'HS171', 'KY2024', 'ANH', 'PT001', '2024-06-07', 'P7CA46611989E7E16', 5.25, 'Đã chấm'),
('BT283', 'HS172', 'KY2024', 'TOAN', 'PT002', '2024-06-06', 'PE8A513F525A576ED', 7.25, 'Đã chấm'),
('BT284', 'HS172', 'KY2024', 'VAN', 'PT002', '2024-06-06', 'P569DCC2644DE476C', 7.25, 'Đã chấm'),
('BT285', 'HS172', 'KY2024', 'ANH', 'PT002', '2024-06-07', 'P1D9F62BF32AA4F19', 6.00, 'Đã chấm'),
('BT286', 'HS173', 'KY2024', 'TOAN', 'PT001', '2024-06-06', 'PC33ED62172D66A1F', 5.50, 'Đã chấm'),
('BT287', 'HS173', 'KY2024', 'VAN', 'PT001', '2024-06-06', 'PA2F6E73070CD9296', 5.75, 'Đã chấm'),
('BT288', 'HS173', 'KY2024', 'ANH', 'PT001', '2024-06-07', 'PCAD4FAA59D49E387', 5.75, 'Đã chấm'),
('BT289', 'HS174', 'KY2024', 'TOAN', 'PT002', '2024-06-06', NULL, NULL, 'Vắng thi'),
('BT290', 'HS174', 'KY2024', 'VAN', 'PT002', '2024-06-06', NULL, NULL, 'Vắng thi'),
('BT291', 'HS174', 'KY2024', 'ANH', 'PT002', '2024-06-07', NULL, NULL, 'Vắng thi'),
('BT292', 'HS176', 'KY2025', 'TOAN', 'PT003', '2025-06-06', 'P112D14FFECE75E85', 8.25, 'Đã chấm'),
('BT293', 'HS176', 'KY2025', 'VAN', 'PT003', '2025-06-06', 'PE3CB60BD4D5E4C87', 7.50, 'Đã chấm'),
('BT294', 'HS176', 'KY2025', 'ANH', 'PT003', '2025-06-07', 'PAD74FCA2B9952DD1', 8.00, 'Đã chấm'),
('BT295', 'HS177', 'KY2025', 'TOAN', 'PT004', '2025-06-06', 'P6A0A22BC5FF57BE3', 6.75, 'Đã chấm'),
('BT296', 'HS177', 'KY2025', 'VAN', 'PT004', '2025-06-06', 'PD1FDBDD30DB6639C', 6.25, 'Đã chấm'),
('BT297', 'HS177', 'KY2025', 'ANH', 'PT004', '2025-06-07', 'P05E3BB25F808CA82', 7.50, 'Đã chấm'),
('BT298', 'HS178', 'KY2025', 'TOAN', 'PT003', '2025-06-06', 'P5ED158276ACAB44B', 6.25, 'Đã chấm'),
('BT299', 'HS178', 'KY2025', 'VAN', 'PT003', '2025-06-06', 'PECEE0A8B6764322E', 5.50, 'Đã chấm'),
('BT300', 'HS178', 'KY2025', 'ANH', 'PT003', '2025-06-07', 'P779022AFB8C9FFEC', 5.25, 'Đã chấm'),
('BT301', 'HS179', 'KY2025', 'TOAN', 'PT004', '2025-06-06', 'P35437EC5F05D3A6D', 7.25, 'Đã chấm'),
('BT302', 'HS179', 'KY2025', 'VAN', 'PT004', '2025-06-06', 'PC4165FB33712A285', 7.25, 'Đã chấm'),
('BT303', 'HS179', 'KY2025', 'ANH', 'PT004', '2025-06-07', 'PDFD7BA91C01E9531', 6.00, 'Đã chấm'),
('BT304', 'HS180', 'KY2025', 'TOAN', 'PT003', '2025-06-06', 'PEDD6A43A2BC5FB4E', 5.50, 'Đã chấm'),
('BT305', 'HS180', 'KY2025', 'VAN', 'PT003', '2025-06-06', 'P2E102D24D692005D', 5.75, 'Đã chấm'),
('BT306', 'HS180', 'KY2025', 'ANH', 'PT003', '2025-06-07', 'P2A044D664099CDAA', 5.75, 'Đã chấm'),
('BT307', 'HS181', 'KY2025', 'TOAN', 'PT004', '2025-06-06', NULL, NULL, 'Vắng thi'),
('BT308', 'HS181', 'KY2025', 'VAN', 'PT004', '2025-06-06', NULL, NULL, 'Vắng thi'),
('BT309', 'HS181', 'KY2025', 'ANH', 'PT004', '2025-06-07', NULL, NULL, 'Vắng thi');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitieutuyensinh`
--

INSERT INTO `chitieutuyensinh` (`maChiTieu`, `maKyTuyenSinh`, `maTruong`, `soLuongChiTieu`, `khaNangTiepNhan`, `trangThai`) VALUES
('CT001', 'KY2024', 'THPT011', 240, 260, 'Đang áp dụng'),
('CT002', 'KY2024', 'THPT012', 205, 230, 'Đang áp dụng'),
('CT003', 'KY2024', 'THPT013', 180, 210, 'Đang áp dụng'),
('CT004', 'KY2025', 'THPT011', 240, 260, 'Đang áp dụng'),
('CT005', 'KY2025', 'THPT012', 205, 230, 'Đang áp dụng'),
('CT006', 'KY2025', 'THPT013', 180, 210, 'Đang áp dụng'),
('CT016', 'KY2027', 'THPT011', 240, 260, 'Đang áp dụng'),
('CT017', 'KY2027', 'THPT012', 205, 230, 'Đang áp dụng'),
('CT018', 'KY2027', 'THPT013', 180, 210, 'Đang áp dụng'),
('CT020', 'KY2027', 'THPT014', 270, 315, 'Đang áp dụng'),
('CT021', 'KY2024', 'THPT014', 185, 200, 'Đang áp dụng'),
('CT022', 'KY2024', 'THPT01', 165, 180, 'Đang áp dụng'),
('CT023', 'KY2025', 'THPT014', 185, 200, 'Đang áp dụng'),
('CT024', 'KY2025', 'THPT01', 165, 180, 'Đang áp dụng');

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
('CV003', 'Phó trưởng hội đồng', 'Điều phối công việc tại điểm thi hoặc hội đồng.'),
('CV004', 'Thư ký hội đồng', 'Tổng hợp biên bản và danh sách theo kỳ.'),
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
('CM005', 'Khảo thí và tuyển sinh', 'Điều phối kỳ thi và hồ sơ tuyển sinh.'),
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

--
-- Đang đổ dữ liệu cho bảng `diemchuan`
--

INSERT INTO `diemchuan` (`maKyTuyenSinh`, `maTruong`, `thuTuNguyenVong`, `diemChuan`) VALUES
('KY2024', 'THPT01', 1, 18.00),
('KY2024', 'THPT01', 2, 18.25),
('KY2024', 'THPT01', 3, 18.50),
('KY2024', 'THPT011', 1, 22.00),
('KY2024', 'THPT011', 2, 22.25),
('KY2024', 'THPT011', 3, 22.50),
('KY2024', 'THPT012', 1, 19.50),
('KY2024', 'THPT012', 2, 19.75),
('KY2024', 'THPT012', 3, 20.00),
('KY2024', 'THPT013', 1, 17.00),
('KY2024', 'THPT013', 2, 17.25),
('KY2024', 'THPT013', 3, 17.50),
('KY2024', 'THPT014', 1, 19.25),
('KY2024', 'THPT014', 2, 19.50),
('KY2024', 'THPT014', 3, 19.75),
('KY2025', 'THPT01', 1, 18.00),
('KY2025', 'THPT01', 2, 18.25),
('KY2025', 'THPT01', 3, 18.50),
('KY2025', 'THPT011', 1, 22.00),
('KY2025', 'THPT011', 2, 22.25),
('KY2025', 'THPT011', 3, 22.50),
('KY2025', 'THPT012', 1, 19.50),
('KY2025', 'THPT012', 2, 19.75),
('KY2025', 'THPT012', 3, 20.00),
('KY2025', 'THPT013', 1, 17.00),
('KY2025', 'THPT013', 2, 17.25),
('KY2025', 'THPT013', 3, 17.50),
('KY2025', 'THPT014', 1, 19.25),
('KY2025', 'THPT014', 2, 19.50),
('KY2025', 'THPT014', 3, 19.75);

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

--
-- Đang đổ dữ liệu cho bảng `diemthi`
--

INSERT INTO `diemthi` (`maDiemThi`, `maKyTuyenSinh`, `maTruong`, `tenDiemThi`, `diaChi`, `soPhongThi`, `trangThai`) VALUES
('DT001', 'KY2024', 'THPT011', 'THPT Minh Khánh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 2, 'Hoạt động'),
('DT002', 'KY2025', 'THPT011', 'THPT Minh Khánh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 2, 'Hoạt động'),
('DT006', 'KY2027', 'THPT011', 'THPT Minh Khánh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 2, 'Hoạt động');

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

--
-- Đang đổ dữ liệu cho bảng `donphuckhao`
--

INSERT INTO `donphuckhao` (`maYeuCau`, `maBaiThi`, `ngayYeuCau`, `lyDo`, `trangThai`, `diemLucDangKy`) VALUES
('PK001', 'BT001', '2024-06-18 10:00:00', 'Đề nghị đối chiếu điểm phần tự luận với đáp án công bố.', 'Đã hoàn thành', 8.75),
('PK002', 'BT034', '2025-06-18 10:00:00', 'Đề nghị đối chiếu điểm phần tự luận với đáp án công bố.', 'Đã hoàn thành', 6.25),
('PK014', 'BT274', '2024-06-19 09:20:00', 'Đề nghị rà soát cách cộng điểm phần tự luận.', 'Đã hoàn thành', 7.75),
('PK015', 'BT277', '2024-06-19 09:20:00', 'Đề nghị rà soát cách cộng điểm phần tự luận.', 'Đã hoàn thành', 6.75),
('PK016', 'BT280', '2024-06-19 09:20:00', 'Đề nghị rà soát cách cộng điểm phần tự luận.', 'Đã hoàn thành', 6.50),
('PK017', 'BT284', '2024-06-19 09:20:00', 'Đề nghị đối chiếu điểm câu nghị luận với phiếu chấm.', 'Đã hoàn thành', 7.00),
('PK018', 'BT288', '2024-06-19 09:20:00', 'Đề nghị kiểm tra lại điểm phần đọc hiểu.', 'Đã hoàn thành', 5.25),
('PK019', 'BT292', '2025-06-19 09:20:00', 'Đề nghị rà soát cách cộng điểm phần tự luận.', 'Đã hoàn thành', 7.75),
('PK020', 'BT295', '2025-06-19 09:20:00', 'Đề nghị rà soát cách cộng điểm phần tự luận.', 'Đã hoàn thành', 6.75),
('PK021', 'BT298', '2025-06-19 09:20:00', 'Đề nghị rà soát cách cộng điểm phần tự luận.', 'Đã hoàn thành', 6.50),
('PK022', 'BT302', '2025-06-19 09:20:00', 'Đề nghị đối chiếu điểm câu nghị luận với phiếu chấm.', 'Đã hoàn thành', 7.00),
('PK023', 'BT306', '2025-06-19 09:20:00', 'Đề nghị kiểm tra lại điểm phần đọc hiểu.', 'Đã hoàn thành', 5.25);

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
('DV002', 'Phòng Khảo thí và Tuyển sinh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '02800002001', 'dv002@tuyensinh.example'),
('DV003', 'THPT Minh Khánh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '02800002002', 'dv003@tuyensinh.example'),
('DV004', 'THPT Nam Vân', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '02800002003', 'dv004@tuyensinh.example'),
('DV005', 'THPT Phú Lâm', 'Phường Phú Lâm, TP. Hồ Chí Minh', '02800002004', 'dv005@tuyensinh.example'),
('DV006', 'THPT Tân Thới Nhất', 'Đường Phan Văn Hớn, TP. Hồ Chí Minh', NULL, NULL),
('DV01', 'Tổ khảo thí và tuyển sinh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', NULL, NULL),
('DVDEMO_BA', 'THPT Bình An', 'Phường Đông Hòa, TP. Hồ Chí Minh', NULL, NULL),
('DVDEMO_HB', 'THPT Hòa Bình', 'Phường Bình Hòa, TP. Hồ Chí Minh', NULL, NULL),
('DVDEMO_SO', 'Sở Giáo dục và Đào tạo TP. Hồ Chí Minh', 'TP. Hồ Chí Minh', NULL, NULL),
('DVDEMO_TA', 'THPT Tân An', 'Phường Phú An, TP. Hồ Chí Minh', NULL, NULL);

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

--
-- Đang đổ dữ liệu cho bảng `hoidong`
--

INSERT INTO `hoidong` (`maHoiDong`, `maKyTuyenSinh`, `tenHoiDong`, `loaiHoiDong`, `ngayThanhLap`, `trangThai`) VALUES
('HDCH001', 'KY2024', 'Hội đồng chấm thi tuyển sinh 2024', 'Chấm thi', '2024-06-07', 'Ngừng hoạt động'),
('HDCH002', 'KY2025', 'Hội đồng chấm thi tuyển sinh 2025', 'Chấm thi', '2025-06-07', 'Ngừng hoạt động'),
('HDCT001', 'KY2024', 'Hội đồng coi thi tuyển sinh 2024', 'Coi thi', '2024-06-02', 'Ngừng hoạt động'),
('HDCT002', 'KY2025', 'Hội đồng coi thi tuyển sinh 2025', 'Coi thi', '2025-06-02', 'Ngừng hoạt động'),
('HDPK001', 'KY2024', 'Hội đồng phúc khảo tuyển sinh 2024', 'Phúc khảo', '2024-06-17', 'Ngừng hoạt động'),
('HDPK002', 'KY2025', 'Hội đồng phúc khảo tuyển sinh 2025', 'Phúc khảo', '2025-06-17', 'Ngừng hoạt động'),
('HDRD001', 'KY2024', 'Hội đồng ra đề tuyển sinh 2024', 'Ra đề', '2024-04-15', 'Ngừng hoạt động'),
('HDRD002', 'KY2025', 'Hội đồng ra đề tuyển sinh 2025', 'Ra đề', '2025-04-15', 'Ngừng hoạt động'),
('HDRD006', 'KY2027', 'Hội đồng ra đề tuyển sinh 2027', 'Ra đề', '2026-12-05', 'Đang hoạt động');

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
  `trangThai` enum('Đã lập','Đã hủy') NOT NULL DEFAULT 'Đã lập',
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
('HS021', 'TS021', 'KY2024', 'THCS004', 'PT001', '240001', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 21),
('HS022', 'TS022', 'KY2024', 'THCS005', 'PT002', '240002', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 22),
('HS023', 'TS023', 'KY2024', 'THCS006', 'PT001', '240003', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 23),
('HS024', 'TS024', 'KY2024', 'THCS004', 'PT002', '240004', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 24),
('HS025', 'TS025', 'KY2024', 'THCS005', 'PT001', '240005', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 25),
('HS026', 'TS026', 'KY2024', 'THCS006', 'PT002', '240006', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Phú Lâm', 'Đã xác nhận', 0.50, 'Dự thi', 1, 26),
('HS027', 'TS027', 'KY2024', 'THCS004', 'PT001', '240007', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 27),
('HS028', 'TS028', 'KY2024', 'THCS005', 'PT002', '240008', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 28),
('HS029', 'TS029', 'KY2024', 'THCS006', 'PT001', '240009', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 29),
('HS030', 'TS030', 'KY2024', 'THCS004', 'PT002', '240010', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 30),
('HS031', 'TS031', 'KY2024', 'THCS005', 'PT001', '240011', '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 0, 31),
('HS032', 'TS032', 'KY2024', 'THCS006', NULL, NULL, '2024-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Không dự thi', 0, 32),
('HS033', 'TS033', 'KY2025', 'THCS004', 'PT003', '250001', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 33),
('HS034', 'TS034', 'KY2025', 'THCS005', 'PT004', '250002', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 34),
('HS035', 'TS035', 'KY2025', 'THCS006', 'PT003', '250003', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 35),
('HS036', 'TS036', 'KY2025', 'THCS004', 'PT004', '250004', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 36),
('HS037', 'TS037', 'KY2025', 'THCS005', 'PT003', '250005', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 37),
('HS038', 'TS038', 'KY2025', 'THCS006', 'PT004', '250006', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Phú Lâm', 'Đã xác nhận', 0.50, 'Dự thi', 1, 38),
('HS039', 'TS039', 'KY2025', 'THCS004', 'PT003', '250007', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 39),
('HS040', 'TS040', 'KY2025', 'THCS005', 'PT004', '250008', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 40),
('HS041', 'TS041', 'KY2025', 'THCS006', 'PT003', '250009', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 41),
('HS042', 'TS042', 'KY2025', 'THCS004', 'PT004', '250010', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 42),
('HS043', 'TS043', 'KY2025', 'THCS005', 'PT003', '250011', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 43),
('HS044', 'TS044', 'KY2025', 'THCS006', 'PT004', '250012', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 44),
('HS045', 'TS045', 'KY2025', 'THCS004', 'PT003', '250013', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Bình Hưng Hòa', 'Đã xác nhận', 0.50, 'Dự thi', 1, 45),
('HS046', 'TS046', 'KY2025', 'THCS005', 'PT004', '250014', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 46),
('HS047', 'TS047', 'KY2025', 'THCS006', 'PT003', '250015', '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 0, 47),
('HS048', 'TS048', 'KY2025', 'THCS004', NULL, NULL, '2025-04-15 08:15:00', 'Đã lập', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Không dự thi', 0, 48),
('HS083', 'TS083', 'KY2027', 'THCS004', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 83),
('HS084', 'TS084', 'KY2027', 'THCS005', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 84),
('HS085', 'TS085', 'KY2027', 'THCS006', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 85),
('HS086', 'TS086', 'KY2027', 'THCS004', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 86),
('HS087', 'TS087', 'KY2027', 'THCS005', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 87),
('HS088', 'TS088', 'KY2027', 'THCS006', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 88),
('HS168', 'TS168', 'KY2027', 'THCS006', NULL, NULL, '2026-12-05 08:15:00', 'Đã hủy', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 168),
('HS169', 'TS169', 'KY2024', 'THCS004', 'PT001', '249001', '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 169),
('HS170', 'TS170', 'KY2024', 'THCS005', 'PT002', '249002', '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 170),
('HS171', 'TS171', 'KY2024', 'THCS006', 'PT001', '249003', '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 1, 171),
('HS172', 'TS172', 'KY2024', 'THCS004', 'PT002', '249004', '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 172),
('HS173', 'TS173', 'KY2024', 'THCS005', 'PT001', '249005', '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 173),
('HS174', 'TS174', 'KY2024', 'THCS006', 'PT002', '249006', '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 0, 174),
('HS175', 'TS175', 'KY2024', 'THCS004', NULL, NULL, '2024-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Không dự thi', 0, 175),
('HS176', 'TS176', 'KY2025', 'THCS004', 'PT003', '259001', '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 176),
('HS177', 'TS177', 'KY2025', 'THCS005', 'PT004', '259002', '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 177),
('HS178', 'TS178', 'KY2025', 'THCS006', 'PT003', '259003', '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 1, 178),
('HS179', 'TS179', 'KY2025', 'THCS004', 'PT004', '259004', '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 179),
('HS180', 'TS180', 'KY2025', 'THCS005', 'PT003', '259005', '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 180),
('HS181', 'TS181', 'KY2025', 'THCS006', 'PT004', '259006', '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 0, 181),
('HS182', 'TS182', 'KY2025', 'THCS004', NULL, NULL, '2025-04-16 08:30:00', 'Đã lập', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Không dự thi', 0, 182);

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

--
-- Đang đổ dữ liệu cho bảng `ketquaphuckhao`
--

INSERT INTO `ketquaphuckhao` (`maKetQuaPhucKhao`, `maYeuCauPhucKhao`, `diemTruocPhucKhao`, `diemSauPhucKhao`, `ngayCapNhat`, `trangThai`, `maNhanSu`, `maHoiDong`) VALUES
('KPK002', 'PK014', 7.75, 8.25, '2024-06-21 15:30:00', 'Đã công bố', 'NSPK1', 'HDPK001'),
('KPK003', 'PK015', 6.75, 6.75, '2024-06-21 15:30:00', 'Đã công bố', 'NSPK1', 'HDPK001'),
('KPK004', 'PK016', 6.50, 6.25, '2024-06-21 15:30:00', 'Đã công bố', 'NSPK1', 'HDPK001'),
('KPK005', 'PK017', 7.00, 7.25, '2024-06-21 15:30:00', 'Đã công bố', 'NS028', 'HDPK001'),
('KPK006', 'PK018', 5.25, 5.75, '2024-06-21 15:30:00', 'Đã công bố', 'NS030', 'HDPK001'),
('KPK007', 'PK019', 7.75, 8.25, '2025-06-21 15:30:00', 'Đã công bố', 'NSPK1', 'HDPK002'),
('KPK008', 'PK020', 6.75, 6.75, '2025-06-21 15:30:00', 'Đã công bố', 'NSPK1', 'HDPK002'),
('KPK009', 'PK021', 6.50, 6.25, '2025-06-21 15:30:00', 'Đã công bố', 'NSPK1', 'HDPK002'),
('KPK010', 'PK022', 7.00, 7.25, '2025-06-21 15:30:00', 'Đã công bố', 'NS028', 'HDPK002'),
('KPK011', 'PK023', 5.25, 5.75, '2025-06-21 15:30:00', 'Đã công bố', 'NS030', 'HDPK002'),
('KQPK001', 'PK001', 8.75, 9.25, '2024-06-23 15:30:00', 'Đã công bố', 'NS010', 'HDPK001'),
('KQPK002', 'PK002', 6.25, 6.75, '2025-06-23 15:30:00', 'Đã công bố', 'NS010', 'HDPK002');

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

--
-- Đang đổ dữ liệu cho bảng `ketquaxettuyen`
--

INSERT INTO `ketquaxettuyen` (`maKetQua`, `maNguyenVong`, `maHoSo`, `tongDiem`, `ketQua`, `ngayXet`, `trangThai`, `daKiemTra`) VALUES
('KQ001', 'NV001', 'HS021', 26.00, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ002', 'NV002', 'HS021', 26.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ003', 'NV003', 'HS021', 26.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ004', 'NV004', 'HS022', 20.25, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ005', 'NV005', 'HS022', 20.25, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ006', 'NV006', 'HS023', 17.75, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ007', 'NV007', 'HS023', 17.75, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ008', 'NV008', 'HS023', 17.75, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ009', 'NV009', 'HS024', 15.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ010', 'NV010', 'HS024', 15.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ011', 'NV011', 'HS025', 23.00, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ012', 'NV012', 'HS025', 23.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ013', 'NV013', 'HS025', 23.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ014', 'NV014', 'HS026', 23.75, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ015', 'NV015', 'HS026', 23.75, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ016', 'NV016', 'HS027', 19.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ017', 'NV017', 'HS027', 19.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ018', 'NV018', 'HS027', 19.50, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ019', 'NV019', 'HS028', 22.75, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ020', 'NV020', 'HS028', 22.75, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ021', 'NV021', 'HS029', 25.50, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ022', 'NV022', 'HS029', 25.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ023', 'NV023', 'HS029', 25.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ024', 'NV024', 'HS030', 20.25, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ025', 'NV025', 'HS030', 20.25, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ026', 'NV029', 'HS033', 20.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ027', 'NV030', 'HS033', 20.75, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ028', 'NV031', 'HS033', 20.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ029', 'NV032', 'HS034', 17.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ030', 'NV033', 'HS034', 17.75, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ031', 'NV034', 'HS035', 15.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ032', 'NV035', 'HS035', 15.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ033', 'NV036', 'HS035', 15.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ034', 'NV037', 'HS036', 23.00, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ035', 'NV038', 'HS036', 23.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ036', 'NV039', 'HS037', 23.25, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ037', 'NV040', 'HS037', 23.25, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ038', 'NV041', 'HS037', 23.25, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ039', 'NV042', 'HS038', 20.00, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ040', 'NV043', 'HS038', 20.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ041', 'NV044', 'HS039', 22.75, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ042', 'NV045', 'HS039', 22.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ043', 'NV046', 'HS039', 22.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ044', 'NV047', 'HS040', 25.50, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ045', 'NV048', 'HS040', 25.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ046', 'NV049', 'HS041', 20.25, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ047', 'NV050', 'HS041', 20.25, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ048', 'NV051', 'HS041', 20.25, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ049', 'NV052', 'HS042', 17.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ050', 'NV053', 'HS042', 17.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ051', 'NV054', 'HS043', 15.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ052', 'NV055', 'HS043', 15.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ053', 'NV056', 'HS043', 15.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ054', 'NV057', 'HS044', 23.00, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ055', 'NV058', 'HS044', 23.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ056', 'NV059', 'HS045', 23.75, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ057', 'NV060', 'HS045', 23.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ058', 'NV061', 'HS045', 23.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ059', 'NV062', 'HS046', 19.50, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ060', 'NV063', 'HS046', 19.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ094', 'NV295', 'HS169', 23.75, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ095', 'NV296', 'HS169', 23.75, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ096', 'NV297', 'HS169', 23.75, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ097', 'NV298', 'HS170', 20.50, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ098', 'NV299', 'HS170', 20.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ099', 'NV300', 'HS170', 20.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ100', 'NV301', 'HS171', 17.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ101', 'NV302', 'HS171', 17.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ102', 'NV303', 'HS171', 17.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ103', 'NV304', 'HS172', 20.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ104', 'NV305', 'HS172', 20.50, 'Đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ105', 'NV306', 'HS172', 20.50, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ106', 'NV307', 'HS173', 17.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ107', 'NV308', 'HS173', 17.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ108', 'NV309', 'HS173', 17.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ109', 'NV310', 'HS174', 0.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ110', 'NV311', 'HS174', 0.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQ111', 'NV312', 'HS176', 23.75, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ112', 'NV313', 'HS176', 23.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ113', 'NV314', 'HS176', 23.75, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ114', 'NV315', 'HS177', 20.50, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ115', 'NV316', 'HS177', 20.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ116', 'NV317', 'HS177', 20.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ117', 'NV318', 'HS178', 17.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ118', 'NV319', 'HS178', 17.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ119', 'NV320', 'HS178', 17.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ120', 'NV321', 'HS179', 20.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ121', 'NV322', 'HS179', 20.50, 'Đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ122', 'NV323', 'HS179', 20.50, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ123', 'NV324', 'HS180', 17.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ124', 'NV325', 'HS180', 17.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ125', 'NV326', 'HS180', 17.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ126', 'NV327', 'HS181', 0.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQ127', 'NV328', 'HS181', 0.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQD026', 'NV026', 'HS031', 0.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQD027', 'NV027', 'HS031', 0.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQD028', 'NV028', 'HS031', 0.00, 'Không đậu', '2024-06-27 09:00:00', 'Đã công bố', 1),
('KQD064', 'NV064', 'HS047', 0.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQD065', 'NV065', 'HS047', 0.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1),
('KQD066', 'NV066', 'HS047', 0.00, 'Không đậu', '2025-06-27 09:00:00', 'Đã công bố', 1);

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
('KY2024', 'THPT01', 180),
('KY2024', 'THPT011', 260),
('KY2024', 'THPT012', 230),
('KY2024', 'THPT013', 210),
('KY2024', 'THPT014', 200),
('KY2025', 'THPT01', 180),
('KY2025', 'THPT011', 260),
('KY2025', 'THPT012', 230),
('KY2025', 'THPT013', 210),
('KY2025', 'THPT014', 200),
('KY2026', 'THPT01', 500),
('KY2026', 'THPT011', 260),
('KY2026', 'THPT012', 230),
('KY2026', 'THPT013', 210),
('KY2026', 'THPT014', 315),
('KY2026', 'THPT02', 300),
('KY2026', 'THPT03', 250),
('KY2026', 'THPT04', 400),
('KY2026', 'THPT05', 100),
('KY2026', 'THPT06', 600),
('KY2026', 'THPT07', 260),
('KY2026', 'THPT08', 170),
('KY2026', 'THPT09', 147),
('KY2026', 'THPT10', 1000),
('KY2027', 'THPT011', 260),
('KY2027', 'THPT012', 230),
('KY2027', 'THPT013', 210),
('KY2027', 'THPT014', 315),
('KY2027', 'THPT02', 300);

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
  `duKienCongBoDiem` datetime DEFAULT NULL,
  `duKienCongBoKetQua` datetime DEFAULT NULL,
  `trangThai` enum('Chưa diễn ra','Đang diễn ra','Đã kết thúc') NOT NULL DEFAULT 'Chưa diễn ra'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `kytuyensinh`
--

INSERT INTO `kytuyensinh` (`maKyTuyenSinh`, `tenKyTuyenSinh`, `namTuyenSinh`, `namHoc`, `ngayBatDau`, `ngayKetThuc`, `ngayBatDauDangKy`, `ngayKetThucDangKy`, `ngayBatDauDieuChinh`, `ngayKetThucDieuChinh`, `ngayBatDauThi`, `ngayKetThucThi`, `ngayBatDauPhucKhao`, `ngayKetThucPhucKhao`, `ngayBatDauXetTuyen`, `ngayKetThucXetTuyen`, `trangThaiCongBoDiem`, `ngayCongBoDiem`, `trangThaiCongBoKetQua`, `ngayCongBoKetQua`, `duKienCongBoDiem`, `duKienCongBoKetQua`, `trangThai`) VALUES
('KY2024', 'Năm học 2024 - 2025', 2024, '2024-2025', '2024-04-15', '2024-07-05', '2024-04-15 07:00:00', '2024-05-14 17:00:00', '2024-05-17 07:00:00', '2024-05-22 17:00:00', '2024-06-06', '2024-06-07', '2024-06-18 07:00:00', '2024-06-23 17:00:00', '2024-06-27 07:00:00', '2024-07-05 17:00:00', 1, '2024-06-17 08:00:00', 1, '2024-07-05 16:00:00', NULL, NULL, 'Đã kết thúc'),
('KY2025', 'Năm học 2025 - 2026', 2025, '2025-2026', '2025-04-15', '2025-07-05', '2025-04-15 07:00:00', '2025-05-14 17:00:00', '2025-05-17 07:00:00', '2025-05-22 17:00:00', '2025-06-06', '2025-06-07', '2025-06-18 07:00:00', '2025-06-23 17:00:00', '2025-06-27 07:00:00', '2025-07-05 17:00:00', 1, '2025-06-17 08:00:00', 1, '2025-07-05 16:00:00', NULL, NULL, 'Đã kết thúc'),
('KY2026', 'Năm học 2026 - 2027', 2026, '2026-2027', '2026-10-15', '2026-12-26', '2026-10-15 07:00:00', '2026-11-05 17:00:00', '2026-11-07 07:00:00', '2026-11-11 17:00:00', '2026-11-30', '2026-12-01', '2026-12-03 07:00:00', '2026-12-15 17:00:00', '2026-12-18 07:00:00', '2026-12-25 17:00:00', 0, NULL, 0, NULL, '2026-12-02 08:00:00', '2026-12-26 08:00:00', 'Đang diễn ra'),
('KY2027', 'Năm học 2027 - 2028', 2027, '2027-2028', '2027-04-15', '2027-07-05', '2027-04-15 07:00:00', '2027-05-14 17:00:00', '2027-05-17 07:00:00', '2027-05-22 17:00:00', '2027-06-06', '2027-06-07', '2027-06-18 07:00:00', '2027-06-23 17:00:00', '2027-06-27 07:00:00', '2027-07-05 17:00:00', 0, NULL, 0, NULL, NULL, NULL, 'Chưa diễn ra');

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

--
-- Đang đổ dữ liệu cho bảng `lichthi`
--

INSERT INTO `lichthi` (`maKyTuyenSinh`, `maMonThi`, `ngayThi`, `gioBatDau`, `buoiThi`, `thoiGianLamBai`, `heSo`) VALUES
('KY2024', 'ANH', '2024-06-07', '08:00:00', 'Sáng', 90, 1.00),
('KY2024', 'TOAN', '2024-06-06', '07:45:00', 'Sáng', 120, 1.00),
('KY2024', 'VAN', '2024-06-06', '14:00:00', 'Chiều', 120, 1.00),
('KY2025', 'ANH', '2025-06-07', '08:00:00', 'Sáng', 90, 1.00),
('KY2025', 'TOAN', '2025-06-06', '07:45:00', 'Sáng', 120, 1.00),
('KY2025', 'VAN', '2025-06-06', '14:00:00', 'Chiều', 120, 1.00),
('KY2026', 'ANH', '2026-12-01', '08:00:00', 'Sáng', 90, 1.00),
('KY2026', 'TOAN', '2026-11-30', '07:45:00', 'Sáng', 120, 1.00),
('KY2026', 'VAN', '2026-11-30', '14:00:00', 'Chiều', 120, 1.00),
('KY2027', 'ANH', '2027-06-07', '08:00:00', 'Sáng', 90, 1.00),
('KY2027', 'TOAN', '2027-06-06', '07:45:00', 'Sáng', 120, 1.00),
('KY2027', 'VAN', '2027-06-06', '14:00:00', 'Chiều', 120, 1.00);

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
('NV001', 'HS021', 'KY2024', 'THPT011', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV002', 'HS021', 'KY2024', 'THPT012', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV003', 'HS021', 'KY2024', 'THPT013', 3, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV004', 'HS022', 'KY2024', 'THPT012', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV005', 'HS022', 'KY2024', 'THPT013', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV006', 'HS023', 'KY2024', 'THPT013', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV007', 'HS023', 'KY2024', 'THPT011', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV008', 'HS023', 'KY2024', 'THPT012', 3, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV009', 'HS024', 'KY2024', 'THPT011', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV010', 'HS024', 'KY2024', 'THPT012', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV011', 'HS025', 'KY2024', 'THPT012', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV012', 'HS025', 'KY2024', 'THPT013', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV013', 'HS025', 'KY2024', 'THPT011', 3, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV014', 'HS026', 'KY2024', 'THPT013', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV015', 'HS026', 'KY2024', 'THPT011', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV016', 'HS027', 'KY2024', 'THPT011', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV017', 'HS027', 'KY2024', 'THPT012', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV018', 'HS027', 'KY2024', 'THPT013', 3, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV019', 'HS028', 'KY2024', 'THPT012', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV020', 'HS028', 'KY2024', 'THPT013', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV021', 'HS029', 'KY2024', 'THPT013', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV022', 'HS029', 'KY2024', 'THPT011', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV023', 'HS029', 'KY2024', 'THPT012', 3, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV024', 'HS030', 'KY2024', 'THPT011', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV025', 'HS030', 'KY2024', 'THPT012', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV026', 'HS031', 'KY2024', 'THPT012', 1, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV027', 'HS031', 'KY2024', 'THPT013', 2, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV028', 'HS031', 'KY2024', 'THPT011', 3, '2024-04-15 09:00:00', NULL, 'Đã chốt'),
('NV029', 'HS033', 'KY2025', 'THPT011', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV030', 'HS033', 'KY2025', 'THPT012', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV031', 'HS033', 'KY2025', 'THPT013', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV032', 'HS034', 'KY2025', 'THPT012', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV033', 'HS034', 'KY2025', 'THPT013', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV034', 'HS035', 'KY2025', 'THPT013', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV035', 'HS035', 'KY2025', 'THPT011', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV036', 'HS035', 'KY2025', 'THPT012', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV037', 'HS036', 'KY2025', 'THPT011', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV038', 'HS036', 'KY2025', 'THPT012', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV039', 'HS037', 'KY2025', 'THPT012', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV040', 'HS037', 'KY2025', 'THPT013', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV041', 'HS037', 'KY2025', 'THPT011', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV042', 'HS038', 'KY2025', 'THPT013', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV043', 'HS038', 'KY2025', 'THPT011', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV044', 'HS039', 'KY2025', 'THPT011', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV045', 'HS039', 'KY2025', 'THPT012', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV046', 'HS039', 'KY2025', 'THPT013', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV047', 'HS040', 'KY2025', 'THPT012', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV048', 'HS040', 'KY2025', 'THPT013', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV049', 'HS041', 'KY2025', 'THPT013', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV050', 'HS041', 'KY2025', 'THPT011', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV051', 'HS041', 'KY2025', 'THPT012', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV052', 'HS042', 'KY2025', 'THPT011', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV053', 'HS042', 'KY2025', 'THPT012', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV054', 'HS043', 'KY2025', 'THPT012', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV055', 'HS043', 'KY2025', 'THPT013', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV056', 'HS043', 'KY2025', 'THPT011', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV057', 'HS044', 'KY2025', 'THPT013', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV058', 'HS044', 'KY2025', 'THPT011', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV059', 'HS045', 'KY2025', 'THPT011', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV060', 'HS045', 'KY2025', 'THPT012', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV061', 'HS045', 'KY2025', 'THPT013', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV062', 'HS046', 'KY2025', 'THPT012', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV063', 'HS046', 'KY2025', 'THPT013', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV064', 'HS047', 'KY2025', 'THPT013', 1, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV065', 'HS047', 'KY2025', 'THPT011', 2, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV066', 'HS047', 'KY2025', 'THPT012', 3, '2025-04-15 09:00:00', NULL, 'Đã chốt'),
('NV295', 'HS169', 'KY2024', 'THPT014', 1, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV296', 'HS169', 'KY2024', 'THPT011', 2, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV297', 'HS169', 'KY2024', 'THPT01', 3, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV298', 'HS170', 'KY2024', 'THPT01', 1, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV299', 'HS170', 'KY2024', 'THPT014', 2, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV300', 'HS170', 'KY2024', 'THPT013', 3, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV301', 'HS171', 'KY2024', 'THPT014', 1, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV302', 'HS171', 'KY2024', 'THPT01', 2, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV303', 'HS171', 'KY2024', 'THPT013', 3, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV304', 'HS172', 'KY2024', 'THPT011', 1, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV305', 'HS172', 'KY2024', 'THPT014', 2, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV306', 'HS172', 'KY2024', 'THPT01', 3, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV307', 'HS173', 'KY2024', 'THPT014', 1, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV308', 'HS173', 'KY2024', 'THPT01', 2, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV309', 'HS173', 'KY2024', 'THPT013', 3, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV310', 'HS174', 'KY2024', 'THPT014', 1, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV311', 'HS174', 'KY2024', 'THPT01', 2, '2024-04-16 08:30:00', NULL, 'Đã chốt'),
('NV312', 'HS176', 'KY2025', 'THPT014', 1, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV313', 'HS176', 'KY2025', 'THPT011', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV314', 'HS176', 'KY2025', 'THPT01', 3, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV315', 'HS177', 'KY2025', 'THPT01', 1, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV316', 'HS177', 'KY2025', 'THPT014', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV317', 'HS177', 'KY2025', 'THPT013', 3, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV318', 'HS178', 'KY2025', 'THPT014', 1, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV319', 'HS178', 'KY2025', 'THPT01', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV320', 'HS178', 'KY2025', 'THPT013', 3, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV321', 'HS179', 'KY2025', 'THPT011', 1, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV322', 'HS179', 'KY2025', 'THPT014', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV323', 'HS179', 'KY2025', 'THPT01', 3, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV324', 'HS180', 'KY2025', 'THPT014', 1, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV325', 'HS180', 'KY2025', 'THPT01', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV326', 'HS180', 'KY2025', 'THPT013', 3, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV327', 'HS181', 'KY2025', 'THPT014', 1, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NV328', 'HS181', 'KY2025', 'THPT01', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt');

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
('NS001', 'Bùi Minh Quân', '1979-02-02', 1, '999700000001', '0000002001', 'ns001@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV004', 'CM005'),
('NS002', 'Nguyễn Hà Linh', '1980-03-03', 0, '999700000002', '0000002002', 'ns002@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV003', 'CM005'),
('NS003', 'Đặng Thị Hoài An', '1981-04-04', 0, '999700000003', '0000002003', 'ns003@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV004', 'CM005'),
('NS004', 'Phạm Đức Tân', '1982-05-05', 1, '999700000004', '0000002004', 'ns004@canbo.example', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV004', 'CM005'),
('NS005', 'Vũ Thị Minh Thư', '1983-06-06', 0, '999700000005', '0000002005', 'ns005@canbo.example', 'Phường Phú Lâm, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV004', 'CM005'),
('NS006', 'Trần Quang Hiếu', '1984-07-07', 1, '999700000006', '0000002006', 'ns006@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV004', 'CM005'),
('NS007', 'Lê Khánh Duy', '1985-08-08', 1, '999700000007', '0000002007', 'ns007@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV004', 'CM01'),
('NS008', 'Đỗ Ngọc Diệp', '1986-09-09', 0, '999700000008', '0000002008', 'ns008@canbo.example', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV004', 'CM02'),
('NS009', 'Hoàng Thu Uyên', '1987-10-10', 0, '999700000009', '0000002009', 'ns009@canbo.example', 'Phường Phú Lâm, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV004', 'CM03'),
('NS010', 'Ngô Anh Thư', '1988-11-11', 0, '999700000010', '0000002010', 'ns010@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV003', 'CM01'),
('NS011', 'Mai Đức Huy', '1989-12-12', 1, '999700000011', '0000002011', 'ns011@canbo.example', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV004', 'CM01'),
('NS012', 'Võ Thanh Hương', '1990-01-13', 0, '999700000012', '0000002012', 'ns012@canbo.example', 'Phường Phú Lâm, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV004', 'CM01'),
('NS013', 'Dương Minh Trí', '1991-02-14', 1, '999700000013', '0000002013', 'ns013@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV004', 'CM01'),
('NS014', 'Cao Lê Bảo Ngọc', '1992-03-15', 0, '999700000014', '0000002014', 'ns014@canbo.example', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV004', 'CM02'),
('NS015', 'Hồ Nguyễn Hải Nam', '1993-04-16', 1, '999700000015', '0000002015', 'ns015@canbo.example', 'Phường Phú Lâm, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV004', 'CM03'),
('NS016', 'Phan Thị Thanh Vân', '1994-05-17', 0, '999700000016', '0000002016', 'ns016@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV004', 'CM02'),
('NS017', 'Huỳnh Văn Thành', '1995-06-18', 1, '999700000017', '0000002017', 'ns017@canbo.example', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV004', 'CM01'),
('NS018', 'Trịnh Mai Phương', '1996-07-19', 0, '999700000018', '0000002018', 'ns018@canbo.example', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV004', 'CM02'),
('NS019', 'Lý Gia Hân', '1997-08-20', 0, '999700000019', '0000002019', 'ns019@canbo.example', 'Phường Phú Lâm, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV004', 'CM03'),
('NS020', 'Đặng Hoàng Yến', '1979-01-03', 0, NULL, NULL, NULL, 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV004', 'CM005'),
('NS021', 'Lê Hữu Phước', '1980-04-08', 1, NULL, NULL, NULL, 'Đường Tân Kỳ Tân Quý, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV01', 'CM005'),
('NS022', 'Ngô Thanh Trúc', '1981-07-13', 0, NULL, NULL, NULL, 'Đường Hương Lộ 2, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV006', 'CV01', 'CM005'),
('NS023', 'Nguyễn Thanh Lâm', '1982-10-18', 1, NULL, NULL, NULL, 'Đường Phan Văn Hớn, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV01', 'CM01'),
('NS024', 'Phan Thị Hồng Nhung', '1983-01-23', 0, NULL, NULL, NULL, 'Đường Cộng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV01', 'CM02'),
('NS025', 'Trần Minh Khang', '1984-04-04', 1, NULL, NULL, NULL, 'Đường Lý Thường Kiệt, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV01', 'CM03'),
('NS026', 'Võ Quốc Duy', '1985-07-09', 1, NULL, NULL, NULL, 'Đường Hòa Bình, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV003', 'CM01'),
('NS027', 'Bùi Thị Ngọc Hà', '1986-10-14', 0, NULL, NULL, NULL, 'Đường Âu Cơ, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV01', 'CM01'),
('NS028', 'Phạm Thu Vân', '1987-01-19', 0, NULL, NULL, NULL, 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV01', 'CM02'),
('NS029', 'Lý Hoàng Nam', '1988-04-24', 1, NULL, NULL, NULL, 'Đường Hậu Giang, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV01', 'CM02'),
('NS030', 'Dương Thanh Huyền', '1989-07-05', 0, NULL, NULL, NULL, 'Đường Hồng Bàng, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV01', 'CM03'),
('NS031', 'Hồ Anh Tuấn', '1990-10-10', 1, NULL, NULL, NULL, 'Đường Cách Mạng Tháng Tám, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV01', 'CM03'),
('NS032', 'Huỳnh Văn Hùng', '1991-01-15', 1, NULL, NULL, NULL, 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV01', 'CM01'),
('NS033', 'Hoàng Hương Giang', '1992-04-20', 0, NULL, NULL, NULL, 'Đường Tân Kỳ Tân Quý, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV01', 'CM02'),
('NS034', 'Lê Quang Vinh', '1993-07-25', 1, NULL, NULL, NULL, 'Đường Hương Lộ 2, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV01', 'CM03'),
('NS035', 'Vũ Ánh Nguyệt', '1994-10-06', 0, NULL, NULL, NULL, 'Đường Phan Văn Hớn, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV004', 'CV01', 'CM01'),
('NS036', 'Đỗ Phương Thảo', '1995-01-11', 0, NULL, NULL, NULL, 'Đường Cộng Hòa, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV01', 'CM01'),
('NS037', 'Trần Quốc Hưng', '1996-04-16', 1, NULL, NULL, NULL, 'Đường Lý Thường Kiệt, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV005', 'CV01', 'CM02'),
('NS038', 'Lâm Khánh Linh', '1979-07-21', 0, NULL, NULL, NULL, 'Đường Hòa Bình, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV006', 'CV01', 'CM03'),
('NS039', 'Nguyễn Mai Phương', '1980-10-26', 0, NULL, NULL, NULL, 'Đường Âu Cơ, TP. Hồ Chí Minh', 'Đang hoạt động', 'DV002', 'CV01', 'CM005'),
('NS099', 'Nguyễn Minh Phúc', '1988-05-20', 1, '999700000099', '0000002099', 'ns099@canbo.example', 'TP. Hồ Chí Minh', 'Đang hoạt động', 'DV003', 'CV01', 'CM01'),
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
('NSADMIN', 'Trương Thanh Tú', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSCHAM', 'Nguyễn Thị Hồng Nhung', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_BA', NULL, 'CM01'),
('NSPHACH', 'Trần Quốc Hưng', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSPK1', 'Phạm Minh Tuấn', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_BA', NULL, 'CM01'),
('NSSO', 'Lê Thu Hà', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_SO', NULL, 'CM04'),
('NSTHPT', 'Võ Thị Thanh An', NULL, NULL, NULL, NULL, NULL, NULL, 'Đang hoạt động', 'DVDEMO_BA', NULL, 'CM04');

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
('KY2024', 'NS002'),
('KY2024', 'NS003'),
('KY2024', 'NS004'),
('KY2024', 'NS005'),
('KY2024', 'NS006'),
('KY2024', 'NS007'),
('KY2024', 'NS008'),
('KY2024', 'NS009'),
('KY2024', 'NS010'),
('KY2024', 'NS011'),
('KY2024', 'NS012'),
('KY2024', 'NS013'),
('KY2024', 'NS014'),
('KY2024', 'NS015'),
('KY2024', 'NS016'),
('KY2024', 'NS017'),
('KY2024', 'NS018'),
('KY2024', 'NS019'),
('KY2024', 'NS020'),
('KY2024', 'NS021'),
('KY2024', 'NS022'),
('KY2024', 'NS023'),
('KY2024', 'NS024'),
('KY2024', 'NS025'),
('KY2024', 'NS026'),
('KY2024', 'NS027'),
('KY2024', 'NS028'),
('KY2024', 'NS029'),
('KY2024', 'NS030'),
('KY2024', 'NS031'),
('KY2024', 'NSCHAM'),
('KY2024', 'NSPHACH'),
('KY2024', 'NSPK1'),
('KY2024', 'NSSO'),
('KY2024', 'NSTHPT'),
('KY2025', 'NS002'),
('KY2025', 'NS003'),
('KY2025', 'NS004'),
('KY2025', 'NS005'),
('KY2025', 'NS006'),
('KY2025', 'NS007'),
('KY2025', 'NS008'),
('KY2025', 'NS009'),
('KY2025', 'NS010'),
('KY2025', 'NS011'),
('KY2025', 'NS012'),
('KY2025', 'NS013'),
('KY2025', 'NS014'),
('KY2025', 'NS015'),
('KY2025', 'NS016'),
('KY2025', 'NS017'),
('KY2025', 'NS018'),
('KY2025', 'NS019'),
('KY2025', 'NS020'),
('KY2025', 'NS021'),
('KY2025', 'NS022'),
('KY2025', 'NS023'),
('KY2025', 'NS024'),
('KY2025', 'NS025'),
('KY2025', 'NS026'),
('KY2025', 'NS027'),
('KY2025', 'NS028'),
('KY2025', 'NS029'),
('KY2025', 'NS030'),
('KY2025', 'NS031'),
('KY2025', 'NSCHAM'),
('KY2025', 'NSPHACH'),
('KY2025', 'NSPK1'),
('KY2025', 'NSSO'),
('KY2025', 'NSTHPT'),
('KY2026', 'NS002'),
('KY2026', 'NS003'),
('KY2026', 'NS004'),
('KY2026', 'NS005'),
('KY2026', 'NS006'),
('KY2026', 'NS007'),
('KY2026', 'NS008'),
('KY2026', 'NS009'),
('KY2026', 'NS010'),
('KY2026', 'NS011'),
('KY2026', 'NS012'),
('KY2026', 'NS013'),
('KY2026', 'NS014'),
('KY2026', 'NS015'),
('KY2026', 'NS016'),
('KY2026', 'NS017'),
('KY2026', 'NS018'),
('KY2026', 'NS019'),
('KY2026', 'NS020'),
('KY2026', 'NS021'),
('KY2026', 'NS022'),
('KY2026', 'NS023'),
('KY2026', 'NS024'),
('KY2026', 'NS025'),
('KY2026', 'NS026'),
('KY2026', 'NS027'),
('KY2026', 'NS028'),
('KY2026', 'NS029'),
('KY2026', 'NS030'),
('KY2026', 'NS031'),
('KY2026', 'NS032'),
('KY2026', 'NS033'),
('KY2026', 'NS034'),
('KY2026', 'NS035'),
('KY2026', 'NS036'),
('KY2026', 'NS037'),
('KY2026', 'NS038'),
('KY2026', 'NS039'),
('KY2026', 'NS099'),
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
('KY2026', 'NS2027015'),
('KY2026', 'NSADMIN'),
('KY2026', 'NSCHAM'),
('KY2026', 'NSPHACH'),
('KY2026', 'NSPK1'),
('KY2026', 'NSSO'),
('KY2026', 'NSTHPT'),
('KY2027', 'NS002'),
('KY2027', 'NS003'),
('KY2027', 'NS004'),
('KY2027', 'NS005'),
('KY2027', 'NS006'),
('KY2027', 'NS007'),
('KY2027', 'NS008'),
('KY2027', 'NS009'),
('KY2027', 'NS010'),
('KY2027', 'NS011'),
('KY2027', 'NS012'),
('KY2027', 'NS013'),
('KY2027', 'NS014'),
('KY2027', 'NS015'),
('KY2027', 'NS016'),
('KY2027', 'NS017'),
('KY2027', 'NS018'),
('KY2027', 'NS019'),
('KY2027', 'NS020'),
('KY2027', 'NS022'),
('KY2027', 'NS036'),
('KY2027', 'NS037'),
('KY2027', 'NS038');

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
(1, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-08 15:54:25'),
(4, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', 'Demo Time: 2026-10-15 16:22:32', NULL, '2026-12-08 16:38:50'),
(5, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', 'Demo Time: 2026-10-15 16:22:32', NULL, '2026-12-08 16:39:41'),
(6, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', 'Demo Time: 2026-11-30 16:22:32', NULL, '2026-12-08 16:40:09'),
(7, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', 'Demo Time: 2026-11-30 16:22:32', NULL, '2026-12-08 16:40:31'),
(8, 'TK06', 'Đăng nhập', 'TaiKhoan', 'TK06', 'Demo Time: 2026-11-30 16:22:32', NULL, '2026-12-08 16:40:50');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phamvicham`
--

CREATE TABLE `phamvicham` (
  `maPhanCong` varchar(20) NOT NULL,
  `maBaiThi` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phamvicham`
--

INSERT INTO `phamvicham` (`maPhanCong`, `maBaiThi`) VALUES
('PC004', 'BT001'),
('PC004', 'BT007'),
('PC004', 'BT013'),
('PC004', 'BT019'),
('PC004', 'BT025'),
('PC004', 'BT274'),
('PC004', 'BT280'),
('PC004', 'BT286'),
('PC007', 'BT004'),
('PC007', 'BT010'),
('PC007', 'BT016'),
('PC007', 'BT022'),
('PC007', 'BT028'),
('PC007', 'BT277'),
('PC007', 'BT283'),
('PC011', 'BT002'),
('PC011', 'BT008'),
('PC011', 'BT014'),
('PC011', 'BT020'),
('PC011', 'BT026'),
('PC011', 'BT275'),
('PC011', 'BT281'),
('PC011', 'BT287'),
('PC014', 'BT005'),
('PC014', 'BT011'),
('PC014', 'BT017'),
('PC014', 'BT023'),
('PC014', 'BT029'),
('PC014', 'BT278'),
('PC014', 'BT284'),
('PC018', 'BT003'),
('PC018', 'BT009'),
('PC018', 'BT015'),
('PC018', 'BT021'),
('PC018', 'BT027'),
('PC018', 'BT276'),
('PC018', 'BT282'),
('PC018', 'BT288'),
('PC021', 'BT006'),
('PC021', 'BT012'),
('PC021', 'BT018'),
('PC021', 'BT024'),
('PC021', 'BT030'),
('PC021', 'BT279'),
('PC021', 'BT285'),
('PC028', 'BT034'),
('PC028', 'BT040'),
('PC028', 'BT046'),
('PC028', 'BT052'),
('PC028', 'BT058'),
('PC028', 'BT064'),
('PC028', 'BT070'),
('PC028', 'BT292'),
('PC028', 'BT298'),
('PC028', 'BT304'),
('PC031', 'BT037'),
('PC031', 'BT043'),
('PC031', 'BT049'),
('PC031', 'BT055'),
('PC031', 'BT061'),
('PC031', 'BT067'),
('PC031', 'BT073'),
('PC031', 'BT295'),
('PC031', 'BT301'),
('PC035', 'BT035'),
('PC035', 'BT041'),
('PC035', 'BT047'),
('PC035', 'BT053'),
('PC035', 'BT059'),
('PC035', 'BT065'),
('PC035', 'BT071'),
('PC035', 'BT293'),
('PC035', 'BT299'),
('PC035', 'BT305'),
('PC038', 'BT038'),
('PC038', 'BT044'),
('PC038', 'BT050'),
('PC038', 'BT056'),
('PC038', 'BT062'),
('PC038', 'BT068'),
('PC038', 'BT074'),
('PC038', 'BT296'),
('PC038', 'BT302'),
('PC042', 'BT036'),
('PC042', 'BT042'),
('PC042', 'BT048'),
('PC042', 'BT054'),
('PC042', 'BT060'),
('PC042', 'BT066'),
('PC042', 'BT072'),
('PC042', 'BT294'),
('PC042', 'BT300'),
('PC042', 'BT306'),
('PC045', 'BT039'),
('PC045', 'BT045'),
('PC045', 'BT051'),
('PC045', 'BT057'),
('PC045', 'BT063'),
('PC045', 'BT069'),
('PC045', 'BT075'),
('PC045', 'BT297'),
('PC045', 'BT303'),
('PC130', 'BT001'),
('PC130', 'BT007'),
('PC130', 'BT013'),
('PC130', 'BT019'),
('PC130', 'BT025'),
('PC130', 'BT274'),
('PC130', 'BT280'),
('PC130', 'BT286'),
('PC131', 'BT002'),
('PC131', 'BT008'),
('PC131', 'BT014'),
('PC131', 'BT020'),
('PC131', 'BT026'),
('PC131', 'BT275'),
('PC131', 'BT281'),
('PC131', 'BT287'),
('PC132', 'BT003'),
('PC132', 'BT009'),
('PC132', 'BT015'),
('PC132', 'BT021'),
('PC132', 'BT027'),
('PC132', 'BT276'),
('PC132', 'BT282'),
('PC132', 'BT288'),
('PC133', 'BT004'),
('PC133', 'BT010'),
('PC133', 'BT016'),
('PC133', 'BT022'),
('PC133', 'BT028'),
('PC133', 'BT277'),
('PC133', 'BT283'),
('PC134', 'BT005'),
('PC134', 'BT011'),
('PC134', 'BT017'),
('PC134', 'BT023'),
('PC134', 'BT029'),
('PC134', 'BT278'),
('PC134', 'BT284'),
('PC135', 'BT006'),
('PC135', 'BT012'),
('PC135', 'BT018'),
('PC135', 'BT024'),
('PC135', 'BT030'),
('PC135', 'BT279'),
('PC135', 'BT285'),
('PC143', 'BT034'),
('PC143', 'BT040'),
('PC143', 'BT046'),
('PC143', 'BT052'),
('PC143', 'BT058'),
('PC143', 'BT064'),
('PC143', 'BT070'),
('PC143', 'BT292'),
('PC143', 'BT298'),
('PC143', 'BT304'),
('PC144', 'BT035'),
('PC144', 'BT041'),
('PC144', 'BT047'),
('PC144', 'BT053'),
('PC144', 'BT059'),
('PC144', 'BT065'),
('PC144', 'BT071'),
('PC144', 'BT293'),
('PC144', 'BT299'),
('PC144', 'BT305'),
('PC145', 'BT036'),
('PC145', 'BT042'),
('PC145', 'BT048'),
('PC145', 'BT054'),
('PC145', 'BT060'),
('PC145', 'BT066'),
('PC145', 'BT072'),
('PC145', 'BT294'),
('PC145', 'BT300'),
('PC145', 'BT306'),
('PC146', 'BT037'),
('PC146', 'BT043'),
('PC146', 'BT049'),
('PC146', 'BT055'),
('PC146', 'BT061'),
('PC146', 'BT067'),
('PC146', 'BT073'),
('PC146', 'BT295'),
('PC146', 'BT301'),
('PC147', 'BT038'),
('PC147', 'BT044'),
('PC147', 'BT050'),
('PC147', 'BT056'),
('PC147', 'BT062'),
('PC147', 'BT068'),
('PC147', 'BT074'),
('PC147', 'BT296'),
('PC147', 'BT302'),
('PC148', 'BT039'),
('PC148', 'BT045'),
('PC148', 'BT051'),
('PC148', 'BT057'),
('PC148', 'BT063'),
('PC148', 'BT069'),
('PC148', 'BT075'),
('PC148', 'BT297'),
('PC148', 'BT303');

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

--
-- Đang đổ dữ liệu cho bảng `phancong`
--

INSERT INTO `phancong` (`maPhanCong`, `maHoiDong`, `maKyTuyenSinh`, `maNhanSu`, `maMonThi`, `maPhongThi`, `maDiemThi`, `vaiTro`, `nhiemVu`, `ngayPhanCong`, `trangThai`, `ghiChu`) VALUES
('PC001', 'HDRD001', 'KY2024', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2024-04-15 08:00:00', 'Hoàn thành', NULL),
('PC002', 'HDCT001', 'KY2024', 'NS013', 'TOAN', 'PT001', 'DT001', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC003', 'HDCT001', 'KY2024', 'NS014', 'TOAN', 'PT001', 'DT001', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC004', 'HDCH001', 'KY2024', 'NS007', 'TOAN', 'PT001', 'DT001', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2024-06-07 08:00:00', 'Hoàn thành', NULL),
('PC005', 'HDCT001', 'KY2024', 'NS015', 'TOAN', 'PT002', 'DT001', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC006', 'HDCT001', 'KY2024', 'NS016', 'TOAN', 'PT002', 'DT001', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC007', 'HDCH001', 'KY2024', 'NS007', 'TOAN', 'PT002', 'DT001', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2024-06-07 08:00:00', 'Hoàn thành', NULL),
('PC008', 'HDRD001', 'KY2024', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2024-04-15 08:00:00', 'Hoàn thành', NULL),
('PC009', 'HDCT001', 'KY2024', 'NS013', 'VAN', 'PT001', 'DT001', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC010', 'HDCT001', 'KY2024', 'NS014', 'VAN', 'PT001', 'DT001', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC011', 'HDCH001', 'KY2024', 'NS008', 'VAN', 'PT001', 'DT001', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2024-06-07 08:00:00', 'Hoàn thành', NULL),
('PC012', 'HDCT001', 'KY2024', 'NS015', 'VAN', 'PT002', 'DT001', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC013', 'HDCT001', 'KY2024', 'NS016', 'VAN', 'PT002', 'DT001', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC014', 'HDCH001', 'KY2024', 'NS008', 'VAN', 'PT002', 'DT001', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2024-06-07 08:00:00', 'Hoàn thành', NULL),
('PC015', 'HDRD001', 'KY2024', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2024-04-15 08:00:00', 'Hoàn thành', NULL),
('PC016', 'HDCT001', 'KY2024', 'NS013', 'ANH', 'PT001', 'DT001', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC017', 'HDCT001', 'KY2024', 'NS014', 'ANH', 'PT001', 'DT001', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC018', 'HDCH001', 'KY2024', 'NS009', 'ANH', 'PT001', 'DT001', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2024-06-07 08:00:00', 'Hoàn thành', NULL),
('PC019', 'HDCT001', 'KY2024', 'NS015', 'ANH', 'PT002', 'DT001', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC020', 'HDCT001', 'KY2024', 'NS016', 'ANH', 'PT002', 'DT001', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2024-06-03 08:00:00', 'Hoàn thành', NULL),
('PC021', 'HDCH001', 'KY2024', 'NS009', 'ANH', 'PT002', 'DT001', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2024-06-07 08:00:00', 'Hoàn thành', NULL),
('PC022', 'HDPK001', 'KY2024', 'NS010', 'TOAN', NULL, NULL, 'Trưởng nhóm phúc khảo', 'Rà soát bài thi và lập biên bản phúc khảo.', '2024-06-18 08:00:00', 'Hoàn thành', NULL),
('PC023', 'HDPK001', 'KY2024', 'NS011', 'TOAN', NULL, NULL, 'Cán bộ phúc khảo 1', 'Rà soát bài thi và lập biên bản phúc khảo.', '2024-06-18 08:00:00', 'Hoàn thành', NULL),
('PC024', 'HDPK001', 'KY2024', 'NS012', 'TOAN', NULL, NULL, 'Cán bộ phúc khảo 2', 'Rà soát bài thi và lập biên bản phúc khảo.', '2024-06-18 08:00:00', 'Hoàn thành', NULL),
('PC025', 'HDRD002', 'KY2025', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2025-04-15 08:00:00', 'Hoàn thành', NULL),
('PC026', 'HDCT002', 'KY2025', 'NS013', 'TOAN', 'PT003', 'DT002', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC027', 'HDCT002', 'KY2025', 'NS014', 'TOAN', 'PT003', 'DT002', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC028', 'HDCH002', 'KY2025', 'NS007', 'TOAN', 'PT003', 'DT002', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2025-06-07 08:00:00', 'Hoàn thành', NULL),
('PC029', 'HDCT002', 'KY2025', 'NS015', 'TOAN', 'PT004', 'DT002', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC030', 'HDCT002', 'KY2025', 'NS016', 'TOAN', 'PT004', 'DT002', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC031', 'HDCH002', 'KY2025', 'NS007', 'TOAN', 'PT004', 'DT002', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2025-06-07 08:00:00', 'Hoàn thành', NULL),
('PC032', 'HDRD002', 'KY2025', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2025-04-15 08:00:00', 'Hoàn thành', NULL),
('PC033', 'HDCT002', 'KY2025', 'NS013', 'VAN', 'PT003', 'DT002', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC034', 'HDCT002', 'KY2025', 'NS014', 'VAN', 'PT003', 'DT002', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC035', 'HDCH002', 'KY2025', 'NS008', 'VAN', 'PT003', 'DT002', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2025-06-07 08:00:00', 'Hoàn thành', NULL),
('PC036', 'HDCT002', 'KY2025', 'NS015', 'VAN', 'PT004', 'DT002', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC037', 'HDCT002', 'KY2025', 'NS016', 'VAN', 'PT004', 'DT002', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC038', 'HDCH002', 'KY2025', 'NS008', 'VAN', 'PT004', 'DT002', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2025-06-07 08:00:00', 'Hoàn thành', NULL),
('PC039', 'HDRD002', 'KY2025', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2025-04-15 08:00:00', 'Hoàn thành', NULL),
('PC040', 'HDCT002', 'KY2025', 'NS013', 'ANH', 'PT003', 'DT002', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC041', 'HDCT002', 'KY2025', 'NS014', 'ANH', 'PT003', 'DT002', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC042', 'HDCH002', 'KY2025', 'NS009', 'ANH', 'PT003', 'DT002', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2025-06-07 08:00:00', 'Hoàn thành', NULL),
('PC043', 'HDCT002', 'KY2025', 'NS015', 'ANH', 'PT004', 'DT002', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC044', 'HDCT002', 'KY2025', 'NS016', 'ANH', 'PT004', 'DT002', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2025-06-03 08:00:00', 'Hoàn thành', NULL),
('PC045', 'HDCH002', 'KY2025', 'NS009', 'ANH', 'PT004', 'DT002', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2025-06-07 08:00:00', 'Hoàn thành', NULL),
('PC046', 'HDPK002', 'KY2025', 'NS010', 'TOAN', NULL, NULL, 'Trưởng nhóm phúc khảo', 'Rà soát bài thi và lập biên bản phúc khảo.', '2025-06-18 08:00:00', 'Hoàn thành', NULL),
('PC047', 'HDPK002', 'KY2025', 'NS011', 'TOAN', NULL, NULL, 'Cán bộ phúc khảo 1', 'Rà soát bài thi và lập biên bản phúc khảo.', '2025-06-18 08:00:00', 'Hoàn thành', NULL),
('PC048', 'HDPK002', 'KY2025', 'NS012', 'TOAN', NULL, NULL, 'Cán bộ phúc khảo 2', 'Rà soát bài thi và lập biên bản phúc khảo.', '2025-06-18 08:00:00', 'Hoàn thành', NULL),
('PC097', 'HDRD006', 'KY2027', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-05 08:00:00', 'Đã phân công', NULL),
('PC098', 'HDRD006', 'KY2027', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-05 08:00:00', 'Đã phân công', NULL),
('PC099', 'HDRD006', 'KY2027', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-05 08:00:00', 'Đã phân công', NULL),
('PC101', 'HDRD006', 'KY2027', 'NS036', 'TOAN', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2027-04-15 08:00:00', 'Đã phân công', NULL),
('PC111', 'HDRD006', 'KY2027', 'NS037', 'VAN', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2027-04-15 08:00:00', 'Đã phân công', NULL),
('PC121', 'HDRD006', 'KY2027', 'NS038', 'ANH', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2027-04-15 08:00:00', 'Đã phân công', NULL),
('PC130', 'HDCH001', 'KY2024', 'NS023', 'TOAN', 'PT001', 'DT001', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2024-06-07 09:00:00', 'Hoàn thành', NULL),
('PC131', 'HDCH001', 'KY2024', 'NS024', 'VAN', 'PT001', 'DT001', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2024-06-07 09:00:00', 'Hoàn thành', NULL),
('PC132', 'HDCH001', 'KY2024', 'NS025', 'ANH', 'PT001', 'DT001', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2024-06-07 09:00:00', 'Hoàn thành', NULL),
('PC133', 'HDCH001', 'KY2024', 'NSCHAM', 'TOAN', 'PT002', 'DT001', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2024-06-07 09:00:00', 'Hoàn thành', NULL),
('PC134', 'HDCH001', 'KY2024', 'NS024', 'VAN', 'PT002', 'DT001', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2024-06-07 09:00:00', 'Hoàn thành', NULL),
('PC135', 'HDCH001', 'KY2024', 'NS025', 'ANH', 'PT002', 'DT001', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2024-06-07 09:00:00', 'Hoàn thành', NULL),
('PC136', 'HDPK001', 'KY2024', 'NSPK1', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC137', 'HDPK001', 'KY2024', 'NS026', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC138', 'HDPK001', 'KY2024', 'NS027', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC139', 'HDPK001', 'KY2024', 'NS028', 'VAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC140', 'HDPK001', 'KY2024', 'NS029', 'VAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC141', 'HDPK001', 'KY2024', 'NS030', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC142', 'HDPK001', 'KY2024', 'NS031', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2024-06-17 09:00:00', 'Hoàn thành', NULL),
('PC143', 'HDCH002', 'KY2025', 'NS023', 'TOAN', 'PT003', 'DT002', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2025-06-07 09:00:00', 'Hoàn thành', NULL),
('PC144', 'HDCH002', 'KY2025', 'NS024', 'VAN', 'PT003', 'DT002', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2025-06-07 09:00:00', 'Hoàn thành', NULL),
('PC145', 'HDCH002', 'KY2025', 'NS025', 'ANH', 'PT003', 'DT002', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2025-06-07 09:00:00', 'Hoàn thành', NULL),
('PC146', 'HDCH002', 'KY2025', 'NSCHAM', 'TOAN', 'PT004', 'DT002', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2025-06-07 09:00:00', 'Hoàn thành', NULL),
('PC147', 'HDCH002', 'KY2025', 'NS024', 'VAN', 'PT004', 'DT002', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2025-06-07 09:00:00', 'Hoàn thành', NULL),
('PC148', 'HDCH002', 'KY2025', 'NS025', 'ANH', 'PT004', 'DT002', 'Giáo viên chấm thi', 'Chấm bài theo số phách và đối chiếu phiếu điểm.', '2025-06-07 09:00:00', 'Hoàn thành', NULL),
('PC149', 'HDPK002', 'KY2025', 'NSPK1', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC150', 'HDPK002', 'KY2025', 'NS026', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC151', 'HDPK002', 'KY2025', 'NS027', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC152', 'HDPK002', 'KY2025', 'NS028', 'VAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC153', 'HDPK002', 'KY2025', 'NS029', 'VAN', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC154', 'HDPK002', 'KY2025', 'NS030', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC155', 'HDPK002', 'KY2025', 'NS031', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL);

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

--
-- Đang đổ dữ liệu cho bảng `phancongphuckhao`
--

INSERT INTO `phancongphuckhao` (`maYeuCau`, `viTri`, `maNhanSu`, `maPhanCong`, `diemCham`, `ngayPhanCong`) VALUES
('PK001', 1, 'NS011', 'PC023', 9.25, '2024-06-18 14:00:00'),
('PK001', 2, 'NS012', 'PC024', 9.25, '2024-06-18 14:00:00'),
('PK002', 1, 'NS011', 'PC047', 6.75, '2025-06-18 14:00:00'),
('PK002', 2, 'NS012', 'PC048', 6.75, '2025-06-18 14:00:00'),
('PK014', 1, 'NSPK1', 'PC136', 8.25, '2024-06-19 14:10:00'),
('PK014', 2, 'NS026', 'PC137', 8.25, '2024-06-19 14:10:00'),
('PK015', 1, 'NSPK1', 'PC136', 6.75, '2024-06-19 14:10:00'),
('PK015', 2, 'NS027', 'PC138', 6.75, '2024-06-19 14:10:00'),
('PK016', 1, 'NSPK1', 'PC136', 6.25, '2024-06-19 14:10:00'),
('PK016', 2, 'NS026', 'PC137', 6.25, '2024-06-19 14:10:00'),
('PK017', 1, 'NS028', 'PC139', 7.25, '2024-06-19 14:10:00'),
('PK017', 2, 'NS029', 'PC140', 7.25, '2024-06-19 14:10:00'),
('PK018', 1, 'NS030', 'PC141', 5.75, '2024-06-19 14:10:00'),
('PK018', 2, 'NS031', 'PC142', 5.75, '2024-06-19 14:10:00'),
('PK019', 1, 'NSPK1', 'PC149', 8.25, '2025-06-19 14:10:00'),
('PK019', 2, 'NS026', 'PC150', 8.25, '2025-06-19 14:10:00'),
('PK020', 1, 'NSPK1', 'PC149', 6.75, '2025-06-19 14:10:00'),
('PK020', 2, 'NS027', 'PC151', 6.75, '2025-06-19 14:10:00'),
('PK021', 1, 'NSPK1', 'PC149', 6.25, '2025-06-19 14:10:00'),
('PK021', 2, 'NS026', 'PC150', 6.25, '2025-06-19 14:10:00'),
('PK022', 1, 'NS028', 'PC152', 7.25, '2025-06-19 14:10:00'),
('PK022', 2, 'NS029', 'PC153', 7.25, '2025-06-19 14:10:00'),
('PK023', 1, 'NS030', 'PC154', 5.75, '2025-06-19 14:10:00'),
('PK023', 2, 'NS031', 'PC155', 5.75, '2025-06-19 14:10:00');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phongthi`
--

INSERT INTO `phongthi` (`maPhongThi`, `maDiemThi`, `maKyTuyenSinh`, `tenPhongThi`, `soLuongThiSinh`, `sucChua`, `trangThai`) VALUES
('PT001', 'DT001', 'KY2024', 'Phòng 101', 9, 24, 'Hoạt động'),
('PT002', 'DT001', 'KY2024', 'Phòng 102', 8, 24, 'Hoạt động'),
('PT003', 'DT002', 'KY2025', 'Phòng 101', 11, 24, 'Hoạt động'),
('PT004', 'DT002', 'KY2025', 'Phòng 102', 10, 24, 'Hoạt động'),
('PT011', 'DT006', 'KY2027', 'Phòng 101', 0, 24, 'Hoạt động'),
('PT012', 'DT006', 'KY2027', 'Phòng 102', 0, 24, 'Hoạt động');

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoan`
--

INSERT INTO `taikhoan` (`maTaiKhoan`, `tenDangNhap`, `matKhau`, `trangThai`, `ngayTao`, `maVaiTro`, `maNhanSu`, `maThiSinh`, `maTruong`, `soTaiKhoan`, `tenDangNhapCu`) VALUES
('TK01', 'NSADMIN', '$2y$12$4ebufx3v3pGkVbzbh2zUiOFPFnrIcvKDv7Ev/DWj478Psu.DBPTmC', 'Hoạt động', '2026-10-15 08:00:00', 'ADMIN', 'NSADMIN', NULL, NULL, 1, 'admin'),
('TK02', 'NSSO', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'SO', 'NSSO', NULL, NULL, 2, 'SGD01'),
('TK032', 'NS020', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'SO', 'NS020', NULL, NULL, 3, NULL),
('TK033', 'NS021', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PHACH', 'NS021', NULL, NULL, 4, NULL),
('TK034', 'NS022', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'THPT', 'NS022', NULL, 'THPT014', 5, NULL),
('TK035', 'NS023', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS023', NULL, NULL, 6, NULL),
('TK036', 'NS024', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS024', NULL, NULL, 7, NULL),
('TK037', 'NS025', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS025', NULL, NULL, 8, NULL),
('TK038', 'NS026', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS026', NULL, NULL, 9, NULL),
('TK039', 'NS027', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS027', NULL, NULL, 10, NULL),
('TK04', 'NSPK1', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NSPK1', NULL, NULL, 11, 'phuckhao'),
('TK040', 'NS028', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS028', NULL, NULL, 12, NULL),
('TK041', 'NS029', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS029', NULL, NULL, 13, NULL),
('TK042', 'NS030', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS030', NULL, NULL, 14, NULL),
('TK043', 'NS031', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS031', NULL, NULL, 15, NULL),
('TK05', 'NSPHACH', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PHACH', 'NSPHACH', NULL, NULL, 17, 'phach'),
('TK06', 'NSCHAM', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NSCHAM', NULL, NULL, 18, 'chamthi'),
('TK07', 'NSTHPT', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'THPT', 'NSTHPT', NULL, 'THPT01', 24, 'truong'),
('TK7584158964830997', 'NS2027010', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS2027010', NULL, NULL, 40, NULL),
('TK7584158964830999', 'NS002', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'SO', 'NS002', NULL, NULL, 41, NULL),
('TK7584158964831000', 'NS003', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'THPT', 'NS003', NULL, 'THPT011', 42, NULL),
('TK7584158964831001', 'NS004', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'THPT', 'NS004', NULL, 'THPT012', 43, NULL),
('TK7584158964831002', 'NS005', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'THPT', 'NS005', NULL, 'THPT013', 44, NULL),
('TK7584158964831003', 'NS006', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PHACH', 'NS006', NULL, NULL, 45, NULL),
('TK7584158964831004', 'NS007', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS007', NULL, NULL, 46, NULL),
('TK7584158964831005', 'NS008', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS008', NULL, NULL, 47, NULL),
('TK7584158964831006', 'NS009', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS009', NULL, NULL, 48, NULL),
('TK7584158964831007', 'NS010', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS010', NULL, NULL, 49, NULL),
('TK7584158964831008', 'NS011', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS011', NULL, NULL, 50, NULL),
('TK7584158964831009', 'NS012', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'PK', 'NS012', NULL, NULL, 51, NULL),
('TK7584158964831010', 'TS021', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS021', NULL, 52, NULL),
('TK7584158964831011', 'TS022', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS022', NULL, 53, NULL),
('TK7584158964831012', 'TS023', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS023', NULL, 54, NULL),
('TK7584158964831013', 'TS024', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS024', NULL, 55, NULL),
('TK7584158964831014', 'TS025', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS025', NULL, 56, NULL),
('TK7584158964831015', 'TS026', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS026', NULL, 57, NULL),
('TK7584158964831016', 'TS027', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS027', NULL, 58, NULL),
('TK7584158964831017', 'TS028', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS028', NULL, 59, NULL),
('TK7584158964831018', 'TS029', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS029', NULL, 60, NULL),
('TK7584158964831019', 'TS030', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS030', NULL, 61, NULL),
('TK7584158964831020', 'TS031', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS031', NULL, 62, NULL),
('TK7584158964831021', 'TS032', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS032', NULL, 63, NULL),
('TK7584158964831022', 'TS033', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS033', NULL, 64, NULL),
('TK7584158964831023', 'TS034', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS034', NULL, 65, NULL),
('TK7584158964831024', 'TS035', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS035', NULL, 66, NULL),
('TK7584158964831025', 'TS036', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS036', NULL, 67, NULL),
('TK7584158964831026', 'TS037', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS037', NULL, 68, NULL),
('TK7584158964831027', 'TS038', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS038', NULL, 69, NULL),
('TK7584158964831028', 'TS039', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS039', NULL, 70, NULL),
('TK7584158964831029', 'TS040', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS040', NULL, 71, NULL),
('TK7584158964831030', 'TS041', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS041', NULL, 72, NULL),
('TK7584158964831031', 'TS042', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS042', NULL, 73, NULL),
('TK7584158964831032', 'TS043', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS043', NULL, 74, NULL),
('TK7584158964831033', 'TS044', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS044', NULL, 75, NULL),
('TK7584158964831034', 'TS045', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS045', NULL, 76, NULL),
('TK7584158964831035', 'TS046', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS046', NULL, 77, NULL),
('TK7584158964831036', 'TS047', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS047', NULL, 78, NULL),
('TK7584158964831037', 'TS048', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS048', NULL, 79, NULL),
('TK7584158964831072', 'TS083', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS083', NULL, 114, NULL),
('TK7584158964831073', 'TS084', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS084', NULL, 115, NULL),
('TK7584158964831074', 'TS085', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS085', NULL, 116, NULL),
('TK7584158964831075', 'TS086', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS086', NULL, 117, NULL),
('TK7584158964831076', 'TS087', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS087', NULL, 118, NULL),
('TK7584158964831077', 'TS088', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS088', NULL, 119, NULL),
('TK7584158964831078', 'TS169', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS169', NULL, 120, NULL),
('TK7584158964831079', 'TS170', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS170', NULL, 121, NULL),
('TK7584158964831080', 'TS171', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS171', NULL, 122, NULL),
('TK7584158964831081', 'TS172', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS172', NULL, 123, NULL),
('TK7584158964831082', 'TS173', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS173', NULL, 124, NULL),
('TK7584158964831083', 'TS174', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS174', NULL, 125, NULL),
('TK7584158964831084', 'TS175', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS175', NULL, 126, NULL),
('TK7584158964831085', 'TS176', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS176', NULL, 127, NULL),
('TK7584158964831086', 'TS177', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS177', NULL, 128, NULL),
('TK7584158964831087', 'TS178', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS178', NULL, 129, NULL),
('TK7584158964831088', 'TS179', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS179', NULL, 130, NULL),
('TK7584158964831089', 'TS180', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS180', NULL, 131, NULL),
('TK7584158964831090', 'TS181', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS181', NULL, 132, NULL),
('TK7584158964831091', 'TS182', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS182', NULL, 133, NULL),
('TKDEMO099', 'NS099', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'CHAM', 'NS099', NULL, NULL, 134, NULL),
('TKDEMO999', 'TS999', '$2y$12$b8FN30G.jO4YESlZqAKUoO3HDssSeMr5hd0dKX7tDosuNwCwqGiy.', 'Hoạt động', '2026-10-15 08:00:00', 'TS', NULL, NULL, NULL, 135, NULL);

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
('TK01', 'UC22');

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
('TS021', 'Nguyễn Minh Anh', '2009-01-01', 0, '999600000021', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001021', 'ts021@hocsinh.example', 21),
('TS022', 'Trần Gia Bảo', '2009-02-04', 1, '999600000022', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001022', 'ts022@hocsinh.example', 22),
('TS023', 'Lê Ngọc Hân', '2009-03-07', 0, '999600000023', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001023', 'ts023@hocsinh.example', 23),
('TS024', 'Phạm Đức Minh', '2009-04-10', 1, '999600000024', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001024', 'ts024@hocsinh.example', 24),
('TS025', 'Hoàng Tuệ Nhi', '2009-05-13', 0, '999600000025', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001025', 'ts025@hocsinh.example', 25),
('TS026', 'Huỳnh Quốc An', '2009-06-16', 1, '999600000026', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001026', 'ts026@hocsinh.example', 26),
('TS027', 'Phan Hoài Thương', '2009-07-19', 0, '999600000027', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001027', 'ts027@hocsinh.example', 27),
('TS028', 'Vũ Hải Đăng', '2009-08-22', 1, '999600000028', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001028', 'ts028@hocsinh.example', 28),
('TS029', 'Võ Bảo Châu', '2009-09-25', 0, '999600000029', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001029', 'ts029@hocsinh.example', 29),
('TS030', 'Đặng Quang Huy', '2009-10-01', 1, '999600000030', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001030', 'ts030@hocsinh.example', 30),
('TS031', 'Bùi Gia Hân', '2009-11-04', 0, '999600000031', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001031', 'ts031@hocsinh.example', 31),
('TS032', 'Đỗ Minh Khang', '2009-12-07', 1, '999600000032', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001032', 'ts032@hocsinh.example', 32),
('TS033', 'Phạm Gia Bảo', '2010-01-01', 1, '999600000033', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001033', 'ts033@hocsinh.example', 33),
('TS034', 'Hoàng Minh Anh', '2010-02-04', 0, '999600000034', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001034', 'ts034@hocsinh.example', 34),
('TS035', 'Huỳnh Đức Minh', '2010-03-07', 1, '999600000035', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001035', 'ts035@hocsinh.example', 35),
('TS036', 'Phan Ngọc Hân', '2010-04-10', 0, '999600000036', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001036', 'ts036@hocsinh.example', 36),
('TS037', 'Vũ Quốc An', '2010-05-13', 1, '999600000037', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001037', 'ts037@hocsinh.example', 37),
('TS038', 'Võ Tuệ Nhi', '2010-06-16', 0, '999600000038', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001038', 'ts038@hocsinh.example', 38),
('TS039', 'Đặng Hải Đăng', '2010-07-19', 1, '999600000039', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001039', 'ts039@hocsinh.example', 39),
('TS040', 'Bùi Hoài Thương', '2010-08-22', 0, '999600000040', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001040', 'ts040@hocsinh.example', 40),
('TS041', 'Đỗ Quang Huy', '2010-09-25', 1, '999600000041', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001041', 'ts041@hocsinh.example', 41),
('TS042', 'Hồ Bảo Châu', '2010-10-01', 0, '999600000042', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001042', 'ts042@hocsinh.example', 42),
('TS043', 'Ngô Minh Khang', '2010-11-04', 1, '999600000043', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001043', 'ts043@hocsinh.example', 43),
('TS044', 'Dương Gia Hân', '2010-12-07', 0, '999600000044', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001044', 'ts044@hocsinh.example', 44),
('TS045', 'Lý Khánh Duy', '2010-01-10', 1, '999600000045', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001045', 'ts045@hocsinh.example', 45),
('TS046', 'Nguyễn Khánh Linh', '2010-02-13', 0, '999600000046', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001046', 'ts046@hocsinh.example', 46),
('TS047', 'Trần Đăng Khoa', '2010-03-16', 1, '999600000047', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001047', 'ts047@hocsinh.example', 47),
('TS048', 'Lê Phương Vy', '2010-04-19', 0, '999600000048', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001048', 'ts048@hocsinh.example', 48),
('TS083', 'Lý Gia Bảo', '2012-01-01', 1, '999600000083', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001083', 'ts083@hocsinh.example', 83),
('TS084', 'Nguyễn Minh Anh', '2012-02-04', 0, '999600000084', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001084', 'ts084@hocsinh.example', 84),
('TS085', 'Trần Đức Minh', '2012-03-07', 1, '999600000085', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001085', 'ts085@hocsinh.example', 85),
('TS086', 'Lê Ngọc Hân', '2012-04-10', 0, '999600000086', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001086', 'ts086@hocsinh.example', 86),
('TS087', 'Phạm Quốc An', '2012-05-13', 1, '999600000087', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001087', 'ts087@hocsinh.example', 87),
('TS088', 'Hoàng Tuệ Nhi', '2012-06-16', 0, '999600000088', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001088', 'ts088@hocsinh.example', 88),
('TS168', 'Nguyễn Hà My', '2012-02-02', 0, '999312000168', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 168),
('TS169', 'Nguyễn Gia Hân', '2009-02-06', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 169),
('TS170', 'Trần Đức Huy', '2009-03-08', 1, NULL, 'Phường 12, quận 6, TP. Hồ Chí Minh', NULL, NULL, 170),
('TS171', 'Phạm Hoàng Phúc', '2009-04-10', 1, NULL, 'Phường 2, quận Tân Bình, TP. Hồ Chí Minh', NULL, NULL, 171),
('TS172', 'Lê Thảo Nguyên', '2009-05-12', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 172),
('TS173', 'Võ Nhật Minh', '2009-06-14', 1, NULL, 'Phường 12, quận 6, TP. Hồ Chí Minh', NULL, NULL, 173),
('TS174', 'Đặng Khánh Linh', '2009-07-16', 0, NULL, 'Phường 2, quận Tân Bình, TP. Hồ Chí Minh', NULL, NULL, 174),
('TS175', 'Huỳnh Bảo Trân', '2009-08-18', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 175),
('TS176', 'Lâm Ngọc Mai', '2010-02-06', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 176),
('TS177', 'Đỗ Hoàng Duy', '2010-03-08', 1, NULL, 'Phường 12, quận 6, TP. Hồ Chí Minh', NULL, NULL, 177),
('TS178', 'Trịnh Minh Khôi', '2010-04-10', 1, NULL, 'Phường 2, quận Tân Bình, TP. Hồ Chí Minh', NULL, NULL, 178),
('TS179', 'Vũ Bảo Vy', '2010-05-12', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 179),
('TS180', 'Phan Tuấn Anh', '2010-06-14', 1, NULL, 'Phường 12, quận 6, TP. Hồ Chí Minh', NULL, NULL, 180),
('TS181', 'Hồ Gia Linh', '2010-07-16', 0, NULL, 'Phường 2, quận Tân Bình, TP. Hồ Chí Minh', NULL, NULL, 181),
('TS182', 'Bùi Thanh An', '2010-08-18', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 182);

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
('THCS004', 'THCS Bình Khê', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '02800001004', 'thcs004@truong.example', 'Hoạt động'),
('THCS005', 'THCS Long Phúc', 'Phường Phú Lâm, TP. Hồ Chí Minh', '02800001005', 'thcs005@truong.example', 'Hoạt động'),
('THCS006', 'THCS Nam Vân', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '02800001006', 'thcs006@truong.example', 'Hoạt động'),
('THCS007', 'THCS Bình Trị Đông', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THCS008', 'THCS Tây Thạnh', 'Đường Tây Thạnh, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THCS01', 'THCS An Bình', 'Phường Dĩ An, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THCS02', 'THCS Hòa An', 'Phường Bình Hòa, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THCS03', 'THCS Tân Bình', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động');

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
('THPT01', 'THPT Bình An', 'Công lập', 'Phường Đông Hòa, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT011', 'THPT Minh Khánh', 'Công lập', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '02800001001', 'thpt011@truong.example', 'Hoạt động'),
('THPT012', 'THPT Nam Vân', 'Công lập', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '02800001002', 'thpt012@truong.example', 'Hoạt động'),
('THPT013', 'THPT Phú Lâm', 'Công lập', 'Phường Phú Lâm, TP. Hồ Chí Minh', '02800001003', 'thpt013@truong.example', 'Hoạt động'),
('THPT014', 'THPT Tân Thới Nhất', 'Công lập', 'Đường Phan Văn Hớn, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT02', 'THPT Hòa Bình', 'Công lập', 'Phường Bình Hòa, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT03', 'THPT Tân An', 'Công lập', 'Phường Phú An, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT04', 'THPT An Phú', 'Công lập', 'Phường An Phú, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT05', 'THPT Phú An', 'Công lập', 'Phường Phú An, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT06', 'THPT Lê Quý Đôn', 'Công lập', 'Phường An Khánh, TP. Hồ Chí Minh', '0280000601', 'lequydon@example.com', 'Hoạt động'),
('THPT07', 'THPT Nguyễn Trãi', 'Công lập', 'Phường Đông Hòa, TP. Hồ Chí Minh', '0280000602', 'nguyentrai@example.com', 'Hoạt động'),
('THPT08', 'THPT Trần Hưng Đạo', 'Công lập', 'Phường Tân Sơn Nhất, TP. Hồ Chí Minh', '0280000603', 'tranhungdao@example.com', 'Hoạt động'),
('THPT09', 'THPT Nguyễn Du', 'Công lập', 'Phường Bình Phú, TP. Hồ Chí Minh', '0280000604', 'nguyendu@example.com', 'Hoạt động'),
('THPT10', 'THPT Phan Chu Trinh', 'Công lập', 'Phường Phú An, TP. Hồ Chí Minh', '0280000605', 'phanchutrinh@example.com', 'Hoạt động');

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
  ADD PRIMARY KEY (`maKyTuyenSinh`),
  ADD UNIQUE KEY `uq_kytuyensinh_nam` (`namTuyenSinh`);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `hosotuyensinh`
--
ALTER TABLE `hosotuyensinh`
  MODIFY `soHoSo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;

--
-- AUTO_INCREMENT cho bảng `loinhapexcel`
--
ALTER TABLE `loinhapexcel`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `nhatkyhethong`
--
ALTER TABLE `nhatkyhethong`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `soTaiKhoan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=136;

--
-- AUTO_INCREMENT cho bảng `thisinh`
--
ALTER TABLE `thisinh`
  MODIFY `soThiSinh` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;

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
