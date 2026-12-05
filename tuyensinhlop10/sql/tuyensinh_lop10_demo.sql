-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 05, 2026 lúc 06:34 PM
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
('BT079', 'HS061', 'KY2026', 'TOAN', 'PT007', '2026-11-30', '104001', 4.50, 'Đã chấm'),
('BT080', 'HS061', 'KY2026', 'VAN', 'PT007', '2026-11-30', '104001', 5.75, 'Đã chấm'),
('BT081', 'HS061', 'KY2026', 'ANH', 'PT007', '2026-12-01', '104001', 5.25, 'Đã chấm'),
('BT082', 'HS062', 'KY2026', 'TOAN', 'PT008', '2026-11-30', '104002', 7.75, 'Đã chấm'),
('BT083', 'HS062', 'KY2026', 'VAN', 'PT008', '2026-11-30', '104002', 7.25, 'Đã chấm'),
('BT084', 'HS062', 'KY2026', 'ANH', 'PT008', '2026-12-01', '104002', 8.00, 'Đã chấm'),
('BT085', 'HS063', 'KY2026', 'TOAN', 'PT007', '2026-11-30', '104003', 8.00, 'Đã chấm'),
('BT086', 'HS063', 'KY2026', 'VAN', 'PT007', '2026-11-30', '104003', 7.75, 'Đã chấm'),
('BT087', 'HS063', 'KY2026', 'ANH', 'PT007', '2026-12-01', '104003', 7.50, 'Đã chấm'),
('BT088', 'HS064', 'KY2026', 'TOAN', 'PT008', '2026-11-30', '104004', 6.50, 'Đã chấm'),
('BT089', 'HS064', 'KY2026', 'VAN', 'PT008', '2026-11-30', '104004', 6.25, 'Đã chấm'),
('BT090', 'HS064', 'KY2026', 'ANH', 'PT008', '2026-12-01', '104004', 6.75, 'Đã chấm'),
('BT091', 'HS065', 'KY2026', 'TOAN', 'PT007', '2026-11-30', '104005', 7.25, 'Đã chấm'),
('BT092', 'HS065', 'KY2026', 'VAN', 'PT007', '2026-11-30', '104005', 8.00, 'Đã chấm'),
('BT093', 'HS065', 'KY2026', 'ANH', 'PT007', '2026-12-01', '104005', 7.50, 'Đã chấm'),
('BT094', 'HS066', 'KY2026', 'TOAN', 'PT008', '2026-11-30', '104006', 8.75, 'Đã chấm'),
('BT095', 'HS066', 'KY2026', 'VAN', 'PT008', '2026-11-30', '104006', 8.25, 'Đã chấm'),
('BT096', 'HS066', 'KY2026', 'ANH', 'PT008', '2026-12-01', '104006', 8.50, 'Đã chấm'),
('BT097', 'HS067', 'KY2026', 'TOAN', 'PT007', '2026-11-30', '104007', 6.25, 'Đã chấm'),
('BT098', 'HS067', 'KY2026', 'VAN', 'PT007', '2026-11-30', '104007', 7.25, 'Đã chấm'),
('BT099', 'HS067', 'KY2026', 'ANH', 'PT007', '2026-12-01', '104007', 6.75, 'Đã chấm'),
('BT100', 'HS068', 'KY2026', 'TOAN', 'PT008', '2026-11-30', '104008', 5.25, 'Đã chấm'),
('BT101', 'HS068', 'KY2026', 'VAN', 'PT008', '2026-11-30', '104008', 6.50, 'Đã chấm'),
('BT102', 'HS068', 'KY2026', 'ANH', 'PT008', '2026-12-01', '104008', 6.00, 'Đã chấm'),
('BT103', 'HS069', 'KY2026', 'TOAN', 'PT007', '2026-11-30', '104009', 4.50, 'Đã chấm'),
('BT104', 'HS069', 'KY2026', 'VAN', 'PT007', '2026-11-30', '104009', 5.75, 'Đã chấm'),
('BT105', 'HS069', 'KY2026', 'ANH', 'PT007', '2026-12-01', '104009', 5.25, 'Đã chấm'),
('BT106', 'HS070', 'KY2026', 'TOAN', 'PT008', '2026-11-30', '104010', 7.75, 'Đã chấm'),
('BT107', 'HS070', 'KY2026', 'VAN', 'PT008', '2026-11-30', '104010', 7.25, 'Đã chấm'),
('BT108', 'HS070', 'KY2026', 'ANH', 'PT008', '2026-12-01', '104010', 8.00, 'Đã chấm'),
('BT109', 'HS071', 'KY2026', 'TOAN', 'PT007', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT110', 'HS071', 'KY2026', 'VAN', 'PT007', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT111', 'HS071', 'KY2026', 'ANH', 'PT007', '2026-12-01', NULL, NULL, 'Vắng thi'),
('BT112', 'HS073', 'KY2026', 'TOAN', 'PT009', '2026-11-30', '105001', 7.75, 'Đã chấm'),
('BT113', 'HS073', 'KY2026', 'VAN', 'PT009', '2026-11-30', '105001', NULL, 'Chưa chấm'),
('BT114', 'HS073', 'KY2026', 'ANH', 'PT009', '2026-12-01', '105001', NULL, 'Chưa chấm'),
('BT115', 'HS074', 'KY2026', 'TOAN', 'PT010', '2026-11-30', '105002', NULL, 'Chưa chấm'),
('BT116', 'HS074', 'KY2026', 'VAN', 'PT010', '2026-11-30', '105002', NULL, 'Chưa chấm'),
('BT117', 'HS074', 'KY2026', 'ANH', 'PT010', '2026-12-01', '105002', NULL, 'Chưa chấm'),
('BT118', 'HS075', 'KY2026', 'TOAN', 'PT009', '2026-11-30', '105003', NULL, 'Chưa chấm'),
('BT119', 'HS075', 'KY2026', 'VAN', 'PT009', '2026-11-30', '105003', NULL, 'Chưa chấm'),
('BT120', 'HS075', 'KY2026', 'ANH', 'PT009', '2026-12-01', '105003', 6.75, 'Đã chấm'),
('BT121', 'HS076', 'KY2026', 'TOAN', 'PT010', '2026-11-30', '105004', NULL, 'Chưa chấm'),
('BT122', 'HS076', 'KY2026', 'VAN', 'PT010', '2026-11-30', '105004', 8.00, 'Đã chấm'),
('BT123', 'HS076', 'KY2026', 'ANH', 'PT010', '2026-12-01', '105004', NULL, 'Chưa chấm'),
('BT124', 'HS077', 'KY2026', 'TOAN', 'PT009', '2026-11-30', '105005', 8.75, 'Đã chấm'),
('BT125', 'HS077', 'KY2026', 'VAN', 'PT009', '2026-11-30', '105005', NULL, 'Chưa chấm'),
('BT126', 'HS077', 'KY2026', 'ANH', 'PT009', '2026-12-01', '105005', NULL, 'Chưa chấm'),
('BT127', 'HS078', 'KY2026', 'TOAN', 'PT010', '2026-11-30', '105006', NULL, 'Chưa chấm'),
('BT128', 'HS078', 'KY2026', 'VAN', 'PT010', '2026-11-30', '105006', NULL, 'Chưa chấm'),
('BT129', 'HS078', 'KY2026', 'ANH', 'PT010', '2026-12-01', '105006', NULL, 'Chưa chấm'),
('BT130', 'HS079', 'KY2026', 'TOAN', 'PT009', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT131', 'HS079', 'KY2026', 'VAN', 'PT009', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT132', 'HS079', 'KY2026', 'ANH', 'PT009', '2026-12-01', '105007', 6.00, 'Đã chấm'),
('BT133', 'HS080', 'KY2026', 'TOAN', 'PT010', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT134', 'HS080', 'KY2026', 'VAN', 'PT010', '2026-11-30', '105008', 5.75, 'Đã chấm'),
('BT135', 'HS080', 'KY2026', 'ANH', 'PT010', '2026-12-01', NULL, NULL, 'Chưa chấm'),
('BT136', 'HS081', 'KY2026', 'TOAN', 'PT009', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT137', 'HS081', 'KY2026', 'VAN', 'PT009', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT138', 'HS081', 'KY2026', 'ANH', 'PT009', '2026-12-01', NULL, NULL, 'Vắng thi'),
('BT139', 'HS113', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'P5566B1FD465E4E40', 7.75, 'Đã chấm'),
('BT140', 'HS113', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'PA5CCC82CEBDFBC94', NULL, 'Chưa chấm'),
('BT141', 'HS113', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'P0B61C1E7F51ECD7D', NULL, 'Chưa chấm'),
('BT142', 'HS114', 'KY2026', 'TOAN', 'PT014', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT143', 'HS114', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'PE025A0633484C969', NULL, 'Chưa chấm'),
('BT144', 'HS114', 'KY2026', 'ANH', 'PT014', '2026-12-01', NULL, NULL, 'Chưa chấm'),
('BT145', 'HS115', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'PA7CF868AA018752F', NULL, 'Chưa chấm'),
('BT146', 'HS115', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'PC08DF783F6CB0141', NULL, 'Chưa chấm'),
('BT147', 'HS115', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'PBDAFADE8B8694E65', 9.25, 'Đã chấm'),
('BT148', 'HS116', 'KY2026', 'TOAN', 'PT014', '2026-11-30', 'P8D9BB013C19070B3', NULL, 'Chưa chấm'),
('BT149', 'HS116', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'P94A034D5894EE063', 5.00, 'Đã chấm'),
('BT150', 'HS116', 'KY2026', 'ANH', 'PT014', '2026-12-01', 'P1159A0A1C7802B2A', NULL, 'Chưa chấm'),
('BT151', 'HS117', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'PBAA3AFFECCF437F1', 6.50, 'Đã chấm'),
('BT152', 'HS117', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'P18EDF7D0C3C11E63', NULL, 'Chưa chấm'),
('BT153', 'HS117', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'P30B2295B46BFEE03', NULL, 'Chưa chấm'),
('BT154', 'HS118', 'KY2026', 'TOAN', 'PT014', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT155', 'HS118', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'PBA40E3137A3D3598', NULL, 'Chưa chấm'),
('BT156', 'HS118', 'KY2026', 'ANH', 'PT014', '2026-12-01', NULL, NULL, 'Chưa chấm'),
('BT157', 'HS119', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'P6C34102B372250C4', NULL, 'Chưa chấm'),
('BT158', 'HS119', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'PDE85555B8CD44670', NULL, 'Chưa chấm'),
('BT159', 'HS119', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'PAEAEF19A74F49D18', 10.00, 'Đã chấm'),
('BT160', 'HS120', 'KY2026', 'TOAN', 'PT014', '2026-11-30', 'P5B09F72DC32689C5', NULL, 'Chưa chấm'),
('BT161', 'HS120', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'P54558FBFCEEE6AE7', 4.50, 'Đã chấm'),
('BT162', 'HS120', 'KY2026', 'ANH', 'PT014', '2026-12-01', 'PFB42A358DB676665', NULL, 'Chưa chấm'),
('BT163', 'HS121', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'PF1A7445A3E314733', 8.00, 'Đã chấm'),
('BT164', 'HS121', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'PD3EDDDF8C72365C3', NULL, 'Chưa chấm'),
('BT165', 'HS121', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'P5BF1D3967E88C285', NULL, 'Chưa chấm'),
('BT166', 'HS122', 'KY2026', 'TOAN', 'PT014', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT167', 'HS122', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'P616086848249F993', NULL, 'Chưa chấm'),
('BT168', 'HS122', 'KY2026', 'ANH', 'PT014', '2026-12-01', NULL, NULL, 'Chưa chấm'),
('BT169', 'HS123', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'P95B5F08A4B7567D8', NULL, 'Chưa chấm'),
('BT170', 'HS123', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'P4A1100A8975C7D30', NULL, 'Chưa chấm'),
('BT171', 'HS123', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'P5F4A6BDEF2D0E302', 7.00, 'Đã chấm'),
('BT172', 'HS124', 'KY2026', 'TOAN', 'PT014', '2026-11-30', 'P54982F957002E774', NULL, 'Chưa chấm'),
('BT173', 'HS124', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'PDDE6EBE03C309F30', 6.25, 'Đã chấm'),
('BT174', 'HS124', 'KY2026', 'ANH', 'PT014', '2026-12-01', 'P3001F15BE11FB3DF', NULL, 'Chưa chấm'),
('BT175', 'HS125', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'P43B19657833F07D0', 7.00, 'Đã chấm'),
('BT176', 'HS125', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'P2B5760C291F761F3', NULL, 'Chưa chấm'),
('BT177', 'HS125', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'PCC3B3E2A1120636C', NULL, 'Chưa chấm'),
('BT178', 'HS126', 'KY2026', 'TOAN', 'PT014', '2026-11-30', NULL, NULL, 'Chưa chấm'),
('BT179', 'HS126', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'PB4C0D3FB77FB1CCB', NULL, 'Chưa chấm'),
('BT180', 'HS126', 'KY2026', 'ANH', 'PT014', '2026-12-01', NULL, NULL, 'Chưa chấm'),
('BT181', 'HS127', 'KY2026', 'TOAN', 'PT013', '2026-11-30', 'PDE5318C364E26042', NULL, 'Chưa chấm'),
('BT182', 'HS127', 'KY2026', 'VAN', 'PT013', '2026-11-30', 'PA83425EB612E1E57', NULL, 'Chưa chấm'),
('BT183', 'HS127', 'KY2026', 'ANH', 'PT013', '2026-12-01', 'P7D3E40184ACAA21D', 8.25, 'Đã chấm'),
('BT184', 'HS128', 'KY2026', 'TOAN', 'PT014', '2026-11-30', 'PB6147AA69A51F110', NULL, 'Chưa chấm'),
('BT185', 'HS128', 'KY2026', 'VAN', 'PT014', '2026-11-30', 'P25111849CD04D6B3', 6.75, 'Đã chấm'),
('BT186', 'HS128', 'KY2026', 'ANH', 'PT014', '2026-12-01', 'P45DECA7DD19C853A', NULL, 'Chưa chấm'),
('BT187', 'HS129', 'KY2026', 'TOAN', 'PT013', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT188', 'HS129', 'KY2026', 'VAN', 'PT013', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT189', 'HS129', 'KY2026', 'ANH', 'PT013', '2026-12-01', NULL, NULL, 'Vắng thi'),
('BT190', 'HS131', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'PF7F7D6C113C9922C', 7.75, 'Đã chấm'),
('BT191', 'HS131', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PF08EF7B681490741', 7.00, 'Đã chấm'),
('BT192', 'HS131', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'PDF81506155107B70', 7.50, 'Đã chấm'),
('BT193', 'HS132', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P843E031000CC14CF', 7.25, 'Đã chấm'),
('BT194', 'HS132', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PDA8A3C6A3DA1B901', 7.50, 'Đã chấm'),
('BT195', 'HS132', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P98AED2B731A96093', 6.75, 'Đã chấm'),
('BT196', 'HS133', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P5D51F8ECA35AEF06', 9.00, 'Đã chấm'),
('BT197', 'HS133', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PB78CA4A0BF147AC3', 9.75, 'Đã chấm'),
('BT198', 'HS133', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P0EE7ED398F827770', 9.25, 'Đã chấm'),
('BT199', 'HS134', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P5312511543313341', 4.50, 'Đã chấm'),
('BT200', 'HS134', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P7730C51EEA154923', 5.00, 'Đã chấm'),
('BT201', 'HS134', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P385BAC7921A709CF', 5.75, 'Đã chấm'),
('BT202', 'HS135', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'PFB3F7EC438250250', 6.50, 'Đã chấm'),
('BT203', 'HS135', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P916648BF4C758930', 7.00, 'Đã chấm'),
('BT204', 'HS135', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'PA8DD2FDCBBB72037', 6.25, 'Đã chấm'),
('BT205', 'HS136', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P39559DAFA65846FB', 6.75, 'Đã chấm'),
('BT206', 'HS136', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P1FB60ED40CA6EAA5', 6.00, 'Đã chấm'),
('BT207', 'HS136', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P485045A51C3F7794', 5.25, 'Đã chấm'),
('BT208', 'HS137', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'PBBCF7069025A4574', 10.00, 'Đã chấm'),
('BT209', 'HS137', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PD309B684C54BE6FF', 9.75, 'Đã chấm'),
('BT210', 'HS137', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P55C935DEF476707D', 10.00, 'Đã chấm'),
('BT211', 'HS138', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P22EC217E8596DB1E', 3.75, 'Đã chấm'),
('BT212', 'HS138', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P99D38276AA92BC2D', 4.50, 'Đã chấm'),
('BT213', 'HS138', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'PE7D82FE0C81A1778', 5.75, 'Đã chấm'),
('BT214', 'HS139', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P91E522FFC1214536', 8.00, 'Đã chấm'),
('BT215', 'HS139', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P849120F7243B9D72', 7.25, 'Đã chấm'),
('BT216', 'HS139', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P204932E1E59831F4', 7.75, 'Đã chấm'),
('BT217', 'HS140', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P9F095B649A1321E2', 6.50, 'Đã chấm'),
('BT218', 'HS140', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P79242003A3887EDF', 5.75, 'Đã chấm'),
('BT219', 'HS140', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P096FD2649091FB5D', 6.25, 'Đã chấm'),
('BT220', 'HS141', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P5A5EF1F5FFD58893', 7.50, 'Đã chấm'),
('BT221', 'HS141', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PE334E2CE8B47D34E', 7.75, 'Đã chấm'),
('BT222', 'HS141', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P8528A15203C75539', 7.00, 'Đã chấm'),
('BT223', 'HS142', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P664592F0578241DA', 5.50, 'Đã chấm'),
('BT224', 'HS142', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P7359B08FB9ADF672', 6.25, 'Đã chấm'),
('BT225', 'HS142', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P520140CACEB2C8D6', 5.75, 'Đã chấm'),
('BT226', 'HS143', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P471621519BAC36CA', 7.00, 'Đã chấm'),
('BT227', 'HS143', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PB66F47C1086D92CD', 7.50, 'Đã chấm'),
('BT228', 'HS143', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P9F63DC0AFF0207B3', 8.25, 'Đã chấm'),
('BT229', 'HS144', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P40FF5F2D0DCC7BCA', 5.00, 'Đã chấm'),
('BT230', 'HS144', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PE181CC7F69D234E2', 5.50, 'Đã chấm'),
('BT231', 'HS144', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'PBD030468264505D7', 4.75, 'Đã chấm'),
('BT232', 'HS145', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'PA1BC6FA7C21DAFE3', 9.75, 'Đã chấm'),
('BT233', 'HS145', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'P3C2EA543FF5B42AF', 9.00, 'Đã chấm'),
('BT234', 'HS145', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'PF1BB8EB156298F95', 8.25, 'Đã chấm'),
('BT235', 'HS146', 'KY2026', 'TOAN', 'PT015', '2026-11-30', 'P4A412EDC8C7C9CE9', 7.25, 'Đã chấm'),
('BT236', 'HS146', 'KY2026', 'VAN', 'PT015', '2026-11-30', 'PD4AC7339F2CCE005', 6.75, 'Đã chấm'),
('BT237', 'HS146', 'KY2026', 'ANH', 'PT015', '2026-12-01', 'P8B6F3F80D48A2A4B', 7.00, 'Đã chấm'),
('BT238', 'HS147', 'KY2026', 'TOAN', 'PT015', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT239', 'HS147', 'KY2026', 'VAN', 'PT015', '2026-11-30', NULL, NULL, 'Vắng thi'),
('BT240', 'HS147', 'KY2026', 'ANH', 'PT015', '2026-12-01', NULL, NULL, 'Vắng thi'),
('BT241', 'HS149', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'P5F7956140B142B20', 7.75, 'Đã chấm'),
('BT242', 'HS149', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'P6A480DEBF92C06B7', 7.00, 'Đã chấm'),
('BT243', 'HS149', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'PDC3FD547AEEFCA01', 7.50, 'Đã chấm'),
('BT244', 'HS150', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'P7578BA2B0C6D3210', 7.25, 'Đã chấm'),
('BT245', 'HS150', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'PD7902CCFBDD12B62', 7.50, 'Đã chấm'),
('BT246', 'HS150', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'PD12A009694A31630', 6.75, 'Đã chấm'),
('BT247', 'HS151', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'P539AB79475E18364', 9.00, 'Đã chấm'),
('BT248', 'HS151', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'PCA66228F5FB5CB9D', 9.75, 'Đã chấm'),
('BT249', 'HS151', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'P58EB849B766B459C', 9.25, 'Đã chấm'),
('BT250', 'HS152', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'P151DCE3A4374BDD9', 4.50, 'Đã chấm'),
('BT251', 'HS152', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'P55CCBE13FF453F13', 5.00, 'Đã chấm'),
('BT252', 'HS152', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'PD6C1C2CC7BD3D3EA', 5.75, 'Đã chấm'),
('BT253', 'HS153', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'PEA98A1301757C0BC', 6.50, 'Đã chấm'),
('BT254', 'HS153', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'P8C146658FD121480', 7.00, 'Đã chấm'),
('BT255', 'HS153', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'P622F1501973570B6', 6.25, 'Đã chấm'),
('BT256', 'HS154', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'PADE0B27091BADC78', 6.75, 'Đã chấm'),
('BT257', 'HS154', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'P3C9995C81072CCA1', 6.00, 'Đã chấm'),
('BT258', 'HS154', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'P2D97E8244D3D1C3C', 5.25, 'Đã chấm'),
('BT259', 'HS155', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'PF38A31C2F9EA11A3', 10.00, 'Đã chấm'),
('BT260', 'HS155', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'PB9EC601805BD39D9', 9.75, 'Đã chấm'),
('BT261', 'HS155', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'PED0C89B6985380E3', 10.00, 'Đã chấm'),
('BT262', 'HS156', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'P3A57AAEB5B4F5506', 3.75, 'Đã chấm'),
('BT263', 'HS156', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'PF266890272D0C9EE', 4.50, 'Đã chấm'),
('BT264', 'HS156', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'P836C5E36865B814D', 5.25, 'Đã chấm'),
('BT265', 'HS157', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'PBDEBE4C62192B51C', 8.00, 'Đã chấm'),
('BT266', 'HS157', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'P81C1536D2018CFBF', 7.25, 'Đã chấm'),
('BT267', 'HS157', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'P2DC047CC1215C237', 7.75, 'Đã chấm'),
('BT268', 'HS158', 'KY2025', 'TOAN', 'PT016', '2025-06-06', 'PE5D627DCC62DE48D', 6.50, 'Đã chấm'),
('BT269', 'HS158', 'KY2025', 'VAN', 'PT016', '2025-06-06', 'PCD131A3A2EBCA336', 5.75, 'Đã chấm'),
('BT270', 'HS158', 'KY2025', 'ANH', 'PT016', '2025-06-07', 'P5D7E70AC2BAE5618', 6.25, 'Đã chấm'),
('BT271', 'HS159', 'KY2025', 'TOAN', 'PT016', '2025-06-06', NULL, NULL, 'Vắng thi'),
('BT272', 'HS159', 'KY2025', 'VAN', 'PT016', '2025-06-06', NULL, NULL, 'Vắng thi'),
('BT273', 'HS159', 'KY2025', 'ANH', 'PT016', '2025-06-07', NULL, NULL, 'Vắng thi'),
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
) ;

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
('CT013', 'KY2026', 'THPT011', 240, 260, 'Đang áp dụng'),
('CT014', 'KY2026', 'THPT012', 205, 230, 'Đang áp dụng'),
('CT015', 'KY2026', 'THPT013', 180, 210, 'Đang áp dụng'),
('CT016', 'KY2027', 'THPT011', 240, 260, 'Đang áp dụng'),
('CT017', 'KY2027', 'THPT012', 205, 230, 'Đang áp dụng'),
('CT018', 'KY2027', 'THPT013', 180, 210, 'Đang áp dụng'),
('CT019', 'KY2026', 'THPT014', 225, 315, 'Đang áp dụng'),
('CT020', 'KY2027', 'THPT014', 270, 315, 'Đang áp dụng'),
('CT021', 'KY2024', 'THPT014', 185, 200, 'Đang áp dụng'),
('CT022', 'KY2024', 'THPT01', 165, 180, 'Đang áp dụng'),
('CT023', 'KY2025', 'THPT014', 185, 200, 'Đang áp dụng'),
('CT024', 'KY2025', 'THPT01', 165, 180, 'Đang áp dụng'),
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
('DT003', 'KY2026', 'THPT011', 'THPT Minh Khánh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 2, 'Hoạt động'),
('DT005', 'KY2026', 'THPT012', 'THPT Nam Vân', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 3, 'Hoạt động'),
('DT006', 'KY2027', 'THPT011', 'THPT Minh Khánh', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', 2, 'Hoạt động'),
('DT007', 'KY2026', 'THPT013', 'Điểm thi THPT Phú Lâm', 'Phường Phú Lâm, TP. Hồ Chí Minh', 4, 'Hoạt động'),
('DT009', 'KY2025', 'THPT012', 'Điểm thi THPT Nam Vân', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', 1, 'Hoạt động'),
('KY2026', 'KY2026', 'THPT01', 'THPT Bình An', 'Phường Đông Hòa, TP. Hồ Chí Minh', 1, 'Hoạt động');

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
('PK003', 'BT079', '2026-12-03 10:00:00', 'Đề nghị đối chiếu điểm phần tự luận với đáp án công bố.', 'Đã gửi', 4.50),
('PK004', 'BT082', '2026-12-03 10:00:00', 'Đề nghị kiểm tra lại điểm bài thi môn Toán.', 'Đã tiếp nhận', 7.75),
('PK005', 'BT085', '2026-12-03 10:00:00', 'Đề nghị rà soát điểm các câu ở phần hình học.', 'Đang chấm', 8.00),
('PK006', 'BT088', '2026-12-03 10:00:00', 'Đề nghị kiểm tra lại kết quả môn Toán.', 'Từ chối', 6.50),
('PK007', 'BT193', '2026-12-03 09:10:00', 'Em đề nghị kiểm tra lại điểm phần trình bày ở câu hình học.', 'Đã gửi', 7.25),
('PK008', 'BT197', '2026-12-03 09:10:00', 'Em muốn đối chiếu điểm phần đọc hiểu và phần nghị luận.', 'Đã gửi', 9.75),
('PK009', 'BT201', '2026-12-03 09:10:00', 'Em đề nghị rà soát đáp án phần đọc hiểu và cách cộng điểm.', 'Đã tiếp nhận', 5.75),
('PK010', 'BT202', '2026-12-03 09:10:00', 'Em muốn kiểm tra lại điểm các ý trong bài toán thực tế.', 'Đã tiếp nhận', 6.50),
('PK011', 'BT205', '2026-12-03 09:10:00', 'Em đề nghị xem lại điểm phần giải phương trình.', 'Đang chấm', 6.75),
('PK012', 'BT209', '2026-12-03 09:10:00', 'Em đề nghị kiểm tra cách cộng điểm của hai phần trong bài thi.', 'Đang chấm', 9.75),
('PK013', 'BT213', '2026-12-03 09:10:00', 'Em đề nghị kiểm tra lại điểm phần viết lại câu.', 'Đã hoàn thành', 5.25),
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

--
-- Đang đổ dữ liệu cho bảng `dotnhapexcel`
--

INSERT INTO `dotnhapexcel` (`id`, `maKyTuyenSinh`, `maTaiKhoan`, `loaiNhap`, `tenFile`, `tongDong`, `soDongThanhCong`, `ngayNhap`) VALUES
(1, 'KY2026', 'TK01', 'Hồ sơ', 'Mau_20_ho_so_thi_sinh_2027_Moi.xlsx', 20, 20, '2026-12-05 01:57:23'),
(2, 'KY2024', 'TK7584158964830998', 'Hồ sơ', 'Danh_sach_ho_so_KY2024.xlsx', 14, 12, '2024-04-15 08:15:00'),
(3, 'KY2025', 'TK7584158964830998', 'Hồ sơ', 'Danh_sach_ho_so_KY2025.xlsx', 18, 16, '2025-04-15 08:15:00'),
(4, 'KY2026', 'TK7584158964830998', 'Hồ sơ', 'Danh_sach_ho_so_KY2026B.xlsx', 14, 12, '2026-12-02 08:15:00'),
(5, 'KY2026', 'TK7584158964830998', 'Hồ sơ', 'Danh_sach_ho_so_KY2026C.xlsx', 14, 12, '2026-10-17 08:15:00'),
(6, 'KY2026', 'TK7584158964830998', 'Hồ sơ', 'Danh_sach_ho_so_KY2026D.xlsx', 12, 10, '2026-10-24 08:15:00'),
(7, 'KY2027', 'TK7584158964830998', 'Hồ sơ', 'Danh_sach_ho_so_KY2027.xlsx', 8, 6, '2026-12-05 08:15:00'),
(10, 'KY2024', 'TK01', 'Hồ sơ', 'Danh_sach_ho_so_bo_sung_KY2024.xlsx', 7, 7, '2024-04-16 08:30:00'),
(11, 'KY2025', 'TK01', 'Hồ sơ', 'Danh_sach_ho_so_bo_sung_KY2025.xlsx', 7, 7, '2025-04-16 08:30:00');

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
('HD4EFAB5E9CCF4CF66', 'KY2026', 'Năm học 2026 - 2027', 'Coi thi', '2026-12-05', 'Đang hoạt động'),
('HDCH001', 'KY2024', 'Hội đồng chấm thi KY2024', 'Chấm thi', '2024-06-07', 'Ngừng hoạt động'),
('HDCH002', 'KY2025', 'Hội đồng chấm thi KY2025', 'Chấm thi', '2025-06-07', 'Ngừng hoạt động'),
('HDCH003', 'KY2026', 'Hội đồng chấm thi KY2026B', 'Chấm thi', '2026-12-05', 'Đang hoạt động'),
('HDCH004', 'KY2026', 'Hội đồng chấm thi KY2026C', 'Chấm thi', '2026-11-22', 'Đang hoạt động'),
('HDCH005', 'KY2026', 'Hội đồng chấm thi KY2026D', 'Chấm thi', '2026-12-01', 'Đang hoạt động'),
('HDCT001', 'KY2024', 'Hội đồng coi thi KY2024', 'Coi thi', '2024-06-02', 'Ngừng hoạt động'),
('HDCT002', 'KY2025', 'Hội đồng coi thi KY2025', 'Coi thi', '2025-06-02', 'Ngừng hoạt động'),
('HDCT003', 'KY2026', 'Hội đồng coi thi KY2026B', 'Coi thi', '2026-12-05', 'Đang hoạt động'),
('HDCT004', 'KY2026', 'Hội đồng coi thi KY2026C', 'Coi thi', '2026-11-17', 'Đang hoạt động'),
('HDCT005', 'KY2026', 'Hội đồng coi thi KY2026D', 'Coi thi', '2026-11-26', 'Đang hoạt động'),
('HDPK001', 'KY2024', 'Hội đồng phúc khảo KY2024', 'Phúc khảo', '2024-06-17', 'Ngừng hoạt động'),
('HDPK002', 'KY2025', 'Hội đồng phúc khảo KY2025', 'Phúc khảo', '2025-06-17', 'Ngừng hoạt động'),
('HDPK003', 'KY2026', 'Hội đồng phúc khảo KY2026B', 'Phúc khảo', '2026-12-05', 'Đang hoạt động'),
('HDPK004', 'KY2026', 'Hội đồng phúc khảo KY2026C', 'Phúc khảo', '2026-12-02', 'Đang hoạt động'),
('HDPK005', 'KY2026', 'Hội đồng phúc khảo KY2026D', 'Phúc khảo', '2026-12-05', 'Đang hoạt động'),
('HDRD001', 'KY2024', 'Hội đồng ra đề KY2024', 'Ra đề', '2024-04-15', 'Ngừng hoạt động'),
('HDRD002', 'KY2025', 'Hội đồng ra đề KY2025', 'Ra đề', '2025-04-15', 'Ngừng hoạt động'),
('HDRD003', 'KY2026', 'Hội đồng ra đề KY2026B', 'Ra đề', '2026-12-02', 'Đang hoạt động'),
('HDRD004', 'KY2026', 'Hội đồng ra đề KY2026C', 'Ra đề', '2026-10-17', 'Đang hoạt động'),
('HDRD005', 'KY2026', 'Hội đồng ra đề KY2026D', 'Ra đề', '2026-10-24', 'Đang hoạt động'),
('HDRD006', 'KY2027', 'Hội đồng ra đề KY2027', 'Ra đề', '2026-12-05', 'Đang hoạt động');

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
('HS021', 'TS021', 'KY2024', 'THCS004', 'PT001', '240001', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 21),
('HS022', 'TS022', 'KY2024', 'THCS005', 'PT002', '240002', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 22),
('HS023', 'TS023', 'KY2024', 'THCS006', 'PT001', '240003', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 23),
('HS024', 'TS024', 'KY2024', 'THCS004', 'PT002', '240004', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 24),
('HS025', 'TS025', 'KY2024', 'THCS005', 'PT001', '240005', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 25),
('HS026', 'TS026', 'KY2024', 'THCS006', 'PT002', '240006', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Phú Lâm', 'Đã xác nhận', 0.50, 'Dự thi', 1, 26),
('HS027', 'TS027', 'KY2024', 'THCS004', 'PT001', '240007', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 27),
('HS028', 'TS028', 'KY2024', 'THCS005', 'PT002', '240008', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 28),
('HS029', 'TS029', 'KY2024', 'THCS006', 'PT001', '240009', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 29),
('HS030', 'TS030', 'KY2024', 'THCS004', 'PT002', '240010', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 30),
('HS031', 'TS031', 'KY2024', 'THCS005', 'PT001', '240011', '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 0, 31),
('HS032', 'TS032', 'KY2024', 'THCS006', NULL, NULL, '2024-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Không dự thi', 0, 32),
('HS033', 'TS033', 'KY2025', 'THCS004', 'PT003', '250001', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 33),
('HS034', 'TS034', 'KY2025', 'THCS005', 'PT004', '250002', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 34),
('HS035', 'TS035', 'KY2025', 'THCS006', 'PT003', '250003', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 35),
('HS036', 'TS036', 'KY2025', 'THCS004', 'PT004', '250004', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 36),
('HS037', 'TS037', 'KY2025', 'THCS005', 'PT003', '250005', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 37),
('HS038', 'TS038', 'KY2025', 'THCS006', 'PT004', '250006', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Phú Lâm', 'Đã xác nhận', 0.50, 'Dự thi', 1, 38),
('HS039', 'TS039', 'KY2025', 'THCS004', 'PT003', '250007', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 39),
('HS040', 'TS040', 'KY2025', 'THCS005', 'PT004', '250008', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 40),
('HS041', 'TS041', 'KY2025', 'THCS006', 'PT003', '250009', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 41),
('HS042', 'TS042', 'KY2025', 'THCS004', 'PT004', '250010', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 42),
('HS043', 'TS043', 'KY2025', 'THCS005', 'PT003', '250011', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 43),
('HS044', 'TS044', 'KY2025', 'THCS006', 'PT004', '250012', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 44),
('HS045', 'TS045', 'KY2025', 'THCS004', 'PT003', '250013', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Bình Hưng Hòa', 'Đã xác nhận', 0.50, 'Dự thi', 1, 45),
('HS046', 'TS046', 'KY2025', 'THCS005', 'PT004', '250014', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 46),
('HS047', 'TS047', 'KY2025', 'THCS006', 'PT003', '250015', '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 0, 47),
('HS048', 'TS048', 'KY2025', 'THCS004', NULL, NULL, '2025-04-15 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-15 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Không dự thi', 0, 48),
('HS049', 'TS049', 'KY2026', 'THCS004', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 0, 49),
('HS049D6BA9E087B0AB', 'TS784B73BB94952AF1', 'KY2026', 'THCS01', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 1),
('HS050', 'TS050', 'KY2026', 'THCS005', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 0, 50),
('HS051', 'TS051', 'KY2026', 'THCS006', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Không dự thi', 0, 51),
('HS052', 'TS052', 'KY2026', 'THCS004', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 52),
('HS053', 'TS053', 'KY2026', 'THCS005', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 53),
('HS054', 'TS054', 'KY2026', 'THCS006', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 54),
('HS055', 'TS055', 'KY2026', 'THCS004', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 55),
('HS056', 'TS056', 'KY2026', 'THCS005', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 56),
('HS057', 'TS057', 'KY2026', 'THCS006', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 57),
('HS058', 'TS058', 'KY2026', 'THCS004', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 58),
('HS059', 'TS059', 'KY2026', 'THCS005', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 59),
('HS060', 'TS060', 'KY2026', 'THCS006', NULL, NULL, '2026-12-02 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-12-02 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 60),
('HS060B16F1B5D26252', 'TS4EB838ABA44ECA5A', 'KY2026', 'THCS03', NULL, NULL, '2026-12-05 01:57:23', 'Đã lập', NULL, NULL, NULL, 1, NULL, NULL, NULL, NULL, 0.00, 'Chưa đăng ký', 0, 2),
('HS061', 'TS061', 'KY2026', 'THCS004', 'PT007', '260012', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 61),
('HS062', 'TS062', 'KY2026', 'THCS005', 'PT008', '260013', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 62),
('HS063', 'TS063', 'KY2026', 'THCS006', 'PT007', '260014', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 63),
('HS064', 'TS064', 'KY2026', 'THCS004', 'PT008', '260015', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 64),
('HS065', 'TS065', 'KY2026', 'THCS005', 'PT007', '260016', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 65),
('HS066', 'TS066', 'KY2026', 'THCS006', 'PT008', '260017', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Phú Lâm', 'Đã xác nhận', 0.50, 'Dự thi', 1, 66),
('HS067', 'TS067', 'KY2026', 'THCS004', 'PT007', '260018', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 67),
('HS068', 'TS068', 'KY2026', 'THCS005', 'PT008', '260019', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 68),
('HS069', 'TS069', 'KY2026', 'THCS006', 'PT007', '260020', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 69),
('HS070', 'TS070', 'KY2026', 'THCS004', 'PT008', '260010', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 70),
('HS071', 'TS071', 'KY2026', 'THCS005', 'PT007', '260011', '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 0, 71),
('HS072', 'TS072', 'KY2026', 'THCS006', NULL, NULL, '2026-10-17 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-17 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Không dự thi', 0, 72),
('HS073', 'TS073', 'KY2026', 'THCS004', 'PT009', '260001', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 73),
('HS074', 'TS074', 'KY2026', 'THCS005', 'PT010', '260002', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 74),
('HS075', 'TS075', 'KY2026', 'THCS006', 'PT009', '260003', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 1, 75),
('HS076', 'TS076', 'KY2026', 'THCS004', 'PT010', '260004', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 76),
('HS077', 'TS077', 'KY2026', 'THCS005', 'PT009', '260005', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 77),
('HS078', 'TS078', 'KY2026', 'THCS006', 'PT010', '260006', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Diện ưu tiên theo hồ sơ', 'Phú Lâm', 'Đã xác nhận', 0.50, 'Dự thi', 1, 78),
('HS079', 'TS079', 'KY2026', 'THCS004', 'PT009', '260007', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 79),
('HS080', 'TS080', 'KY2026', 'THCS005', 'PT010', '260008', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Dự thi', 1, 80),
('HS081', 'TS081', 'KY2026', 'THCS006', 'PT009', '260009', '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Dự thi', 0, 81),
('HS082', 'TS082', 'KY2026', 'THCS004', NULL, NULL, '2026-10-24 08:15:00', 'Đã xác nhận', 'Đủ điều kiện', '2026-10-24 08:15:00', 'Đã đối chiếu học bạ và thông tin cư trú', 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Không dự thi', 0, 82),
('HS083', 'TS083', 'KY2027', 'THCS004', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 83),
('HS084', 'TS084', 'KY2027', 'THCS005', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 84),
('HS085', 'TS085', 'KY2027', 'THCS006', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 85),
('HS086', 'TS086', 'KY2027', 'THCS004', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Bình Hưng Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 86),
('HS087', 'TS087', 'KY2027', 'THCS005', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Tân Sơn Hòa', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 87),
('HS088', 'TS088', 'KY2027', 'THCS006', NULL, NULL, '2026-12-05 08:15:00', 'Đã lập', NULL, NULL, NULL, 1, 'Kết quả học tập lớp 9: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phú Lâm', 'Không áp dụng', 0.00, 'Chưa đăng ký', 0, 88),
('HS089', 'TS089', 'KY2026', 'THCS007', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 89),
('HS090', 'TS090', 'KY2026', 'THCS008', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 90),
('HS091', 'TS091', 'KY2026', 'THCS004', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 91),
('HS092', 'TS092', 'KY2026', 'THCS005', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 92),
('HS093', 'TS093', 'KY2026', 'THCS006', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Không dự thi', 0, 93),
('HS094', 'TS094', 'KY2026', 'THCS007', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 94),
('HS095', 'TS095', 'KY2026', 'THCS008', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 95),
('HS096', 'TS096', 'KY2026', 'THCS004', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 96),
('HS097', 'TS097', 'KY2026', 'THCS005', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 97),
('HS098', 'TS098', 'KY2026', 'THCS006', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 98),
('HS099', 'TS099', 'KY2026', 'THCS007', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 99),
('HS100', 'TS100', 'KY2026', 'THCS008', NULL, NULL, '2026-12-02 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 100),
('HS101', 'TS101', 'KY2026', 'THCS004', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 101),
('HS102', 'TS102', 'KY2026', 'THCS005', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 102),
('HS103', 'TS103', 'KY2026', 'THCS006', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 103),
('HS104', 'TS104', 'KY2026', 'THCS007', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 104),
('HS105', 'TS105', 'KY2026', 'THCS008', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Không dự thi', 0, 105),
('HS106', 'TS106', 'KY2026', 'THCS004', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 106),
('HS107', 'TS107', 'KY2026', 'THCS005', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 107),
('HS108', 'TS108', 'KY2026', 'THCS006', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 108),
('HS109', 'TS109', 'KY2026', 'THCS007', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 109),
('HS110', 'TS110', 'KY2026', 'THCS008', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 110),
('HS111', 'TS111', 'KY2026', 'THCS004', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Không dự thi', 0, 111),
('HS112', 'TS112', 'KY2026', 'THCS005', NULL, NULL, '2026-12-01 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 112),
('HS113', 'TS113', 'KY2026', 'THCS006', 'PT013', '26000113', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 113),
('HS114', 'TS114', 'KY2026', 'THCS007', 'PT014', '26000114', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 114),
('HS115', 'TS115', 'KY2026', 'THCS008', 'PT013', '26000115', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 115),
('HS116', 'TS116', 'KY2026', 'THCS004', 'PT014', '26000116', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 116),
('HS117', 'TS117', 'KY2026', 'THCS005', 'PT013', '26000117', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 117),
('HS118', 'TS118', 'KY2026', 'THCS006', 'PT014', '26000118', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 118),
('HS119', 'TS119', 'KY2026', 'THCS007', 'PT013', '26000119', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 119),
('HS120', 'TS120', 'KY2026', 'THCS008', 'PT014', '26000120', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 120),
('HS121', 'TS121', 'KY2026', 'THCS004', 'PT013', '26000121', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 121),
('HS122', 'TS122', 'KY2026', 'THCS005', 'PT014', '26000122', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 122),
('HS123', 'TS123', 'KY2026', 'THCS006', 'PT013', '26000123', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 123),
('HS124', 'TS124', 'KY2026', 'THCS007', 'PT014', '26000124', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 124),
('HS125', 'TS125', 'KY2026', 'THCS008', 'PT013', '26000125', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 125),
('HS126', 'TS126', 'KY2026', 'THCS004', 'PT014', '26000126', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 126),
('HS127', 'TS127', 'KY2026', 'THCS005', 'PT013', '26000127', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 127),
('HS128', 'TS128', 'KY2026', 'THCS006', 'PT014', '26000128', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 128),
('HS129', 'TS129', 'KY2026', 'THCS007', 'PT013', '26000129', '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 129),
('HS130', 'TS130', 'KY2026', 'THCS008', NULL, NULL, '2026-10-24 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Không dự thi', 0, 130),
('HS131', 'TS131', 'KY2026', 'THCS004', 'PT015', '26000131', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 131),
('HS132', 'TS132', 'KY2026', 'THCS005', 'PT015', '26000132', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 132),
('HS133', 'TS133', 'KY2026', 'THCS006', 'PT015', '26000133', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 133),
('HS134', 'TS134', 'KY2026', 'THCS007', 'PT015', '26000134', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 134),
('HS135', 'TS135', 'KY2026', 'THCS008', 'PT015', '26000135', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 135),
('HS136', 'TS136', 'KY2026', 'THCS004', 'PT015', '26000136', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 136),
('HS137', 'TS137', 'KY2026', 'THCS005', 'PT015', '26000137', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 137),
('HS138', 'TS138', 'KY2026', 'THCS006', 'PT015', '26000138', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 138),
('HS139', 'TS139', 'KY2026', 'THCS007', 'PT015', '26000139', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 139),
('HS140', 'TS140', 'KY2026', 'THCS008', 'PT015', '26000140', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 140),
('HS141', 'TS141', 'KY2026', 'THCS004', 'PT015', '26000141', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 141),
('HS142', 'TS142', 'KY2026', 'THCS005', 'PT015', '26000142', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 142),
('HS143', 'TS143', 'KY2026', 'THCS006', 'PT015', '26000143', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 143),
('HS144', 'TS144', 'KY2026', 'THCS007', 'PT015', '26000144', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 144),
('HS145', 'TS145', 'KY2026', 'THCS008', 'PT015', '26000145', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 145),
('HS146', 'TS146', 'KY2026', 'THCS004', 'PT015', '26000146', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 146),
('HS147', 'TS147', 'KY2026', 'THCS005', 'PT015', '26000147', '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 147),
('HS148', 'TS148', 'KY2026', 'THCS006', NULL, NULL, '2026-10-17 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Không dự thi', 0, 148),
('HS149', 'TS149', 'KY2025', 'THCS007', 'PT016', '25000149', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 149),
('HS150', 'TS150', 'KY2025', 'THCS008', 'PT016', '25000150', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 150),
('HS151', 'TS151', 'KY2025', 'THCS004', 'PT016', '25000151', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 151),
('HS152', 'TS152', 'KY2025', 'THCS005', 'PT016', '25000152', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 152),
('HS153', 'TS153', 'KY2025', 'THCS006', 'PT016', '25000153', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 153),
('HS154', 'TS154', 'KY2025', 'THCS007', 'PT016', '25000154', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 154),
('HS155', 'TS155', 'KY2025', 'THCS008', 'PT016', '25000155', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 155),
('HS156', 'TS156', 'KY2025', 'THCS004', 'PT016', '25000156', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 156),
('HS157', 'TS157', 'KY2025', 'THCS005', 'PT016', '25000157', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 157),
('HS158', 'TS158', 'KY2025', 'THCS006', 'PT016', '25000158', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 1, 158),
('HS159', 'TS159', 'KY2025', 'THCS007', 'PT016', '25000159', '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Dự thi', 0, 159),
('HS160', 'TS160', 'KY2025', 'THCS008', NULL, NULL, '2025-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Không dự thi', 0, 160),
('HS161', 'TS161', 'KY2027', 'THCS004', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 161),
('HS162', 'TS162', 'KY2027', 'THCS005', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 162),
('HS163', 'TS163', 'KY2027', 'THCS006', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 163),
('HS164', 'TS164', 'KY2027', 'THCS007', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 164),
('HS165', 'TS165', 'KY2027', 'THCS008', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 165),
('HS166', 'TS166', 'KY2027', 'THCS004', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 166),
('HS167', 'TS167', 'KY2027', 'THCS005', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 167),
('HS168', 'TS168', 'KY2027', 'THCS006', NULL, NULL, '2027-04-15 07:30:00', 'Đã lập', NULL, NULL, NULL, 1, 'Hoàn thành chương trình THCS', NULL, 'TP. Hồ Chí Minh', NULL, 0.00, 'Chưa đăng ký', 0, 168),
('HS169', 'TS169', 'KY2024', 'THCS004', 'PT001', '249001', '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 169),
('HS170', 'TS170', 'KY2024', 'THCS005', 'PT002', '249002', '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 170),
('HS171', 'TS171', 'KY2024', 'THCS006', 'PT001', '249003', '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 1, 171),
('HS172', 'TS172', 'KY2024', 'THCS004', 'PT002', '249004', '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 172),
('HS173', 'TS173', 'KY2024', 'THCS005', 'PT001', '249005', '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 173),
('HS174', 'TS174', 'KY2024', 'THCS006', 'PT002', '249006', '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 0, 174),
('HS175', 'TS175', 'KY2024', 'THCS004', NULL, NULL, '2024-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2024-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Không dự thi', 0, 175),
('HS176', 'TS176', 'KY2025', 'THCS004', 'PT003', '259001', '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 176),
('HS177', 'TS177', 'KY2025', 'THCS005', 'PT004', '259002', '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 177),
('HS178', 'TS178', 'KY2025', 'THCS006', 'PT003', '259003', '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 1, 178),
('HS179', 'TS179', 'KY2025', 'THCS004', 'PT004', '259004', '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Dự thi', 1, 179),
('HS180', 'TS180', 'KY2025', 'THCS005', 'PT003', '259005', '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 12, quận 6', 'Không áp dụng', 0.00, 'Dự thi', 1, 180),
('HS181', 'TS181', 'KY2025', 'THCS006', 'PT004', '259006', '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Khá; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường 2, quận Tân Bình', 'Không áp dụng', 0.00, 'Dự thi', 0, 181),
('HS182', 'TS182', 'KY2025', 'THCS004', NULL, NULL, '2025-04-16 08:30:00', 'Đã xác nhận', 'Đủ điều kiện', '2025-04-16 08:30:00', NULL, 1, 'Học tập: Tốt; rèn luyện: Tốt', 'Không thuộc diện ưu tiên', 'Phường Bình Hưng Hòa A, quận Bình Tân', 'Không áp dụng', 0.00, 'Không dự thi', 0, 182),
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

--
-- Đang đổ dữ liệu cho bảng `ketquaphuckhao`
--

INSERT INTO `ketquaphuckhao` (`maKetQuaPhucKhao`, `maYeuCauPhucKhao`, `diemTruocPhucKhao`, `diemSauPhucKhao`, `ngayCapNhat`, `trangThai`, `maNhanSu`, `maHoiDong`) VALUES
('KPK001', 'PK013', 5.25, 5.75, '2026-12-03 16:15:00', 'Đã công bố', 'NS030', 'HDPK004'),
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
('KQ061', 'NV262', 'HS149', 22.25, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ062', 'NV263', 'HS149', 22.25, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ063', 'NV264', 'HS149', 22.25, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ064', 'NV265', 'HS150', 21.50, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ065', 'NV266', 'HS150', 21.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ066', 'NV267', 'HS150', 21.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ067', 'NV268', 'HS151', 28.00, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ068', 'NV269', 'HS151', 28.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ069', 'NV270', 'HS151', 28.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ070', 'NV271', 'HS152', 15.25, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ071', 'NV272', 'HS152', 15.25, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ072', 'NV273', 'HS152', 15.25, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ073', 'NV274', 'HS153', 19.75, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ074', 'NV275', 'HS153', 19.75, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ075', 'NV276', 'HS153', 19.75, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ076', 'NV277', 'HS154', 18.00, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ077', 'NV278', 'HS154', 18.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ078', 'NV279', 'HS154', 18.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ079', 'NV280', 'HS155', 29.75, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ080', 'NV281', 'HS155', 29.75, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ081', 'NV282', 'HS155', 29.75, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ082', 'NV283', 'HS156', 13.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ083', 'NV284', 'HS156', 13.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ084', 'NV285', 'HS156', 13.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ085', 'NV286', 'HS157', 23.00, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ086', 'NV287', 'HS157', 23.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ087', 'NV288', 'HS157', 23.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ088', 'NV289', 'HS158', 18.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ089', 'NV290', 'HS158', 18.50, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ090', 'NV291', 'HS158', 18.50, 'Đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ091', 'NV292', 'HS159', 0.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ092', 'NV293', 'HS159', 0.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ093', 'NV294', 'HS159', 0.00, 'Không đậu', '2025-07-05 16:00:00', 'Đã công bố', 1),
('KQ094', 'NV295', 'HS169', 23.75, 'Đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ095', 'NV296', 'HS169', 23.75, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ096', 'NV297', 'HS169', 23.75, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ097', 'NV298', 'HS170', 20.50, 'Đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ098', 'NV299', 'HS170', 20.50, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ099', 'NV300', 'HS170', 20.50, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ100', 'NV301', 'HS171', 17.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ101', 'NV302', 'HS171', 17.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ102', 'NV303', 'HS171', 17.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ103', 'NV304', 'HS172', 20.50, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ104', 'NV305', 'HS172', 20.50, 'Đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ105', 'NV306', 'HS172', 20.50, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ106', 'NV307', 'HS173', 17.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ107', 'NV308', 'HS173', 17.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ108', 'NV309', 'HS173', 17.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ109', 'NV310', 'HS174', 0.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ110', 'NV311', 'HS174', 0.00, 'Không đậu', '2024-06-28 09:00:00', 'Đã công bố', 1),
('KQ111', 'NV312', 'HS176', 23.75, 'Đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ112', 'NV313', 'HS176', 23.75, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ113', 'NV314', 'HS176', 23.75, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ114', 'NV315', 'HS177', 20.50, 'Đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ115', 'NV316', 'HS177', 20.50, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ116', 'NV317', 'HS177', 20.50, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ117', 'NV318', 'HS178', 17.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ118', 'NV319', 'HS178', 17.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ119', 'NV320', 'HS178', 17.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ120', 'NV321', 'HS179', 20.50, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ121', 'NV322', 'HS179', 20.50, 'Đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ122', 'NV323', 'HS179', 20.50, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ123', 'NV324', 'HS180', 17.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ124', 'NV325', 'HS180', 17.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ125', 'NV326', 'HS180', 17.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ126', 'NV327', 'HS181', 0.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1),
('KQ127', 'NV328', 'HS181', 0.00, 'Không đậu', '2025-06-28 09:00:00', 'Đã công bố', 1);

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
('KY2027', 'THPT014', 315);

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
('KY2024', 'Năm học 2024 - 2025', 2024, '2024-2025', '2024-04-15', '2024-07-05', '2024-04-15 07:00:00', '2024-05-14 17:00:00', '2024-05-17 07:00:00', '2024-05-22 17:00:00', '2024-06-06', '2024-06-07', '2024-06-18 07:00:00', '2024-06-23 17:00:00', '2024-06-27 07:00:00', '2024-07-05 17:00:00', 1, '2024-06-17 08:00:00', 1, '2024-07-05 16:00:00', 'Đã kết thúc'),
('KY2025', 'Năm học 2025 - 2026', 2025, '2025-2026', '2025-04-15', '2025-07-05', '2025-04-15 07:00:00', '2025-05-14 17:00:00', '2025-05-17 07:00:00', '2025-05-22 17:00:00', '2025-06-06', '2025-06-07', '2025-06-18 07:00:00', '2025-06-23 17:00:00', '2025-06-27 07:00:00', '2025-07-05 17:00:00', 1, '2025-06-17 08:00:00', 1, '2025-07-05 16:00:00', 'Đã kết thúc'),
('KY2026', 'Năm học 2026 - 2027', 2026, '2026-2027', '2026-10-24', '2026-12-25', '2026-10-24 07:00:00', '2026-11-05 17:00:00', '2026-11-07 07:00:00', '2026-11-11 17:00:00', '2026-11-30', '2026-12-01', '2026-12-10 07:00:00', '2026-12-15 17:00:00', '2026-12-18 07:00:00', '2026-12-25 17:00:00', 0, NULL, 0, NULL, 'Đang diễn ra'),
('KY2027', 'Năm học 2027 - 2028', 2027, '2027-2028', '2027-04-15', '2027-07-05', '2027-04-15 07:00:00', '2027-05-14 17:00:00', '2027-05-17 07:00:00', '2027-05-22 17:00:00', '2027-06-06', '2027-06-07', '2027-06-18 07:00:00', '2027-06-23 17:00:00', '2027-06-27 07:00:00', '2027-07-05 17:00:00', 0, NULL, 0, NULL, 'Chưa diễn ra');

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

--
-- Đang đổ dữ liệu cho bảng `loinhapexcel`
--

INSERT INTO `loinhapexcel` (`id`, `maDotNhap`, `soDong`, `noiDungLoi`) VALUES
(1, 2, 14, 'Ngày sinh sai định dạng.'),
(2, 2, 15, 'Trùng mã định danh trong danh sách.'),
(3, 3, 18, 'Ngày sinh sai định dạng.'),
(4, 3, 19, 'Trùng mã định danh trong danh sách.'),
(5, 4, 14, 'Ngày sinh sai định dạng.'),
(6, 4, 15, 'Trùng mã định danh trong danh sách.'),
(7, 5, 14, 'Ngày sinh sai định dạng.'),
(8, 5, 15, 'Trùng mã định danh trong danh sách.'),
(9, 6, 12, 'Ngày sinh sai định dạng.'),
(10, 6, 13, 'Trùng mã định danh trong danh sách.'),
(11, 7, 8, 'Ngày sinh sai định dạng.'),
(12, 7, 9, 'Trùng mã định danh trong danh sách.');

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
('NV067', 'HS049', 'KY2026', 'THPT011', 1, '2026-12-02 09:00:00', NULL, 'Đã đăng ký'),
('NV068', 'HS050', 'KY2026', 'THPT012', 1, '2026-12-02 09:00:00', NULL, 'Đã đăng ký'),
('NV069', 'HS050', 'KY2026', 'THPT013', 2, '2026-12-02 09:00:00', NULL, 'Đã đăng ký'),
('NV070', 'HS050', 'KY2026', 'THPT011', 3, '2026-12-02 09:00:00', NULL, 'Đã đăng ký'),
('NV071', 'HS061', 'KY2026', 'THPT011', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV072', 'HS061', 'KY2026', 'THPT012', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV073', 'HS061', 'KY2026', 'THPT013', 3, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV074', 'HS062', 'KY2026', 'THPT012', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV075', 'HS062', 'KY2026', 'THPT013', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV076', 'HS063', 'KY2026', 'THPT013', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV077', 'HS063', 'KY2026', 'THPT011', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV078', 'HS063', 'KY2026', 'THPT012', 3, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV079', 'HS064', 'KY2026', 'THPT011', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV080', 'HS064', 'KY2026', 'THPT012', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV081', 'HS065', 'KY2026', 'THPT012', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV082', 'HS065', 'KY2026', 'THPT013', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV083', 'HS065', 'KY2026', 'THPT011', 3, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV084', 'HS066', 'KY2026', 'THPT013', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV085', 'HS066', 'KY2026', 'THPT011', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV086', 'HS067', 'KY2026', 'THPT011', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV087', 'HS067', 'KY2026', 'THPT012', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV088', 'HS067', 'KY2026', 'THPT013', 3, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV089', 'HS068', 'KY2026', 'THPT012', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV090', 'HS068', 'KY2026', 'THPT013', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV091', 'HS069', 'KY2026', 'THPT013', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV092', 'HS069', 'KY2026', 'THPT011', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV093', 'HS069', 'KY2026', 'THPT012', 3, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV094', 'HS070', 'KY2026', 'THPT011', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV095', 'HS070', 'KY2026', 'THPT012', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV096', 'HS071', 'KY2026', 'THPT012', 1, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV097', 'HS071', 'KY2026', 'THPT013', 2, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV098', 'HS071', 'KY2026', 'THPT011', 3, '2026-10-17 09:00:00', NULL, 'Đã chốt'),
('NV099', 'HS073', 'KY2026', 'THPT011', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV100', 'HS073', 'KY2026', 'THPT012', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV101', 'HS073', 'KY2026', 'THPT013', 3, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV102', 'HS074', 'KY2026', 'THPT012', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV103', 'HS074', 'KY2026', 'THPT013', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV104', 'HS075', 'KY2026', 'THPT013', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV105', 'HS075', 'KY2026', 'THPT011', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV106', 'HS075', 'KY2026', 'THPT012', 3, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV107', 'HS076', 'KY2026', 'THPT011', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV108', 'HS076', 'KY2026', 'THPT012', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV109', 'HS077', 'KY2026', 'THPT012', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV110', 'HS077', 'KY2026', 'THPT013', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV111', 'HS077', 'KY2026', 'THPT011', 3, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV112', 'HS078', 'KY2026', 'THPT013', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV113', 'HS078', 'KY2026', 'THPT011', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV114', 'HS079', 'KY2026', 'THPT011', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV115', 'HS079', 'KY2026', 'THPT012', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV116', 'HS079', 'KY2026', 'THPT013', 3, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV117', 'HS080', 'KY2026', 'THPT012', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV118', 'HS080', 'KY2026', 'THPT013', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV119', 'HS081', 'KY2026', 'THPT013', 1, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV120', 'HS081', 'KY2026', 'THPT011', 2, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV121', 'HS081', 'KY2026', 'THPT012', 3, '2026-10-24 09:00:00', NULL, 'Đã chốt'),
('NV122', 'HS094', 'KY2026', 'THPT012', 1, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV123', 'HS094', 'KY2026', 'THPT013', 2, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV124', 'HS094', 'KY2026', 'THPT014', 3, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV125', 'HS095', 'KY2026', 'THPT013', 1, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV126', 'HS096', 'KY2026', 'THPT014', 1, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV127', 'HS096', 'KY2026', 'THPT011', 2, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV128', 'HS098', 'KY2026', 'THPT012', 1, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV129', 'HS099', 'KY2026', 'THPT013', 1, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV130', 'HS099', 'KY2026', 'THPT014', 2, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV131', 'HS100', 'KY2026', 'THPT014', 1, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV132', 'HS100', 'KY2026', 'THPT011', 2, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV133', 'HS100', 'KY2026', 'THPT012', 3, '2026-12-02 08:30:00', NULL, 'Đã đăng ký'),
('NV134', 'HS101', 'KY2026', 'THPT01', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV135', 'HS101', 'KY2026', 'THPT04', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV136', 'HS102', 'KY2026', 'THPT04', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV137', 'HS102', 'KY2026', 'THPT06', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV138', 'HS102', 'KY2026', 'THPT08', 3, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV139', 'HS103', 'KY2026', 'THPT06', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV140', 'HS103', 'KY2026', 'THPT08', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV141', 'HS104', 'KY2026', 'THPT08', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV142', 'HS104', 'KY2026', 'THPT01', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV143', 'HS104', 'KY2026', 'THPT04', 3, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV144', 'HS106', 'KY2026', 'THPT04', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV145', 'HS106', 'KY2026', 'THPT06', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV146', 'HS106', 'KY2026', 'THPT08', 3, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV147', 'HS107', 'KY2026', 'THPT06', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV148', 'HS107', 'KY2026', 'THPT08', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV149', 'HS108', 'KY2026', 'THPT08', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV150', 'HS108', 'KY2026', 'THPT01', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV151', 'HS108', 'KY2026', 'THPT04', 3, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV152', 'HS109', 'KY2026', 'THPT01', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV153', 'HS109', 'KY2026', 'THPT04', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV154', 'HS110', 'KY2026', 'THPT04', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV155', 'HS110', 'KY2026', 'THPT06', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV156', 'HS110', 'KY2026', 'THPT08', 3, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV157', 'HS112', 'KY2026', 'THPT08', 1, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV158', 'HS112', 'KY2026', 'THPT01', 2, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV159', 'HS112', 'KY2026', 'THPT04', 3, '2026-12-04 08:30:00', NULL, 'Đã đăng ký'),
('NV160', 'HS113', 'KY2026', 'THPT011', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV161', 'HS113', 'KY2026', 'THPT012', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV162', 'HS113', 'KY2026', 'THPT013', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV163', 'HS114', 'KY2026', 'THPT012', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV164', 'HS114', 'KY2026', 'THPT013', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV165', 'HS114', 'KY2026', 'THPT011', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV166', 'HS115', 'KY2026', 'THPT013', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV167', 'HS115', 'KY2026', 'THPT011', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV168', 'HS115', 'KY2026', 'THPT012', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV169', 'HS116', 'KY2026', 'THPT011', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV170', 'HS116', 'KY2026', 'THPT012', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV171', 'HS116', 'KY2026', 'THPT013', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV172', 'HS117', 'KY2026', 'THPT012', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV173', 'HS117', 'KY2026', 'THPT013', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV174', 'HS117', 'KY2026', 'THPT011', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV175', 'HS118', 'KY2026', 'THPT013', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV176', 'HS118', 'KY2026', 'THPT011', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV177', 'HS118', 'KY2026', 'THPT012', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV178', 'HS119', 'KY2026', 'THPT011', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV179', 'HS119', 'KY2026', 'THPT012', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV180', 'HS119', 'KY2026', 'THPT013', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV181', 'HS120', 'KY2026', 'THPT012', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV182', 'HS120', 'KY2026', 'THPT013', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV183', 'HS120', 'KY2026', 'THPT011', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV184', 'HS121', 'KY2026', 'THPT013', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV185', 'HS121', 'KY2026', 'THPT011', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV186', 'HS121', 'KY2026', 'THPT012', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV187', 'HS122', 'KY2026', 'THPT011', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV188', 'HS122', 'KY2026', 'THPT012', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV189', 'HS122', 'KY2026', 'THPT013', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV190', 'HS123', 'KY2026', 'THPT012', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV191', 'HS123', 'KY2026', 'THPT013', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV192', 'HS123', 'KY2026', 'THPT011', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV193', 'HS124', 'KY2026', 'THPT013', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV194', 'HS124', 'KY2026', 'THPT011', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV195', 'HS124', 'KY2026', 'THPT012', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV196', 'HS125', 'KY2026', 'THPT011', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV197', 'HS125', 'KY2026', 'THPT012', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV198', 'HS125', 'KY2026', 'THPT013', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV199', 'HS126', 'KY2026', 'THPT012', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV200', 'HS126', 'KY2026', 'THPT013', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV201', 'HS126', 'KY2026', 'THPT011', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV202', 'HS127', 'KY2026', 'THPT013', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV203', 'HS127', 'KY2026', 'THPT011', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV204', 'HS127', 'KY2026', 'THPT012', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV205', 'HS128', 'KY2026', 'THPT011', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV206', 'HS128', 'KY2026', 'THPT012', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV207', 'HS128', 'KY2026', 'THPT013', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV208', 'HS129', 'KY2026', 'THPT012', 1, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV209', 'HS129', 'KY2026', 'THPT013', 2, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV210', 'HS129', 'KY2026', 'THPT011', 3, '2026-10-24 08:30:00', NULL, 'Đã đăng ký'),
('NV211', 'HS131', 'KY2026', 'THPT011', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV212', 'HS131', 'KY2026', 'THPT012', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV213', 'HS131', 'KY2026', 'THPT013', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV214', 'HS132', 'KY2026', 'THPT012', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV215', 'HS132', 'KY2026', 'THPT013', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV216', 'HS132', 'KY2026', 'THPT011', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV217', 'HS133', 'KY2026', 'THPT013', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV218', 'HS133', 'KY2026', 'THPT011', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV219', 'HS133', 'KY2026', 'THPT012', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV220', 'HS134', 'KY2026', 'THPT011', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV221', 'HS134', 'KY2026', 'THPT012', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV222', 'HS134', 'KY2026', 'THPT013', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV223', 'HS135', 'KY2026', 'THPT012', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV224', 'HS135', 'KY2026', 'THPT013', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV225', 'HS135', 'KY2026', 'THPT011', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV226', 'HS136', 'KY2026', 'THPT013', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV227', 'HS136', 'KY2026', 'THPT011', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV228', 'HS136', 'KY2026', 'THPT012', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV229', 'HS137', 'KY2026', 'THPT011', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV230', 'HS137', 'KY2026', 'THPT012', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV231', 'HS137', 'KY2026', 'THPT013', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV232', 'HS138', 'KY2026', 'THPT012', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV233', 'HS138', 'KY2026', 'THPT013', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV234', 'HS138', 'KY2026', 'THPT011', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV235', 'HS139', 'KY2026', 'THPT013', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV236', 'HS139', 'KY2026', 'THPT011', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV237', 'HS139', 'KY2026', 'THPT012', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV238', 'HS140', 'KY2026', 'THPT011', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV239', 'HS140', 'KY2026', 'THPT012', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV240', 'HS140', 'KY2026', 'THPT013', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV241', 'HS141', 'KY2026', 'THPT012', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV242', 'HS141', 'KY2026', 'THPT013', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV243', 'HS141', 'KY2026', 'THPT011', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV244', 'HS142', 'KY2026', 'THPT013', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV245', 'HS142', 'KY2026', 'THPT011', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV246', 'HS142', 'KY2026', 'THPT012', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV247', 'HS143', 'KY2026', 'THPT011', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV248', 'HS143', 'KY2026', 'THPT012', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV249', 'HS143', 'KY2026', 'THPT013', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV250', 'HS144', 'KY2026', 'THPT012', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV251', 'HS144', 'KY2026', 'THPT013', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV252', 'HS144', 'KY2026', 'THPT011', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV253', 'HS145', 'KY2026', 'THPT013', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV254', 'HS145', 'KY2026', 'THPT011', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV255', 'HS145', 'KY2026', 'THPT012', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV256', 'HS146', 'KY2026', 'THPT011', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV257', 'HS146', 'KY2026', 'THPT012', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV258', 'HS146', 'KY2026', 'THPT013', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV259', 'HS147', 'KY2026', 'THPT012', 1, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV260', 'HS147', 'KY2026', 'THPT013', 2, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV261', 'HS147', 'KY2026', 'THPT011', 3, '2026-10-17 08:30:00', NULL, 'Đã đăng ký'),
('NV262', 'HS149', 'KY2025', 'THPT011', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV263', 'HS149', 'KY2025', 'THPT012', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV264', 'HS149', 'KY2025', 'THPT013', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV265', 'HS150', 'KY2025', 'THPT012', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV266', 'HS150', 'KY2025', 'THPT013', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV267', 'HS150', 'KY2025', 'THPT011', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV268', 'HS151', 'KY2025', 'THPT013', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV269', 'HS151', 'KY2025', 'THPT011', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV270', 'HS151', 'KY2025', 'THPT012', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV271', 'HS152', 'KY2025', 'THPT011', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV272', 'HS152', 'KY2025', 'THPT012', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV273', 'HS152', 'KY2025', 'THPT013', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV274', 'HS153', 'KY2025', 'THPT012', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV275', 'HS153', 'KY2025', 'THPT013', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV276', 'HS153', 'KY2025', 'THPT011', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV277', 'HS154', 'KY2025', 'THPT013', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV278', 'HS154', 'KY2025', 'THPT011', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV279', 'HS154', 'KY2025', 'THPT012', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV27D71CD43C870620', 'HS79782FA22687AFDD', 'KY2026', 'THPT06', 2, '2026-12-05 16:06:32', NULL, 'Đã đăng ký'),
('NV280', 'HS155', 'KY2025', 'THPT011', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV281', 'HS155', 'KY2025', 'THPT012', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV282', 'HS155', 'KY2025', 'THPT013', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV283', 'HS156', 'KY2025', 'THPT012', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV284', 'HS156', 'KY2025', 'THPT013', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV285', 'HS156', 'KY2025', 'THPT011', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV286', 'HS157', 'KY2025', 'THPT013', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV287', 'HS157', 'KY2025', 'THPT011', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV288', 'HS157', 'KY2025', 'THPT012', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV289', 'HS158', 'KY2025', 'THPT011', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV290', 'HS158', 'KY2025', 'THPT012', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV291', 'HS158', 'KY2025', 'THPT013', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV292', 'HS159', 'KY2025', 'THPT012', 1, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV293', 'HS159', 'KY2025', 'THPT013', 2, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV294', 'HS159', 'KY2025', 'THPT011', 3, '2025-04-15 08:30:00', NULL, 'Đã chốt'),
('NV295', 'HS169', 'KY2024', 'THPT014', 1, '2024-04-16 08:30:00', '2024-05-18 09:15:00', 'Đã chốt'),
('NV296', 'HS169', 'KY2024', 'THPT011', 2, '2024-04-16 08:30:00', '2024-05-18 09:15:00', 'Đã chốt'),
('NV297', 'HS169', 'KY2024', 'THPT01', 3, '2024-04-16 08:30:00', '2024-05-18 09:15:00', 'Đã chốt'),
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
('NV312', 'HS176', 'KY2025', 'THPT014', 1, '2025-04-16 08:30:00', '2025-05-18 09:15:00', 'Đã chốt'),
('NV313', 'HS176', 'KY2025', 'THPT011', 2, '2025-04-16 08:30:00', '2025-05-18 09:15:00', 'Đã chốt'),
('NV314', 'HS176', 'KY2025', 'THPT01', 3, '2025-04-16 08:30:00', '2025-05-18 09:15:00', 'Đã chốt'),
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
('NV328', 'HS181', 'KY2025', 'THPT01', 2, '2025-04-16 08:30:00', NULL, 'Đã chốt'),
('NVB7BC5C536901D061', 'HS79782FA22687AFDD', 'KY2026', 'THPT09', 3, '2026-12-05 16:06:32', NULL, 'Đã đăng ký'),
('NVE23102D692780604', 'HS79782FA22687AFDD', 'KY2026', 'THPT04', 1, '2026-12-05 16:06:32', NULL, 'Đã đăng ký');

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
(192, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 11:54:57'),
(193, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 13:03:40'),
(194, 'TKADM_LOAN', 'Đăng nhập', 'TaiKhoan', 'TKADM_LOAN', NULL, NULL, '2026-12-05 13:04:52'),
(195, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 13:05:45'),
(196, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 13:52:31'),
(197, 'TK02', 'coithi - council', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 14:01:11'),
(198, 'TK02', 'diemthi - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 14:07:07'),
(199, 'TK02', 'diemthi - room', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 14:07:19'),
(200, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 14:14:23'),
(201, 'TK02', 'kythi - lich', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 14:18:03'),
(202, 'TK02', 'coithi - assign', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 14:19:57'),
(204, 'TK02', 'coithi - assign', 'NghiepVu', '', NULL, NULL, '2026-12-05 14:23:51'),
(205, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 16:00:41'),
(206, 'TK7584158964830998', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '2', NULL, '{\"ky\":\"KY2024\",\"soHoSo\":12}', '2024-04-15 08:15:00'),
(207, 'TK7584158964830999', 'Công bố kết quả xét tuyển', 'KyTuyenSinh', 'KY2024', NULL, '{\"congBo\":true}', '2024-07-05 16:00:00'),
(208, 'TK7584158964830998', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '3', NULL, '{\"ky\":\"KY2025\",\"soHoSo\":16}', '2025-04-15 08:15:00'),
(209, 'TK7584158964830999', 'Công bố kết quả xét tuyển', 'KyTuyenSinh', 'KY2025', NULL, '{\"congBo\":true}', '2025-07-05 16:00:00'),
(210, 'TK7584158964830998', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '4', NULL, '{\"ky\":\"KY2026B\",\"soHoSo\":12}', '2026-12-02 08:15:00'),
(211, 'TK7584158964830998', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '5', NULL, '{\"ky\":\"KY2026C\",\"soHoSo\":12}', '2026-10-17 08:15:00'),
(212, 'TK7584158964830998', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '6', NULL, '{\"ky\":\"KY2026D\",\"soHoSo\":10}', '2026-10-24 08:15:00'),
(213, 'TK7584158964830998', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '7', NULL, '{\"ky\":\"KY2027\",\"soHoSo\":6}', '2026-12-05 08:15:00'),
(214, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 16:05:06'),
(215, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 16:06:21'),
(216, 'TK0F357BF84C40BF6E', 'dieuchinh - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 16:06:26'),
(217, 'TK0F357BF84C40BF6E', 'dieuchinh - save', 'NghiepVu', 'KY2026', NULL, NULL, '2026-12-05 16:06:32'),
(218, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 16:08:50'),
(219, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 16:09:09'),
(220, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 20:41:12'),
(221, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 20:41:57'),
(222, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 20:46:37'),
(223, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 20:47:07'),
(224, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 20:48:27'),
(225, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 20:49:46'),
(226, 'TK7584158964831004', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831004', NULL, NULL, '2026-12-05 20:56:38'),
(227, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 20:59:34'),
(228, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 20:59:40'),
(229, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 20:59:57'),
(230, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 21:00:03'),
(231, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 21:01:22'),
(232, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 21:03:40'),
(233, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 21:44:00'),
(234, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 21:44:49'),
(235, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 21:47:16'),
(236, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 21:49:51'),
(237, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 21:53:52'),
(238, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 21:54:51'),
(240, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 21:55:52'),
(241, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:01:50'),
(242, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:02:32'),
(246, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:08:05'),
(250, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:08:20'),
(251, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:08:30'),
(252, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 22:21:29'),
(253, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:21:33'),
(254, 'TK7584158964831010', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831010', NULL, NULL, '2026-12-05 22:21:34'),
(256, 'TK01', 'Đăng nhập', 'TaiKhoan', 'TK01', NULL, NULL, '2026-12-05 22:22:57'),
(257, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 22:27:33'),
(258, 'TK7584158964831007', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831007', NULL, NULL, '2026-12-05 22:27:33'),
(259, 'TK7584158964830999', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830999', NULL, NULL, '2026-12-05 22:36:26'),
(260, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 22:36:26'),
(261, 'TK7584158964831010', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831010', NULL, NULL, '2026-12-05 22:36:27'),
(262, 'TK7584158964831000', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831000', NULL, NULL, '2026-12-05 22:36:33'),
(263, 'TK7584158964831003', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831003', NULL, NULL, '2026-12-05 22:36:33'),
(264, 'TK7584158964831004', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831004', NULL, NULL, '2026-12-05 22:36:33'),
(265, 'TK7584158964831007', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831007', NULL, NULL, '2026-12-05 22:36:35'),
(266, 'TK044', 'Đăng nhập', 'TaiKhoan', 'TK044', NULL, NULL, '2026-12-05 22:44:19'),
(267, 'TK083', 'Đăng nhập', 'TaiKhoan', 'TK083', NULL, NULL, '2026-12-05 22:44:19'),
(268, 'TK053', 'Đăng nhập', 'TaiKhoan', 'TK053', NULL, NULL, '2026-12-05 22:44:19'),
(269, 'TK101', 'Đăng nhập', 'TaiKhoan', 'TK101', NULL, NULL, '2026-12-05 22:44:22'),
(270, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 22:44:22'),
(271, 'TK033', 'Đăng nhập', 'TaiKhoan', 'TK033', NULL, NULL, '2026-12-05 22:44:22'),
(272, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 22:44:25'),
(273, 'TK034', 'Đăng nhập', 'TaiKhoan', 'TK034', NULL, NULL, '2026-12-05 22:44:25'),
(274, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 22:44:25'),
(275, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 22:44:27'),
(276, 'TK02', 'Đăng nhập', 'TaiKhoan', 'TK02', NULL, NULL, '2026-12-05 22:51:42'),
(277, 'TK083', 'Đăng nhập', 'TaiKhoan', 'TK083', NULL, NULL, '2026-12-05 22:53:35'),
(278, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 22:53:35'),
(279, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 22:53:35'),
(280, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 22:53:35'),
(283, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:01:39'),
(284, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 23:01:39'),
(285, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:01:39'),
(286, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:01:39'),
(287, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:02:13'),
(288, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:02:13'),
(289, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:02:13'),
(290, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 23:02:13'),
(291, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:06:04'),
(297, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:18:25'),
(299, 'TK0F357BF84C40BF6E', 'Đăng nhập', 'TaiKhoan', 'TK0F357BF84C40BF6E', NULL, NULL, '2026-12-05 23:22:57'),
(300, 'TK07', 'Đăng nhập', 'TaiKhoan', 'TK07', NULL, NULL, '2026-12-05 23:23:35'),
(301, 'TK05', 'Đăng nhập', 'TaiKhoan', 'TK05', NULL, NULL, '2026-12-05 23:23:58'),
(302, 'TK06', 'Đăng nhập', 'TaiKhoan', 'TK06', NULL, NULL, '2026-12-05 23:25:08'),
(303, 'TK04', 'Đăng nhập', 'TaiKhoan', 'TK04', NULL, NULL, '2026-12-05 23:25:32'),
(304, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:26:53'),
(322, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:30:20'),
(323, 'TK042', 'Đăng nhập', 'TaiKhoan', 'TK042', NULL, NULL, '2026-12-05 23:30:23'),
(324, 'TK044', 'Đăng nhập', 'TaiKhoan', 'TK044', NULL, NULL, '2026-12-05 23:33:33'),
(325, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:33:33'),
(326, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:33:33'),
(327, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:33:33'),
(328, 'TK034', 'Đăng nhập', 'TaiKhoan', 'TK034', NULL, NULL, '2026-12-05 23:33:33'),
(329, 'TK033', 'Đăng nhập', 'TaiKhoan', 'TK033', NULL, NULL, '2026-12-05 23:33:33'),
(330, 'TK045', 'Đăng nhập', 'TaiKhoan', 'TK045', NULL, NULL, '2026-12-05 23:33:33'),
(331, 'TK033', 'Đăng nhập', 'TaiKhoan', 'TK033', NULL, NULL, '2026-12-05 23:35:37'),
(332, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:35:37'),
(333, 'TK111', 'Đăng nhập', 'TaiKhoan', 'TK111', NULL, NULL, '2026-12-05 23:35:37'),
(334, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:35:37'),
(335, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:35:37'),
(336, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:36:34'),
(337, 'TK033', 'Đăng nhập', 'TaiKhoan', 'TK033', NULL, NULL, '2026-12-05 23:36:34'),
(338, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:36:34'),
(339, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:36:34'),
(340, 'TK111', 'Đăng nhập', 'TaiKhoan', 'TK111', NULL, NULL, '2026-12-05 23:36:34'),
(341, 'TK033', 'Đăng nhập', 'TaiKhoan', 'TK033', NULL, NULL, '2026-12-05 23:39:30'),
(342, 'TK111', 'Đăng nhập', 'TaiKhoan', 'TK111', NULL, NULL, '2026-12-05 23:39:30'),
(343, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:39:30'),
(344, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:39:30'),
(345, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:39:30'),
(346, 'TK034', 'Đăng nhập', 'TaiKhoan', 'TK034', NULL, NULL, '2026-12-05 23:39:30'),
(347, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:43:28'),
(348, 'TK7584158964831010', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831010', NULL, NULL, '2026-12-05 23:43:29'),
(349, 'TK034', 'Đăng nhập', 'TaiKhoan', 'TK034', NULL, NULL, '2026-12-05 23:43:29'),
(350, 'TK7584158964831004', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831004', NULL, NULL, '2026-12-05 23:43:29'),
(351, 'TK7584158964831000', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831000', NULL, NULL, '2026-12-05 23:43:29'),
(352, 'TK111', 'Đăng nhập', 'TaiKhoan', 'TK111', NULL, NULL, '2026-12-05 23:43:29'),
(353, 'TK7584158964831007', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831007', NULL, NULL, '2026-12-05 23:43:29'),
(354, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 23:44:15'),
(355, 'TK7584158964831000', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831000', NULL, NULL, '2026-12-05 23:44:15'),
(356, 'TK7584158964831004', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831004', NULL, NULL, '2026-12-05 23:44:15'),
(357, 'TK7584158964831022', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831022', NULL, NULL, '2026-12-05 23:44:43'),
(478, 'TK7584158964831078', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS169', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Dự thi\"}', '2024-04-16 08:30:00'),
(479, 'TK033', 'Tạo số phách', 'BaiThi', 'BT274', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"soPhach\":\"P15D0BB3442D4698D\"}', '2024-06-07 16:30:00'),
(480, 'TK035', 'nhapdiem - save', 'BaiThi', 'BT274', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"phong\":\"PT001\",\"diemSo\":7.75}', '2024-06-09 15:30:00'),
(481, 'TK7584158964831078', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK014', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"diem\":7.75}', '2024-06-19 09:20:00'),
(482, 'TK04', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK014', NULL, '{\"ky\":\"KY2024\"}', '2024-06-19 11:00:00'),
(483, 'TK04', 'Phân công phúc khảo', 'DonPhucKhao', 'PK014', NULL, '{\"ky\":\"KY2024\",\"hoiDong\":\"HDPK001\",\"nguoiCham\":[\"NSPK1\",\"NS026\"]}', '2024-06-19 14:10:00'),
(484, 'TK04', 'diempk - save', 'DonPhucKhao', 'PK014', '{\"diemSo\":7.75}', '{\"ky\":\"KY2024\",\"maBaiThi\":\"BT274\",\"diemSo\":8.25}', '2024-06-21 15:30:00'),
(485, 'TK033', 'Tạo số phách', 'BaiThi', 'BT275', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"soPhach\":\"P342C5CEDDA92FA04\"}', '2024-06-07 16:30:00'),
(486, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT275', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"phong\":\"PT001\",\"diemSo\":7.5}', '2024-06-09 15:30:00'),
(487, 'TK033', 'Tạo số phách', 'BaiThi', 'BT276', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"soPhach\":\"PDAAF2E43117A895E\"}', '2024-06-08 16:30:00'),
(488, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT276', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"phong\":\"PT001\",\"diemSo\":8}', '2024-06-09 15:30:00'),
(489, 'TK7584158964831078', 'Điều chỉnh nguyện vọng', 'HoSoTuyenSinh', 'HS169', '{\"nguyenVong\":[\"THPT01\",\"THPT011\",\"THPT014\"]}', '{\"ky\":\"KY2024\",\"nguyenVong\":[\"THPT014\",\"THPT011\",\"THPT01\"]}', '2024-05-18 09:15:00'),
(490, 'TK7584158964831079', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS170', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Dự thi\"}', '2024-04-16 08:30:00'),
(491, 'TK033', 'Tạo số phách', 'BaiThi', 'BT277', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"soPhach\":\"P09EA3650F863A769\"}', '2024-06-07 16:30:00'),
(492, 'TK06', 'nhapdiem - save', 'BaiThi', 'BT277', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"phong\":\"PT002\",\"diemSo\":6.75}', '2024-06-09 15:30:00'),
(493, 'TK7584158964831079', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK015', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"diem\":6.75}', '2024-06-19 09:20:00'),
(494, 'TK04', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK015', NULL, '{\"ky\":\"KY2024\"}', '2024-06-19 11:00:00'),
(495, 'TK04', 'Phân công phúc khảo', 'DonPhucKhao', 'PK015', NULL, '{\"ky\":\"KY2024\",\"hoiDong\":\"HDPK001\",\"nguoiCham\":[\"NSPK1\",\"NS027\"]}', '2024-06-19 14:10:00'),
(496, 'TK04', 'diempk - save', 'DonPhucKhao', 'PK015', '{\"diemSo\":6.75}', '{\"ky\":\"KY2024\",\"maBaiThi\":\"BT277\",\"diemSo\":6.75}', '2024-06-21 15:30:00'),
(497, 'TK033', 'Tạo số phách', 'BaiThi', 'BT278', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"soPhach\":\"P97B632AD132A2443\"}', '2024-06-07 16:30:00'),
(498, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT278', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"phong\":\"PT002\",\"diemSo\":6.25}', '2024-06-09 15:30:00'),
(499, 'TK033', 'Tạo số phách', 'BaiThi', 'BT279', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"soPhach\":\"PA970E4BE42D2C6F5\"}', '2024-06-08 16:30:00'),
(500, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT279', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"phong\":\"PT002\",\"diemSo\":7.5}', '2024-06-09 15:30:00'),
(501, 'TK7584158964831080', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS171', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Dự thi\"}', '2024-04-16 08:30:00'),
(502, 'TK033', 'Tạo số phách', 'BaiThi', 'BT280', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"soPhach\":\"PAA39E0974B68B5BA\"}', '2024-06-07 16:30:00'),
(503, 'TK035', 'nhapdiem - save', 'BaiThi', 'BT280', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"phong\":\"PT001\",\"diemSo\":6.5}', '2024-06-09 15:30:00'),
(504, 'TK7584158964831080', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK016', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"diem\":6.5}', '2024-06-19 09:20:00'),
(505, 'TK04', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK016', NULL, '{\"ky\":\"KY2024\"}', '2024-06-19 11:00:00'),
(506, 'TK04', 'Phân công phúc khảo', 'DonPhucKhao', 'PK016', NULL, '{\"ky\":\"KY2024\",\"hoiDong\":\"HDPK001\",\"nguoiCham\":[\"NSPK1\",\"NS026\"]}', '2024-06-19 14:10:00'),
(507, 'TK04', 'diempk - save', 'DonPhucKhao', 'PK016', '{\"diemSo\":6.5}', '{\"ky\":\"KY2024\",\"maBaiThi\":\"BT280\",\"diemSo\":6.25}', '2024-06-21 15:30:00'),
(508, 'TK033', 'Tạo số phách', 'BaiThi', 'BT281', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"soPhach\":\"P3FC2918E57C7217E\"}', '2024-06-07 16:30:00'),
(509, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT281', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"phong\":\"PT001\",\"diemSo\":5.5}', '2024-06-09 15:30:00'),
(510, 'TK033', 'Tạo số phách', 'BaiThi', 'BT282', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"soPhach\":\"P7CA46611989E7E16\"}', '2024-06-08 16:30:00'),
(511, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT282', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"phong\":\"PT001\",\"diemSo\":5.25}', '2024-06-09 15:30:00'),
(512, 'TK7584158964831081', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS172', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Dự thi\"}', '2024-04-16 08:30:00'),
(513, 'TK033', 'Tạo số phách', 'BaiThi', 'BT283', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"soPhach\":\"PE8A513F525A576ED\"}', '2024-06-07 16:30:00'),
(514, 'TK06', 'nhapdiem - save', 'BaiThi', 'BT283', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"phong\":\"PT002\",\"diemSo\":7.25}', '2024-06-09 15:30:00'),
(515, 'TK033', 'Tạo số phách', 'BaiThi', 'BT284', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"soPhach\":\"P569DCC2644DE476C\"}', '2024-06-07 16:30:00'),
(516, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT284', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"phong\":\"PT002\",\"diemSo\":7}', '2024-06-09 15:30:00'),
(517, 'TK7584158964831081', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK017', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"diem\":7}', '2024-06-19 09:20:00'),
(518, 'TK040', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK017', NULL, '{\"ky\":\"KY2024\"}', '2024-06-19 11:00:00'),
(519, 'TK040', 'Phân công phúc khảo', 'DonPhucKhao', 'PK017', NULL, '{\"ky\":\"KY2024\",\"hoiDong\":\"HDPK001\",\"nguoiCham\":[\"NS028\",\"NS029\"]}', '2024-06-19 14:10:00'),
(520, 'TK040', 'diempk - save', 'DonPhucKhao', 'PK017', '{\"diemSo\":7}', '{\"ky\":\"KY2024\",\"maBaiThi\":\"BT284\",\"diemSo\":7.25}', '2024-06-21 15:30:00'),
(521, 'TK033', 'Tạo số phách', 'BaiThi', 'BT285', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"soPhach\":\"P1D9F62BF32AA4F19\"}', '2024-06-08 16:30:00'),
(522, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT285', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"phong\":\"PT002\",\"diemSo\":6}', '2024-06-09 15:30:00'),
(523, 'TK7584158964831082', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS173', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Dự thi\"}', '2024-04-16 08:30:00'),
(524, 'TK033', 'Tạo số phách', 'BaiThi', 'BT286', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"soPhach\":\"PC33ED62172D66A1F\"}', '2024-06-07 16:30:00'),
(525, 'TK035', 'nhapdiem - save', 'BaiThi', 'BT286', NULL, '{\"ky\":\"KY2024\",\"mon\":\"TOAN\",\"phong\":\"PT001\",\"diemSo\":5.5}', '2024-06-09 15:30:00'),
(526, 'TK033', 'Tạo số phách', 'BaiThi', 'BT287', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"soPhach\":\"PA2F6E73070CD9296\"}', '2024-06-07 16:30:00'),
(527, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT287', NULL, '{\"ky\":\"KY2024\",\"mon\":\"VAN\",\"phong\":\"PT001\",\"diemSo\":5.75}', '2024-06-09 15:30:00'),
(528, 'TK033', 'Tạo số phách', 'BaiThi', 'BT288', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"soPhach\":\"PCAD4FAA59D49E387\"}', '2024-06-08 16:30:00'),
(529, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT288', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"phong\":\"PT001\",\"diemSo\":5.25}', '2024-06-09 15:30:00'),
(530, 'TK7584158964831082', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK018', NULL, '{\"ky\":\"KY2024\",\"mon\":\"ANH\",\"diem\":5.25}', '2024-06-19 09:20:00'),
(531, 'TK042', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK018', NULL, '{\"ky\":\"KY2024\"}', '2024-06-19 11:00:00'),
(532, 'TK042', 'Phân công phúc khảo', 'DonPhucKhao', 'PK018', NULL, '{\"ky\":\"KY2024\",\"hoiDong\":\"HDPK001\",\"nguoiCham\":[\"NS030\",\"NS031\"]}', '2024-06-19 14:10:00'),
(533, 'TK042', 'diempk - save', 'DonPhucKhao', 'PK018', '{\"diemSo\":5.25}', '{\"ky\":\"KY2024\",\"maBaiThi\":\"BT288\",\"diemSo\":5.75}', '2024-06-21 15:30:00'),
(534, 'TK7584158964831083', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS174', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Dự thi\"}', '2024-04-16 08:30:00'),
(535, 'TK7584158964831084', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS175', NULL, '{\"ky\":\"KY2024\",\"trangThaiDuThi\":\"Không dự thi\"}', '2024-04-16 08:30:00'),
(536, 'TK01', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '10', NULL, '{\"ky\":\"KY2024\",\"soHoSo\":7}', '2024-04-16 08:30:00'),
(537, 'TK032', 'Công bố điểm thi và kết quả xét tuyển', 'KyTuyenSinh', 'KY2024', NULL, '{\"ky\":\"KY2024\",\"congBoDiem\":\"2024-06-17 08:00:00\",\"congBoKetQua\":\"2024-07-05 16:00:00\"}', '2024-07-05 16:00:00'),
(538, 'TK7584158964831085', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS176', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Dự thi\"}', '2025-04-16 08:30:00'),
(539, 'TK033', 'Tạo số phách', 'BaiThi', 'BT292', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"soPhach\":\"P112D14FFECE75E85\"}', '2025-06-07 16:30:00'),
(540, 'TK035', 'nhapdiem - save', 'BaiThi', 'BT292', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"phong\":\"PT003\",\"diemSo\":7.75}', '2025-06-09 15:30:00'),
(541, 'TK7584158964831085', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK019', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"diem\":7.75}', '2025-06-19 09:20:00'),
(542, 'TK04', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK019', NULL, '{\"ky\":\"KY2025\"}', '2025-06-19 11:00:00'),
(543, 'TK04', 'Phân công phúc khảo', 'DonPhucKhao', 'PK019', NULL, '{\"ky\":\"KY2025\",\"hoiDong\":\"HDPK002\",\"nguoiCham\":[\"NSPK1\",\"NS026\"]}', '2025-06-19 14:10:00'),
(544, 'TK04', 'diempk - save', 'DonPhucKhao', 'PK019', '{\"diemSo\":7.75}', '{\"ky\":\"KY2025\",\"maBaiThi\":\"BT292\",\"diemSo\":8.25}', '2025-06-21 15:30:00'),
(545, 'TK033', 'Tạo số phách', 'BaiThi', 'BT293', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"soPhach\":\"PE3CB60BD4D5E4C87\"}', '2025-06-07 16:30:00'),
(546, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT293', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"phong\":\"PT003\",\"diemSo\":7.5}', '2025-06-09 15:30:00'),
(547, 'TK033', 'Tạo số phách', 'BaiThi', 'BT294', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"soPhach\":\"PAD74FCA2B9952DD1\"}', '2025-06-08 16:30:00'),
(548, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT294', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"phong\":\"PT003\",\"diemSo\":8}', '2025-06-09 15:30:00'),
(549, 'TK7584158964831085', 'Điều chỉnh nguyện vọng', 'HoSoTuyenSinh', 'HS176', '{\"nguyenVong\":[\"THPT01\",\"THPT011\",\"THPT014\"]}', '{\"ky\":\"KY2025\",\"nguyenVong\":[\"THPT014\",\"THPT011\",\"THPT01\"]}', '2025-05-18 09:15:00'),
(550, 'TK7584158964831086', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS177', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Dự thi\"}', '2025-04-16 08:30:00'),
(551, 'TK033', 'Tạo số phách', 'BaiThi', 'BT295', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"soPhach\":\"P6A0A22BC5FF57BE3\"}', '2025-06-07 16:30:00'),
(552, 'TK06', 'nhapdiem - save', 'BaiThi', 'BT295', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"phong\":\"PT004\",\"diemSo\":6.75}', '2025-06-09 15:30:00'),
(553, 'TK7584158964831086', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK020', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"diem\":6.75}', '2025-06-19 09:20:00'),
(554, 'TK04', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK020', NULL, '{\"ky\":\"KY2025\"}', '2025-06-19 11:00:00'),
(555, 'TK04', 'Phân công phúc khảo', 'DonPhucKhao', 'PK020', NULL, '{\"ky\":\"KY2025\",\"hoiDong\":\"HDPK002\",\"nguoiCham\":[\"NSPK1\",\"NS027\"]}', '2025-06-19 14:10:00'),
(556, 'TK04', 'diempk - save', 'DonPhucKhao', 'PK020', '{\"diemSo\":6.75}', '{\"ky\":\"KY2025\",\"maBaiThi\":\"BT295\",\"diemSo\":6.75}', '2025-06-21 15:30:00'),
(557, 'TK033', 'Tạo số phách', 'BaiThi', 'BT296', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"soPhach\":\"PD1FDBDD30DB6639C\"}', '2025-06-07 16:30:00'),
(558, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT296', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"phong\":\"PT004\",\"diemSo\":6.25}', '2025-06-09 15:30:00'),
(559, 'TK033', 'Tạo số phách', 'BaiThi', 'BT297', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"soPhach\":\"P05E3BB25F808CA82\"}', '2025-06-08 16:30:00'),
(560, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT297', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"phong\":\"PT004\",\"diemSo\":7.5}', '2025-06-09 15:30:00'),
(561, 'TK7584158964831087', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS178', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Dự thi\"}', '2025-04-16 08:30:00'),
(562, 'TK033', 'Tạo số phách', 'BaiThi', 'BT298', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"soPhach\":\"P5ED158276ACAB44B\"}', '2025-06-07 16:30:00'),
(563, 'TK035', 'nhapdiem - save', 'BaiThi', 'BT298', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"phong\":\"PT003\",\"diemSo\":6.5}', '2025-06-09 15:30:00'),
(564, 'TK7584158964831087', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK021', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"diem\":6.5}', '2025-06-19 09:20:00'),
(565, 'TK04', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK021', NULL, '{\"ky\":\"KY2025\"}', '2025-06-19 11:00:00'),
(566, 'TK04', 'Phân công phúc khảo', 'DonPhucKhao', 'PK021', NULL, '{\"ky\":\"KY2025\",\"hoiDong\":\"HDPK002\",\"nguoiCham\":[\"NSPK1\",\"NS026\"]}', '2025-06-19 14:10:00'),
(567, 'TK04', 'diempk - save', 'DonPhucKhao', 'PK021', '{\"diemSo\":6.5}', '{\"ky\":\"KY2025\",\"maBaiThi\":\"BT298\",\"diemSo\":6.25}', '2025-06-21 15:30:00'),
(568, 'TK033', 'Tạo số phách', 'BaiThi', 'BT299', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"soPhach\":\"PECEE0A8B6764322E\"}', '2025-06-07 16:30:00'),
(569, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT299', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"phong\":\"PT003\",\"diemSo\":5.5}', '2025-06-09 15:30:00'),
(570, 'TK033', 'Tạo số phách', 'BaiThi', 'BT300', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"soPhach\":\"P779022AFB8C9FFEC\"}', '2025-06-08 16:30:00'),
(571, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT300', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"phong\":\"PT003\",\"diemSo\":5.25}', '2025-06-09 15:30:00'),
(572, 'TK7584158964831088', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS179', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Dự thi\"}', '2025-04-16 08:30:00'),
(573, 'TK033', 'Tạo số phách', 'BaiThi', 'BT301', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"soPhach\":\"P35437EC5F05D3A6D\"}', '2025-06-07 16:30:00'),
(574, 'TK06', 'nhapdiem - save', 'BaiThi', 'BT301', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"phong\":\"PT004\",\"diemSo\":7.25}', '2025-06-09 15:30:00'),
(575, 'TK033', 'Tạo số phách', 'BaiThi', 'BT302', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"soPhach\":\"PC4165FB33712A285\"}', '2025-06-07 16:30:00'),
(576, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT302', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"phong\":\"PT004\",\"diemSo\":7}', '2025-06-09 15:30:00'),
(577, 'TK7584158964831088', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK022', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"diem\":7}', '2025-06-19 09:20:00'),
(578, 'TK040', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK022', NULL, '{\"ky\":\"KY2025\"}', '2025-06-19 11:00:00'),
(579, 'TK040', 'Phân công phúc khảo', 'DonPhucKhao', 'PK022', NULL, '{\"ky\":\"KY2025\",\"hoiDong\":\"HDPK002\",\"nguoiCham\":[\"NS028\",\"NS029\"]}', '2025-06-19 14:10:00'),
(580, 'TK040', 'diempk - save', 'DonPhucKhao', 'PK022', '{\"diemSo\":7}', '{\"ky\":\"KY2025\",\"maBaiThi\":\"BT302\",\"diemSo\":7.25}', '2025-06-21 15:30:00'),
(581, 'TK033', 'Tạo số phách', 'BaiThi', 'BT303', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"soPhach\":\"PDFD7BA91C01E9531\"}', '2025-06-08 16:30:00'),
(582, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT303', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"phong\":\"PT004\",\"diemSo\":6}', '2025-06-09 15:30:00'),
(583, 'TK7584158964831089', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS180', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Dự thi\"}', '2025-04-16 08:30:00'),
(584, 'TK033', 'Tạo số phách', 'BaiThi', 'BT304', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"soPhach\":\"PEDD6A43A2BC5FB4E\"}', '2025-06-07 16:30:00'),
(585, 'TK035', 'nhapdiem - save', 'BaiThi', 'BT304', NULL, '{\"ky\":\"KY2025\",\"mon\":\"TOAN\",\"phong\":\"PT003\",\"diemSo\":5.5}', '2025-06-09 15:30:00'),
(586, 'TK033', 'Tạo số phách', 'BaiThi', 'BT305', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"soPhach\":\"P2E102D24D692005D\"}', '2025-06-07 16:30:00'),
(587, 'TK036', 'nhapdiem - save', 'BaiThi', 'BT305', NULL, '{\"ky\":\"KY2025\",\"mon\":\"VAN\",\"phong\":\"PT003\",\"diemSo\":5.75}', '2025-06-09 15:30:00'),
(588, 'TK033', 'Tạo số phách', 'BaiThi', 'BT306', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"soPhach\":\"P2A044D664099CDAA\"}', '2025-06-08 16:30:00'),
(589, 'TK037', 'nhapdiem - save', 'BaiThi', 'BT306', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"phong\":\"PT003\",\"diemSo\":5.25}', '2025-06-09 15:30:00'),
(590, 'TK7584158964831089', 'Gửi yêu cầu phúc khảo', 'DonPhucKhao', 'PK023', NULL, '{\"ky\":\"KY2025\",\"mon\":\"ANH\",\"diem\":5.25}', '2025-06-19 09:20:00'),
(591, 'TK042', 'Tiếp nhận phúc khảo', 'DonPhucKhao', 'PK023', NULL, '{\"ky\":\"KY2025\"}', '2025-06-19 11:00:00'),
(592, 'TK042', 'Phân công phúc khảo', 'DonPhucKhao', 'PK023', NULL, '{\"ky\":\"KY2025\",\"hoiDong\":\"HDPK002\",\"nguoiCham\":[\"NS030\",\"NS031\"]}', '2025-06-19 14:10:00'),
(593, 'TK042', 'diempk - save', 'DonPhucKhao', 'PK023', '{\"diemSo\":5.25}', '{\"ky\":\"KY2025\",\"maBaiThi\":\"BT306\",\"diemSo\":5.75}', '2025-06-21 15:30:00'),
(594, 'TK7584158964831090', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS181', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Dự thi\"}', '2025-04-16 08:30:00'),
(595, 'TK7584158964831091', 'Đăng ký nguyện vọng', 'HoSoTuyenSinh', 'HS182', NULL, '{\"ky\":\"KY2025\",\"trangThaiDuThi\":\"Không dự thi\"}', '2025-04-16 08:30:00'),
(596, 'TK01', 'Nhập danh sách hồ sơ', 'DotNhapExcel', '11', NULL, '{\"ky\":\"KY2025\",\"soHoSo\":7}', '2025-04-16 08:30:00'),
(597, 'TK032', 'Công bố điểm thi và kết quả xét tuyển', 'KyTuyenSinh', 'KY2025', NULL, '{\"ky\":\"KY2025\",\"congBoDiem\":\"2025-06-17 08:00:00\",\"congBoKetQua\":\"2025-07-05 16:00:00\"}', '2025-07-05 16:00:00'),
(598, 'TK034', 'Đăng nhập', 'TaiKhoan', 'TK034', NULL, NULL, '2026-12-05 23:52:23'),
(599, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-05 23:52:23'),
(600, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:52:23'),
(601, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:52:23'),
(602, 'TK7584158964831078', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831078', NULL, NULL, '2026-12-05 23:52:23'),
(603, 'TK7584158964831085', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831085', NULL, NULL, '2026-12-05 23:52:23'),
(604, 'TK033', 'Đăng nhập', 'TaiKhoan', 'TK033', NULL, NULL, '2026-12-05 23:52:23'),
(605, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-05 23:52:23'),
(606, 'TK7584158964831078', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831078', NULL, NULL, '2026-12-05 23:53:01'),
(607, 'TK7584158964831085', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831085', NULL, NULL, '2026-12-05 23:53:01'),
(608, 'TK7584158964830997', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830997', NULL, NULL, '2026-12-05 23:54:08'),
(609, 'TK035', 'Đăng nhập', 'TaiKhoan', 'TK035', NULL, NULL, '2026-12-05 23:59:46'),
(610, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-05 23:59:47'),
(611, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-06 00:01:25'),
(612, 'TK04', 'Đăng nhập', 'TaiKhoan', 'TK04', NULL, NULL, '2026-12-06 00:02:29'),
(613, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-06 00:03:14'),
(614, 'TK04', 'Đăng nhập', 'TaiKhoan', 'TK04', NULL, NULL, '2026-12-06 00:04:56'),
(615, 'TK04', 'Đăng nhập', 'TaiKhoan', 'TK04', NULL, NULL, '2026-12-06 00:09:16'),
(616, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-06 00:11:33'),
(617, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-06 00:11:33'),
(618, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-06 00:23:14'),
(619, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-06 00:23:15'),
(620, 'TK7584158964831078', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831078', NULL, NULL, '2026-12-06 00:23:15'),
(621, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-06 00:23:15'),
(622, 'TK7584158964830998', 'Đăng nhập', 'TaiKhoan', 'TK7584158964830998', NULL, NULL, '2026-12-06 00:34:41'),
(623, 'TK038', 'Đăng nhập', 'TaiKhoan', 'TK038', NULL, NULL, '2026-12-06 00:34:41'),
(624, 'TK7584158964831078', 'Đăng nhập', 'TaiKhoan', 'TK7584158964831078', NULL, NULL, '2026-12-06 00:34:41'),
(625, 'TK032', 'Đăng nhập', 'TaiKhoan', 'TK032', NULL, NULL, '2026-12-06 00:34:42');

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
('PC007', 'BT004'),
('PC007', 'BT010'),
('PC007', 'BT016'),
('PC007', 'BT022'),
('PC007', 'BT028'),
('PC011', 'BT002'),
('PC011', 'BT008'),
('PC011', 'BT014'),
('PC011', 'BT020'),
('PC011', 'BT026'),
('PC014', 'BT005'),
('PC014', 'BT011'),
('PC014', 'BT017'),
('PC014', 'BT023'),
('PC014', 'BT029'),
('PC018', 'BT003'),
('PC018', 'BT009'),
('PC018', 'BT015'),
('PC018', 'BT021'),
('PC018', 'BT027'),
('PC021', 'BT006'),
('PC021', 'BT012'),
('PC021', 'BT018'),
('PC021', 'BT024'),
('PC021', 'BT030'),
('PC028', 'BT034'),
('PC028', 'BT040'),
('PC028', 'BT046'),
('PC028', 'BT052'),
('PC028', 'BT058'),
('PC028', 'BT064'),
('PC028', 'BT070'),
('PC031', 'BT037'),
('PC031', 'BT043'),
('PC031', 'BT049'),
('PC031', 'BT055'),
('PC031', 'BT061'),
('PC031', 'BT067'),
('PC031', 'BT073'),
('PC035', 'BT035'),
('PC035', 'BT041'),
('PC035', 'BT047'),
('PC035', 'BT053'),
('PC035', 'BT059'),
('PC035', 'BT065'),
('PC035', 'BT071'),
('PC038', 'BT038'),
('PC038', 'BT044'),
('PC038', 'BT050'),
('PC038', 'BT056'),
('PC038', 'BT062'),
('PC038', 'BT068'),
('PC038', 'BT074'),
('PC042', 'BT036'),
('PC042', 'BT042'),
('PC042', 'BT048'),
('PC042', 'BT054'),
('PC042', 'BT060'),
('PC042', 'BT066'),
('PC042', 'BT072'),
('PC045', 'BT039'),
('PC045', 'BT045'),
('PC045', 'BT051'),
('PC045', 'BT057'),
('PC045', 'BT063'),
('PC045', 'BT069'),
('PC045', 'BT075'),
('PC055', 'BT079'),
('PC055', 'BT085'),
('PC055', 'BT091'),
('PC055', 'BT097'),
('PC055', 'BT103'),
('PC058', 'BT082'),
('PC058', 'BT088'),
('PC058', 'BT094'),
('PC058', 'BT100'),
('PC058', 'BT106'),
('PC062', 'BT080'),
('PC062', 'BT086'),
('PC062', 'BT092'),
('PC062', 'BT098'),
('PC062', 'BT104'),
('PC065', 'BT083'),
('PC065', 'BT089'),
('PC065', 'BT095'),
('PC065', 'BT101'),
('PC065', 'BT107'),
('PC069', 'BT081'),
('PC069', 'BT087'),
('PC069', 'BT093'),
('PC069', 'BT099'),
('PC069', 'BT105'),
('PC072', 'BT084'),
('PC072', 'BT090'),
('PC072', 'BT096'),
('PC072', 'BT102'),
('PC072', 'BT108'),
('PC079', 'BT112'),
('PC079', 'BT118'),
('PC079', 'BT124'),
('PC079', 'BT130'),
('PC082', 'BT115'),
('PC082', 'BT121'),
('PC082', 'BT127'),
('PC082', 'BT133'),
('PC086', 'BT113'),
('PC086', 'BT119'),
('PC086', 'BT125'),
('PC086', 'BT131'),
('PC089', 'BT116'),
('PC089', 'BT122'),
('PC089', 'BT128'),
('PC089', 'BT134'),
('PC093', 'BT114'),
('PC093', 'BT120'),
('PC093', 'BT126'),
('PC093', 'BT132'),
('PC096', 'BT117'),
('PC096', 'BT123'),
('PC096', 'BT129'),
('PC096', 'BT135'),
('PC102', 'BT139'),
('PC102', 'BT145'),
('PC102', 'BT151'),
('PC102', 'BT157'),
('PC102', 'BT163'),
('PC102', 'BT169'),
('PC102', 'BT175'),
('PC102', 'BT181'),
('PC102', 'BT187'),
('PC105', 'BT142'),
('PC105', 'BT148'),
('PC105', 'BT154'),
('PC105', 'BT160'),
('PC105', 'BT166'),
('PC105', 'BT172'),
('PC105', 'BT178'),
('PC105', 'BT184'),
('PC112', 'BT140'),
('PC112', 'BT146'),
('PC112', 'BT152'),
('PC112', 'BT158'),
('PC112', 'BT164'),
('PC112', 'BT170'),
('PC112', 'BT176'),
('PC112', 'BT182'),
('PC112', 'BT188'),
('PC115', 'BT143'),
('PC115', 'BT149'),
('PC115', 'BT155'),
('PC115', 'BT161'),
('PC115', 'BT167'),
('PC115', 'BT173'),
('PC115', 'BT179'),
('PC115', 'BT185'),
('PC122', 'BT141'),
('PC122', 'BT147'),
('PC122', 'BT153'),
('PC122', 'BT159'),
('PC122', 'BT165'),
('PC122', 'BT171'),
('PC122', 'BT177'),
('PC122', 'BT183'),
('PC122', 'BT189'),
('PC125', 'BT144'),
('PC125', 'BT150'),
('PC125', 'BT156'),
('PC125', 'BT162'),
('PC125', 'BT168'),
('PC125', 'BT174'),
('PC125', 'BT180'),
('PC125', 'BT186'),
('PC130', 'BT274'),
('PC130', 'BT280'),
('PC130', 'BT286'),
('PC131', 'BT275'),
('PC131', 'BT281'),
('PC131', 'BT287'),
('PC132', 'BT276'),
('PC132', 'BT282'),
('PC132', 'BT288'),
('PC133', 'BT277'),
('PC133', 'BT283'),
('PC134', 'BT278'),
('PC134', 'BT284'),
('PC135', 'BT279'),
('PC135', 'BT285'),
('PC143', 'BT292'),
('PC143', 'BT298'),
('PC143', 'BT304'),
('PC144', 'BT293'),
('PC144', 'BT299'),
('PC144', 'BT305'),
('PC145', 'BT294'),
('PC145', 'BT300'),
('PC145', 'BT306'),
('PC146', 'BT295'),
('PC146', 'BT301'),
('PC147', 'BT296'),
('PC147', 'BT302'),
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
('PC049', 'HDRD003', 'KY2026', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC050', 'HDRD003', 'KY2026', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC051', 'HDRD003', 'KY2026', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC052', 'HDRD004', 'KY2026', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-10-17 08:00:00', 'Hoàn thành', NULL),
('PC053', 'HDCT004', 'KY2026', 'NS013', 'TOAN', 'PT007', 'DT007', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC077 (kỳ gốc KY2026C).'),
('PC054', 'HDCT004', 'KY2026', 'NS014', 'TOAN', 'PT007', 'DT007', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC078 (kỳ gốc KY2026C).'),
('PC055', 'HDCH004', 'KY2026', 'NS007', 'TOAN', 'PT007', 'DT007', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-11-22 08:00:00', 'Hoàn thành', NULL),
('PC056', 'HDCT004', 'KY2026', 'NS015', 'TOAN', 'PT008', 'DT007', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC080 (kỳ gốc KY2026C).'),
('PC057', 'HDCT004', 'KY2026', 'NS016', 'TOAN', 'PT008', 'DT007', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC081 (kỳ gốc KY2026C).'),
('PC058', 'HDCH004', 'KY2026', 'NS007', 'TOAN', 'PT008', 'DT007', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-11-22 08:00:00', 'Hoàn thành', NULL),
('PC059', 'HDRD004', 'KY2026', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-10-17 08:00:00', 'Hoàn thành', NULL),
('PC060', 'HDCT004', 'KY2026', 'NS013', 'VAN', 'PT007', 'DT007', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC084 (kỳ gốc KY2026C).'),
('PC061', 'HDCT004', 'KY2026', 'NS014', 'VAN', 'PT007', 'DT007', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC085 (kỳ gốc KY2026C).'),
('PC062', 'HDCH004', 'KY2026', 'NS008', 'VAN', 'PT007', 'DT007', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-11-22 08:00:00', 'Hoàn thành', NULL),
('PC063', 'HDCT004', 'KY2026', 'NS015', 'VAN', 'PT008', 'DT007', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC087 (kỳ gốc KY2026C).'),
('PC064', 'HDCT004', 'KY2026', 'NS016', 'VAN', 'PT008', 'DT007', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC088 (kỳ gốc KY2026C).'),
('PC065', 'HDCH004', 'KY2026', 'NS008', 'VAN', 'PT008', 'DT007', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-11-22 08:00:00', 'Hoàn thành', NULL),
('PC066', 'HDRD004', 'KY2026', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-10-17 08:00:00', 'Hoàn thành', NULL),
('PC067', 'HDCT004', 'KY2026', 'NS013', 'ANH', 'PT007', 'DT007', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC091 (kỳ gốc KY2026C).'),
('PC068', 'HDCT004', 'KY2026', 'NS014', 'ANH', 'PT007', 'DT007', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC092 (kỳ gốc KY2026C).'),
('PC069', 'HDCH004', 'KY2026', 'NS009', 'ANH', 'PT007', 'DT007', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-11-22 08:00:00', 'Hoàn thành', NULL),
('PC070', 'HDCT004', 'KY2026', 'NS015', 'ANH', 'PT008', 'DT007', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC094 (kỳ gốc KY2026C).'),
('PC071', 'HDCT004', 'KY2026', 'NS016', 'ANH', 'PT008', 'DT007', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-18 08:00:00', 'Đã hủy', 'Gộp năm học 2026 - 2027: trùng buổi với phân công PC095 (kỳ gốc KY2026C).'),
('PC072', 'HDCH004', 'KY2026', 'NS009', 'ANH', 'PT008', 'DT007', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-11-22 08:00:00', 'Hoàn thành', NULL),
('PC073', 'HDPK004', 'KY2026', 'NS010', 'TOAN', NULL, NULL, 'Trưởng nhóm phúc khảo', 'Rà soát bài thi và lập biên bản phúc khảo.', '2026-12-03 08:00:00', 'Đang thực hiện', NULL),
('PC074', 'HDPK004', 'KY2026', 'NS011', 'TOAN', NULL, NULL, 'Cán bộ phúc khảo 1', 'Rà soát bài thi và lập biên bản phúc khảo.', '2026-12-03 08:00:00', 'Đang thực hiện', NULL),
('PC075', 'HDPK004', 'KY2026', 'NS012', 'TOAN', NULL, NULL, 'Cán bộ phúc khảo 2', 'Rà soát bài thi và lập biên bản phúc khảo.', '2026-12-03 08:00:00', 'Đang thực hiện', NULL),
('PC076', 'HDRD005', 'KY2026', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-10-24 08:00:00', 'Hoàn thành', NULL),
('PC077', 'HDCT005', 'KY2026', 'NS013', 'TOAN', 'PT009', 'DT005', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC078', 'HDCT005', 'KY2026', 'NS014', 'TOAN', 'PT009', 'DT005', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC079', 'HDCH005', 'KY2026', 'NS007', 'TOAN', 'PT009', 'DT005', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-12-01 08:00:00', 'Đang thực hiện', NULL),
('PC080', 'HDCT005', 'KY2026', 'NS015', 'TOAN', 'PT010', 'DT005', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC081', 'HDCT005', 'KY2026', 'NS016', 'TOAN', 'PT010', 'DT005', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC082', 'HDCH005', 'KY2026', 'NS007', 'TOAN', 'PT010', 'DT005', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-12-01 08:00:00', 'Đang thực hiện', NULL),
('PC083', 'HDRD005', 'KY2026', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-10-24 08:00:00', 'Hoàn thành', NULL),
('PC084', 'HDCT005', 'KY2026', 'NS013', 'VAN', 'PT009', 'DT005', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC085', 'HDCT005', 'KY2026', 'NS014', 'VAN', 'PT009', 'DT005', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC086', 'HDCH005', 'KY2026', 'NS008', 'VAN', 'PT009', 'DT005', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-12-01 08:00:00', 'Đang thực hiện', NULL),
('PC087', 'HDCT005', 'KY2026', 'NS015', 'VAN', 'PT010', 'DT005', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC088', 'HDCT005', 'KY2026', 'NS016', 'VAN', 'PT010', 'DT005', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC089', 'HDCH005', 'KY2026', 'NS008', 'VAN', 'PT010', 'DT005', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-12-01 08:00:00', 'Đang thực hiện', NULL),
('PC090', 'HDRD005', 'KY2026', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-10-24 08:00:00', 'Hoàn thành', NULL),
('PC091', 'HDCT005', 'KY2026', 'NS013', 'ANH', 'PT009', 'DT005', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC092', 'HDCT005', 'KY2026', 'NS014', 'ANH', 'PT009', 'DT005', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC093', 'HDCH005', 'KY2026', 'NS009', 'ANH', 'PT009', 'DT005', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-12-01 08:00:00', 'Đang thực hiện', NULL),
('PC094', 'HDCT005', 'KY2026', 'NS015', 'ANH', 'PT010', 'DT005', 'Giám thị 1', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC095', 'HDCT005', 'KY2026', 'NS016', 'ANH', 'PT010', 'DT005', 'Giám thị 2', 'Kiểm tra thí sinh, giám sát phòng và bàn giao bài thi.', '2026-11-27 08:00:00', 'Hoàn thành', NULL),
('PC096', 'HDCH005', 'KY2026', 'NS009', 'ANH', 'PT010', 'DT005', 'Cán bộ chấm thi', 'Chấm bài theo đáp án và đối chiếu phiếu điểm.', '2026-12-01 08:00:00', 'Đang thực hiện', NULL),
('PC097', 'HDRD006', 'KY2027', 'NS017', 'TOAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-05 08:00:00', 'Đã phân công', NULL),
('PC098', 'HDRD006', 'KY2027', 'NS018', 'VAN', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-05 08:00:00', 'Đã phân công', NULL),
('PC099', 'HDRD006', 'KY2027', 'NS019', 'ANH', NULL, NULL, 'Thành viên ra đề', 'Biên soạn đề, đáp án và hướng dẫn chấm.', '2026-12-05 08:00:00', 'Đã phân công', NULL),
('PC100', 'HDRD003', 'KY2026', 'NS036', 'TOAN', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC101', 'HDRD006', 'KY2027', 'NS036', 'TOAN', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2027-04-15 08:00:00', 'Đã phân công', NULL),
('PC102', 'HDCH005', 'KY2026', 'NS023', 'TOAN', 'PT013', 'DT007', 'Giáo viên chấm thi', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC103', 'HDCT005', 'KY2026', 'NS032', 'TOAN', 'PT013', 'DT007', 'Giám thị 1', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC104', 'HDCT005', 'KY2026', 'NS033', 'TOAN', 'PT013', 'DT007', 'Giám thị 2', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC105', 'HDCH005', 'KY2026', 'NS023', 'TOAN', 'PT014', 'DT007', 'Giáo viên chấm thi', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC106', 'HDCT005', 'KY2026', 'NS034', 'TOAN', 'PT014', 'DT007', 'Giám thị 1', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC107', 'HDCT005', 'KY2026', 'NS035', 'TOAN', 'PT014', 'DT007', 'Giám thị 2', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC108', 'HDPK004', 'KY2026', 'NS026', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', NULL, '2026-12-03 08:00:00', 'Đã phân công', NULL),
('PC109', 'HDPK004', 'KY2026', 'NS027', 'TOAN', NULL, NULL, 'Cán bộ chấm phúc khảo', NULL, '2026-12-03 08:00:00', 'Đã phân công', NULL),
('PC110', 'HDRD003', 'KY2026', 'NS037', 'VAN', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC111', 'HDRD006', 'KY2027', 'NS037', 'VAN', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2027-04-15 08:00:00', 'Đã phân công', NULL),
('PC112', 'HDCH005', 'KY2026', 'NS024', 'VAN', 'PT013', 'DT007', 'Giáo viên chấm thi', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC113', 'HDCT005', 'KY2026', 'NS032', 'VAN', 'PT013', 'DT007', 'Giám thị 1', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC114', 'HDCT005', 'KY2026', 'NS033', 'VAN', 'PT013', 'DT007', 'Giám thị 2', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC115', 'HDCH005', 'KY2026', 'NS024', 'VAN', 'PT014', 'DT007', 'Giáo viên chấm thi', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC116', 'HDCT005', 'KY2026', 'NS034', 'VAN', 'PT014', 'DT007', 'Giám thị 1', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC117', 'HDCT005', 'KY2026', 'NS035', 'VAN', 'PT014', 'DT007', 'Giám thị 2', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC118', 'HDPK004', 'KY2026', 'NS028', 'VAN', NULL, NULL, 'Cán bộ chấm phúc khảo', NULL, '2026-12-03 08:00:00', 'Đã phân công', NULL),
('PC119', 'HDPK004', 'KY2026', 'NS029', 'VAN', NULL, NULL, 'Cán bộ chấm phúc khảo', NULL, '2026-12-03 08:00:00', 'Đã phân công', NULL),
('PC120', 'HDRD003', 'KY2026', 'NS038', 'ANH', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC121', 'HDRD006', 'KY2027', 'NS038', 'ANH', NULL, NULL, 'Thành viên tổ ra đề', NULL, '2027-04-15 08:00:00', 'Đã phân công', NULL),
('PC122', 'HDCH005', 'KY2026', 'NS025', 'ANH', 'PT013', 'DT007', 'Giáo viên chấm thi', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC123', 'HDCT005', 'KY2026', 'NS032', 'ANH', 'PT013', 'DT007', 'Giám thị 1', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC124', 'HDCT005', 'KY2026', 'NS033', 'ANH', 'PT013', 'DT007', 'Giám thị 2', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC125', 'HDCH005', 'KY2026', 'NS025', 'ANH', 'PT014', 'DT007', 'Giáo viên chấm thi', NULL, '2026-12-02 08:00:00', 'Đã phân công', NULL),
('PC126', 'HDCT005', 'KY2026', 'NS034', 'ANH', 'PT014', 'DT007', 'Giám thị 1', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC127', 'HDCT005', 'KY2026', 'NS035', 'ANH', 'PT014', 'DT007', 'Giám thị 2', NULL, '2026-12-02 09:00:00', 'Hoàn thành', NULL),
('PC128', 'HDPK004', 'KY2026', 'NS030', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', NULL, '2026-12-03 08:00:00', 'Đã phân công', NULL),
('PC129', 'HDPK004', 'KY2026', 'NS031', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', NULL, '2026-12-03 08:00:00', 'Đã phân công', NULL),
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
('PC155', 'HDPK002', 'KY2025', 'NS031', 'ANH', NULL, NULL, 'Cán bộ chấm phúc khảo', 'Chấm đối chiếu bài thi và thống nhất kết quả.', '2025-06-17 09:00:00', 'Hoàn thành', NULL),
('PC866809F7DE99D661', 'HD4EFAB5E9CCF4CF66', 'KY2026', 'NS2027003', 'TOAN', 'PT40475C46FE6E0A1D', 'KY2026', 'Giám thị 2', NULL, '2026-12-05 14:23:51', 'Đã phân công', NULL),
('PCBED8F5B39A3363A8', 'HD4EFAB5E9CCF4CF66', 'KY2026', 'NS2027001', 'TOAN', 'PT40475C46FE6E0A1D', 'KY2026', 'Chủ hội đồng', NULL, '2026-12-05 14:19:57', 'Đã phân công', NULL);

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
('PK005', 1, 'NS011', 'PC074', 8.50, '2026-12-03 14:00:00'),
('PK005', 2, 'NS012', 'PC075', NULL, '2026-12-03 14:00:00'),
('PK011', 1, 'NS026', 'PC108', NULL, '2026-12-03 14:00:00'),
('PK011', 2, 'NS027', 'PC109', NULL, '2026-12-03 14:00:00'),
('PK012', 1, 'NS028', 'PC118', NULL, '2026-12-03 14:00:00'),
('PK012', 2, 'NS029', 'PC119', NULL, '2026-12-03 14:00:00'),
('PK013', 1, 'NS030', 'PC128', 5.75, '2026-12-03 14:00:00'),
('PK013', 2, 'NS031', 'PC129', 5.75, '2026-12-03 14:00:00'),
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
) ;

--
-- Đang đổ dữ liệu cho bảng `phongthi`
--

INSERT INTO `phongthi` (`maPhongThi`, `maDiemThi`, `maKyTuyenSinh`, `tenPhongThi`, `soLuongThiSinh`, `sucChua`, `trangThai`) VALUES
('PT001', 'DT001', 'KY2024', 'Phòng 101', 9, 24, 'Hoạt động'),
('PT002', 'DT001', 'KY2024', 'Phòng 102', 8, 24, 'Hoạt động'),
('PT003', 'DT002', 'KY2025', 'Phòng 101', 11, 24, 'Hoạt động'),
('PT004', 'DT002', 'KY2025', 'Phòng 102', 10, 24, 'Hoạt động'),
('PT005', 'DT003', 'KY2026', 'Phòng 101', 0, 24, 'Hoạt động'),
('PT006', 'DT003', 'KY2026', 'Phòng 102', 0, 24, 'Hoạt động'),
('PT007', 'DT007', 'KY2026', 'Phòng 101', 6, 24, 'Hoạt động'),
('PT008', 'DT007', 'KY2026', 'Phòng 102', 5, 24, 'Hoạt động'),
('PT009', 'DT005', 'KY2026', 'Phòng 101', 5, 24, 'Hoạt động'),
('PT010', 'DT005', 'KY2026', 'Phòng 102', 4, 24, 'Hoạt động'),
('PT011', 'DT006', 'KY2027', 'Phòng 101', 0, 24, 'Hoạt động'),
('PT012', 'DT006', 'KY2027', 'Phòng 102', 0, 24, 'Hoạt động'),
('PT013', 'DT007', 'KY2026', 'Phòng 201', 9, 24, 'Hoạt động'),
('PT014', 'DT007', 'KY2026', 'Phòng 202', 8, 24, 'Hoạt động'),
('PT015', 'DT005', 'KY2026', 'Phòng 204', 17, 24, 'Hoạt động'),
('PT016', 'DT009', 'KY2025', 'Phòng 103', 11, 24, 'Hoạt động'),
('PT40475C46FE6E0A1D', 'KY2026', 'KY2026', 'A1', 0, 24, 'Hoạt động');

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
('TK032', 'NS020', '$2y$10$CRcLrOzDlrCK2bjwYK2RnODFlFcS0sj199MWUTAEzrDA4f93HNSR.', 'Hoạt động', '2026-12-05 22:43:20', 'SO', 'NS020', NULL, NULL, 32, NULL),
('TK033', 'NS021', '$2y$10$eBSAcCzFAGeRls0LzG365O1rh.YBLQE2/MXXvPccDiKNZDY9TadVC', 'Hoạt động', '2026-12-05 22:43:20', 'PHACH', 'NS021', NULL, NULL, 33, NULL),
('TK034', 'NS022', '$2y$10$aWg/ms9069IhaeRDpxxe4.g4mmAshExrm/9.VBnJ8VjYUZXghSsLa', 'Hoạt động', '2026-12-05 22:43:20', 'THPT', 'NS022', NULL, 'THPT014', 34, NULL),
('TK035', 'NS023', '$2y$10$3hnv20JPA3rSTj3e8hJrRu.H4gni6EqmJy4ZlK1VoC0tSril0MDN6', 'Hoạt động', '2026-12-05 22:43:20', 'CHAM', 'NS023', NULL, NULL, 35, NULL),
('TK036', 'NS024', '$2y$10$zq.Ex4y5FzYuyT6p3/ygUOIDhwyhztAqqGK9PLlw3qQMSvoPRFnGK', 'Hoạt động', '2026-12-05 22:43:20', 'CHAM', 'NS024', NULL, NULL, 36, NULL),
('TK037', 'NS025', '$2y$10$yeQ/OR.RJ1EvJOeWTOvtde2aSkPDFTOdsOUuwIDRKyv3whGNwWdCm', 'Hoạt động', '2026-12-05 22:43:20', 'CHAM', 'NS025', NULL, NULL, 37, NULL),
('TK038', 'NS026', '$2y$10$6OInu.T66kiHYopnyCpWlOaCWpBmcNfAnaFA8ywhmGVqRIyxzpKum', 'Hoạt động', '2026-12-05 22:43:20', 'PK', 'NS026', NULL, NULL, 38, NULL),
('TK039', 'NS027', '$2y$10$6Oem8H9xeN0Xq.edDEfHm.Xxbd6KiH/EC8iC2oA90rCOIdTG.jTmO', 'Hoạt động', '2026-12-05 22:43:20', 'PK', 'NS027', NULL, NULL, 39, NULL),
('TK04', 'NSPK1', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'PK', 'NSPK1', NULL, NULL, 3, 'phuckhao'),
('TK040', 'NS028', '$2y$10$D7PqY6oWadI0k/fMHNsT2OvAJl0PAZMly3Bk/jXL.Bkv76TsUcjdO', 'Hoạt động', '2026-12-05 22:43:20', 'PK', 'NS028', NULL, NULL, 40, NULL),
('TK041', 'NS029', '$2y$10$u9B/H9X/aDtQrnBT27/uxeGNtWyJpM04kRchlLL3o5oZsyWb7nfFS', 'Hoạt động', '2026-12-05 22:43:21', 'PK', 'NS029', NULL, NULL, 41, NULL),
('TK042', 'NS030', '$2y$10$LdmYdHH/94xlVTyuK0jGcew2KnDw/LFgoq5g.fsaW1HNQf9FDqwvW', 'Hoạt động', '2026-12-05 22:43:21', 'PK', 'NS030', NULL, NULL, 42, NULL),
('TK043', 'NS031', '$2y$10$4vPFt3Oh.nrj2bKrsVXd4O/P3DCKD4jswx0n6FvGFMJ8MehekXmtS', 'Hoạt động', '2026-12-05 22:43:21', 'PK', 'NS031', NULL, NULL, 43, NULL),
('TK044', 'TS089', '$2y$10$mGXryq/PhCqRL8oWfSCyQ.aIdC.vbJOFsiEQAXAwcCoTX0fZOX5GS', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS089', NULL, 44, NULL),
('TK045', 'TS090', '$2y$10$z7dIeQI.ysCbYnpC9zRRLOfLeQNfeZWJh6SblsHp8ILCZ2k4sqIwS', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS090', NULL, 45, NULL),
('TK046', 'TS091', '$2y$10$r3UGbAyV30NSDep9fL.ZqOtzttqAuX3p2f4sZ6ODDt2326PX0o.rq', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS091', NULL, 46, NULL),
('TK047', 'TS092', '$2y$10$Ii/m17nJ9ex/9hQ7etm5budNabTq0q8uwTJCwmLybjEfKXbfnPqJS', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS092', NULL, 47, NULL),
('TK048', 'TS093', '$2y$10$zUOyFffYDJiuH6qrzjwbkOu2bJXMxGQ1FA9bgPulus4hT0S8jP022', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS093', NULL, 48, NULL),
('TK049', 'TS094', '$2y$10$mvRWBcY9In4SB4EMUeUbYuNkrdU7i6RDEAzjaX0/VE.xEcxhyOwH.', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS094', NULL, 49, NULL),
('TK05', 'NSPHACH', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'PHACH', 'NSPHACH', NULL, NULL, 4, 'phach'),
('TK050', 'TS095', '$2y$10$rt6ZtZzjPpgpqTnsbgF04OeUgfLRq/vZrrEkrsmaRbaKH43xlbiKe', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS095', NULL, 50, NULL),
('TK051', 'TS096', '$2y$10$r/MJGWZebuSmZC1ZfuTHCOrmfedaf.2UssCQ0HW5NqJ5QqqYI6ru.', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS096', NULL, 51, NULL),
('TK052', 'TS097', '$2y$10$3748nqAA.L2p/zdsMBYGF.0/83eupcSbub/E1fUXGLbQfxkw/dYOS', 'Hoạt động', '2026-12-05 22:43:21', 'TS', NULL, 'TS097', NULL, 52, NULL),
('TK053', 'TS101', '$2y$10$0MWJ8v2JON0HcE7XdOagbOd.qL.Lrf/NqidRvUesrfohu5ZE1niYK', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS101', NULL, 53, NULL),
('TK054', 'TS102', '$2y$10$jNYc/I6/MFRPJA/Wmt1XbOqRysi4F4aI6HF/iNKckEF2/CDr62WCy', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS102', NULL, 54, NULL),
('TK055', 'TS103', '$2y$10$CZncDBYTs3o613m/YYLaleRxfgyef2Lcq/2Z3uGbmnXPSR8BR8OiO', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS103', NULL, 55, NULL),
('TK056', 'TS104', '$2y$10$iBo.O7O1F5nA465MqrZ6E.lvL6W9dfoWuQK7L4U8zxcf9fyRtEuCC', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS104', NULL, 56, NULL),
('TK057', 'TS105', '$2y$10$n0LLe4dyMOqJhat4EXK0aukpmC/LIuUobSaSVA/bRn2pxmMMQhz.a', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS105', NULL, 57, NULL),
('TK058', 'TS106', '$2y$10$HUPnVqQjksVcn8iVcU.GeuqPitYJzNHTr4aWBkTTa25eE.zJ4ozva', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS106', NULL, 58, NULL),
('TK059', 'TS107', '$2y$10$MYOaJVoXVSpibxYcXNrJU.ctIdqqyvrOMBIuV.7PD2ju/w75GI3w.', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS107', NULL, 59, NULL),
('TK06', 'NSCHAM', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'CHAM', 'NSCHAM', NULL, NULL, 5, 'chamthi'),
('TK060', 'TS108', '$2y$10$pgCg.jbTfbOiMOzhLGqYoulYXbwgdTh0bzjN4LPrgeV1Yx526u9EC', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS108', NULL, 60, NULL),
('TK061', 'TS109', '$2y$10$QwY2c.iuMaw0grNb5OPCFefaK/jeYB4j3DKIfXK5QQDEcYRnwI3Ri', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS109', NULL, 61, NULL),
('TK062', 'TS110', '$2y$10$gtqhGbBd/Rg.mqsdpsmeW.TmgCJPsp0HvhifgPVCWcUzGuyojFQOq', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS110', NULL, 62, NULL),
('TK063', 'TS111', '$2y$10$HqsRr6AFrbze9.ElFl1S3unUkvb1B5Kvywln0y.qBX3Lo5m/8pYAC', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS111', NULL, 63, NULL),
('TK064', 'TS112', '$2y$10$4kBHgoy2PA6a3t8AhV8VbOkQKykHUQbInJ0DtBCz4t.Y2ipvaGvMC', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS112', NULL, 64, NULL),
('TK065', 'TS113', '$2y$10$.CvF7syVuXgJwtGKHG26..e/baNaXmX9JP9IVyj08NtxCEo6FttL2', 'Hoạt động', '2026-12-05 22:43:22', 'TS', NULL, 'TS113', NULL, 65, NULL),
('TK066', 'TS114', '$2y$10$pry2WNlezlVYzV8ZckSP9eaZgqp3uye3LkKe/aoUyELb50lV/I1fq', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS114', NULL, 66, NULL),
('TK067', 'TS115', '$2y$10$zQveK0VkZ/GmfAjwg/ZzwOT6uabeGaGzJmxRtK9qnQYyqHMJuKkiW', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS115', NULL, 67, NULL),
('TK068', 'TS116', '$2y$10$pcuc.jieVNVPLXcjJNxxN.asTTq9WSBKKPYyXCoYVQkFEu1v3sCJy', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS116', NULL, 68, NULL),
('TK069', 'TS117', '$2y$10$Mmjj7OBfgFocVNiyiTtfmuEH9we137stNwFJ1XV0zcAEqg84xRftW', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS117', NULL, 69, NULL),
('TK07', 'NSTHPT', '$2y$12$iRW3F1wAZZ7szqWdJoGFnu91yS/4VmcL6.VFhtY0MyBKaRTf6u.CK', 'Hoạt động', '2026-12-04 23:07:04', 'THPT', 'NSTHPT', NULL, 'THPT01', 6, 'truong'),
('TK070', 'TS118', '$2y$10$CzP6wbqnPnFkSRYcpnmAMuWXLRovAxUBu56zSX3DVSLHrTHeutkgy', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS118', NULL, 70, NULL),
('TK071', 'TS119', '$2y$10$yFSqHpGuvM729d47//l87uTRgrwK.f5msaEzfCGLyz2jzs8f0oMJu', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS119', NULL, 71, NULL),
('TK072', 'TS120', '$2y$10$KikI16XXN/ouIYzRLnT5SutQ38HlqstvYA8i96kI06VsySKSEwMIW', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS120', NULL, 72, NULL),
('TK073', 'TS121', '$2y$10$OsbuozzPOY2wnCrZ9JK7quI0ZM/mD7HNrXrgYOJ6iHcEQEfM/R6IK', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS121', NULL, 73, NULL),
('TK074', 'TS122', '$2y$10$oNU68IUQizxNPjSB6EzRMuiKz8RjaLwutDfd8mBxCb17G6BLiH0vm', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS122', NULL, 74, NULL),
('TK075', 'TS123', '$2y$10$e.SkQzb6XP5MbFR4u4UBIO7vepYjYJS1QNebz1C2GpZLnfC5fBjiC', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS123', NULL, 75, NULL),
('TK076', 'TS124', '$2y$10$x8VOmdeU50kmBp8m/aWt5uU6nw9kF0sWn.XbpJO5qOMZxQ7gBjVqq', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS124', NULL, 76, NULL),
('TK077', 'TS125', '$2y$10$lu5qtXblxqlm/.3ACMCZSuwqz1wJNsKTupK7bfuwcRBz/8O8YMpBy', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS125', NULL, 77, NULL),
('TK078', 'TS126', '$2y$10$2K8op3IajkbK4XOEc5qGJeRKDVquprjwcGBYHwgcP3XRUThNazoei', 'Hoạt động', '2026-12-05 22:43:23', 'TS', NULL, 'TS126', NULL, 78, NULL),
('TK079', 'TS127', '$2y$10$phz5PozxzFChHmTiduCjFehZiQuC0x3tUXdWkqzYV35odD/jKfd8S', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS127', NULL, 79, NULL),
('TK080', 'TS128', '$2y$10$xgh0HxvjG1We5ExRZHqmpO17Xn6lCPG1R/iaRC6a2ubre8Ab1L5JS', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS128', NULL, 80, NULL),
('TK081', 'TS129', '$2y$10$TIaRuo.SPMLAbIwmAWALXu4SP8gab05qd8uqN4cUos612HPVQhaq2', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS129', NULL, 81, NULL),
('TK082', 'TS130', '$2y$10$FbXzuwKtbKfuzIoFpuYjQeqmCJD0eE/5qS06UkRUhBqwwGk2o4WYq', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS130', NULL, 82, NULL),
('TK083', 'TS131', '$2y$10$A1l9KNQSyjbPVEmaI/5Eo.NShtgK5CJlobjFHURPIOHEcNfvgQh9m', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS131', NULL, 83, NULL),
('TK084', 'TS132', '$2y$10$yl4gGTd8gSDfadziM2u6MOoHDTKDH4Qzk6lvCiijiQ1aJSkd3Ts0y', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS132', NULL, 84, NULL),
('TK085', 'TS133', '$2y$10$BxjK.jRp35.clzb03JxKEuCZ1kMbSJwakL5ofbjUb8HcS63uBkFJK', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS133', NULL, 85, NULL),
('TK086', 'TS134', '$2y$10$qnAmjHYvsniUFPWYcAnFD.3tDnRvRB1ELXybObEln5BC1epwZEDVS', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS134', NULL, 86, NULL),
('TK087', 'TS135', '$2y$10$Yedkob2wHgTjN6gjyc/tcu6K6unBbP2ITqNKLu9ZxwKo2MdP4tTjO', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS135', NULL, 87, NULL),
('TK088', 'TS136', '$2y$10$mUT56AQwOXoDGq3elrHYguMpDi03yz79jW6kWOBTbNkMxowZk0Wgu', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS136', NULL, 88, NULL),
('TK089', 'TS137', '$2y$10$Ge9.7ACyP8W4O2dbR46vruQP82EJJUw57W2xeSaFhatsAQk/.LvFK', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS137', NULL, 89, NULL),
('TK090', 'TS138', '$2y$10$ETEiVMrTyYIkGvQiHCJt6uX0K3IV0zCmk35ksctbeTOuurFDJEy.6', 'Hoạt động', '2026-12-05 22:43:24', 'TS', NULL, 'TS138', NULL, 90, NULL),
('TK091', 'TS139', '$2y$10$FhfuthUBq9AMzYrXLNwFKeOjgC5vWmKH52ma6l0ofGPtJ.lkNqzVi', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS139', NULL, 91, NULL),
('TK092', 'TS140', '$2y$10$Kh8LvcmRcDOWnwH3F49ZgO7B7JIBk1wnaVSvejXZq6I0xuj/bYR3m', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS140', NULL, 92, NULL),
('TK093', 'TS141', '$2y$10$ijYs4nTlFFHFAOF/OYqzmuY8SoMgTtxepr3tQAiMInp9Z4WKMrVI2', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS141', NULL, 93, NULL),
('TK094', 'TS142', '$2y$10$x/yUkfSBDrxFhyBQ6WU86eptIOBdAug.17yEChzQK1LNT0y9wbZCG', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS142', NULL, 94, NULL),
('TK095', 'TS143', '$2y$10$HxDrMNrjXUbYERNMImQm3.WuTuRd19bSFQVGqJ/SjRW/UXpISDzlG', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS143', NULL, 95, NULL),
('TK096', 'TS144', '$2y$10$Plf.Rxg27fFF1nA9gmpKuu2H4EmsLoJpG4KyMZtRutxLQrGciSBXe', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS144', NULL, 96, NULL),
('TK097', 'TS145', '$2y$10$gl0a8SRhm.HYQm88bhdvyem5yJF9sYIwg.kQ/obqexYYb3qbJBjzi', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS145', NULL, 97, NULL),
('TK098', 'TS146', '$2y$10$EkbFkdYc59/7oyxjMwkzyOGQf9vh9B4q8K23xmB3GdP0ZCZhwXE9i', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS146', NULL, 98, NULL),
('TK099', 'TS147', '$2y$10$HK0Lo4FtbHoYXPzqGrVnzeITQ2W6ZRMNBIrTXxiE7MHqf2EStd6za', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS147', NULL, 99, NULL),
('TK0F357BF84C40BF6E', 'TS012', '$2y$10$YN5RQ9HlvESMaRGcgKt5X.tYE0KDUh1Kgh620n27Uyhh6vuqLBq8u', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS9B6DF680D4D6F6F6', NULL, 7, 'TS9B6DF680D4D6F6F6'),
('TK100', 'TS148', '$2y$10$mOz5uJY.bnXHrZ7C/yF7WO2sGc88kRCH.u9rcLKlCeTOvIXaIdOIG', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS148', NULL, 100, NULL),
('TK101', 'TS149', '$2y$10$wLW4QUswrp2B8gvXokGY7.ggX/apWM0aF7tgGiDXQBEWihGMBZFBe', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS149', NULL, 101, NULL),
('TK102', 'TS150', '$2y$10$IU7sHUQVIKQiDGR2Tk.1aObl9Ny.2UFQyog4QYbEfqgBgUPp6pha2', 'Hoạt động', '2026-12-05 22:43:25', 'TS', NULL, 'TS150', NULL, 102, NULL),
('TK103', 'TS151', '$2y$10$wgGCOXchKZPQQe0HAU7SRe5l8gEjgL3wk290ffTEECKerzT9F2Ok.', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS151', NULL, 103, NULL),
('TK104', 'TS152', '$2y$10$vkAzc8E6Oxi.V9Hr1nz3.eiSExu9axOk3ZCboQvnoGsZ5i8kFME8K', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS152', NULL, 104, NULL),
('TK105', 'TS153', '$2y$10$CDOEt8ZkI.KTX9F4F6Hb/eUssGSwXoUhqe.oU7fyhnvwqTnqRNEfu', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS153', NULL, 105, NULL),
('TK106', 'TS154', '$2y$10$84ZK7DjtL.LvKcg8WbCItOZgpHznJ5uwgnM.RFmsYyVyzbqSy615e', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS154', NULL, 106, NULL),
('TK107', 'TS155', '$2y$10$t3eoAhAK7f/SBRo52s4FFekzYYES/OK3pNGlB4EJJllbE7XrHKUFm', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS155', NULL, 107, NULL),
('TK108', 'TS156', '$2y$10$lm42LfJtlbjqecyaZijHjO460soVDOHjbv.tiR.L80oqQYZPiYUwO', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS156', NULL, 108, NULL),
('TK109', 'TS157', '$2y$10$yhV.56K1ohtto6da9EQZ5eMUD.1WsD3.bJfkUP7AM0Siyu/zGg9pG', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS157', NULL, 109, NULL),
('TK110', 'TS158', '$2y$10$U2X0bWjxGBPZ3iglmc4LJ.oDIoh1BblQ.yFhQQXuB7V392512Nooq', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS158', NULL, 110, NULL),
('TK111', 'TS159', '$2y$10$G.7u4cOAo370ooJLkVsw3eyzLgGcGmoCteJRUhZJay7sBM7a/THpa', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS159', NULL, 111, NULL),
('TK112', 'TS160', '$2y$10$4tJukh5bfpves9mVZnkvzugkLRLroRxY.vYVNNg/xbLkBY3rcgnp6', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS160', NULL, 112, NULL),
('TK113', 'TS161', '$2y$10$rUXij3L3rZ.0Ud8SFzm.Lu27VJky0HVo7v7CqW236muey7C.ABDQu', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS161', NULL, 113, NULL),
('TK114', 'TS162', '$2y$10$bs0m4WP7rrcR17PoaSeS4.S8SMov1uQ.DFdocua36daSHwTFEQU1S', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS162', NULL, 114, NULL),
('TK115', 'TS163', '$2y$10$BOhczvAuYuS3VsQaus0xf.0oghwHhuzra//fcdTLTsLjEFveesD/e', 'Hoạt động', '2026-12-05 22:43:26', 'TS', NULL, 'TS163', NULL, 115, NULL),
('TK116', 'TS164', '$2y$10$5tlZLuo.bVxF91NjT3yZK.KxDQyZN/a5LrM3YZXaLMUGxbRXFclTK', 'Hoạt động', '2026-12-05 22:43:27', 'TS', NULL, 'TS164', NULL, 116, NULL),
('TK17038F7CB8585F54', 'TS015', '$2y$10$4TEUiCvkckYe2wboJQ20n.iNfxDby4siZ4iPI5FjWFkOp7RiNJDfm', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TSA8CA17EDCDC965EF', NULL, 8, 'TSA8CA17EDCDC965EF'),
('TK222F6DD4484EF7FD', 'TS002', '$2y$10$ntRXQyMORxWj/42fLaS51OyOA81M7VVL5HGVRLPQeRgxj8ymfT.Ve', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TS1713351D8C4C86B9', NULL, 9, 'TS1713351D8C4C86B9'),
('TK31AB30E840BFC895', 'TS001', '$2y$10$FLcp5q579LbR./tjbwCaduh9Vg7x53jP9A8nmPQ7wR7bmjBm4.a1a', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS0FAE0F6DA52BCE58', NULL, 10, 'TS0FAE0F6DA52BCE58'),
('TK3D13418059977F05', 'TS003', '$2y$10$yC0WTx/AWqJ84MXQm5IVieV5IqNFZ7I56z6lj/OxAsOQCV/B4TG7.', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TS26A89C88795122E4', NULL, 11, 'TS26A89C88795122E4'),
('TK561B73D81DC7EECB', 'TS014', '$2y$10$QQ03pqeU4r5T8tqZbmBk0epN4R8IVmOYxIKJvADKEtXFJ4KZD6jF6', 'Hoạt động', '2026-12-05 02:09:58', 'TS', NULL, 'TSA83EFEC33BE39BA3', NULL, 12, 'TSA83EFEC33BE39BA3'),
('TK60C0EDF28859D7C2', 'TS013', '$2y$10$MV0vyuZ9yuDOcOKAG0j9HuAvjp70KbTi443LGOUjTXu12iqRuhRB2', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TSA5AFCB2D437A905A', NULL, 13, 'TSA5AFCB2D437A905A'),
('TK73C6BABDEF20AE20', 'TS008', '$2y$10$NTi/UXwYcXKrtBCOnfVpQOrDYHRKKVnq0z4Z.Xn2KBsuhcXjnnMbm', 'Hoạt động', '2026-12-05 02:09:57', 'TS', NULL, 'TS784B73BB94952AF1', NULL, 14, 'TS784B73BB94952AF1'),
('TK7584158964830997', 'NS2027010', '$2y$10$AN58SQuvcPBR.FlVUa/L2u81UJcE0uc5hKzonmIWBAoCPt6.noj8W', 'Hoạt động', '2026-12-05 02:25:00', 'CHAM', 'NS2027010', NULL, NULL, 31, NULL),
('TK7584158964830998', 'NS001', '$2y$10$zsfdeuhkDYXtL11Uf2tE2ewUWqfpo4z1OZ69/fw556d/MTZhI4UNy', 'Hoạt động', '2024-04-15 07:00:00', 'ADMIN', 'NS001', NULL, NULL, 7584158964830998, NULL),
('TK7584158964830999', 'NS002', '$2y$10$CqtNfH8sZ8hn7HSjvPWgOu2Qe3zpzF/3OA6Bu4JTVQSOqBfyXFMxe', 'Hoạt động', '2024-04-15 07:00:00', 'SO', 'NS002', NULL, NULL, 7584158964830999, NULL),
('TK7584158964831000', 'NS003', '$2y$10$THlZBiY6KNqQeWvfeQVR4uwjUlRnrpHkx0DWJUz0tNo22SNXYQ8n6', 'Hoạt động', '2024-04-15 07:00:00', 'THPT', 'NS003', NULL, 'THPT011', 7584158964831000, NULL),
('TK7584158964831001', 'NS004', '$2y$10$9USdTOWj7GIy1vQkqzaOqeeVnNtDI4xMwKGr05F4zwf8Lz6dLuhOW', 'Hoạt động', '2024-04-15 07:00:00', 'THPT', 'NS004', NULL, 'THPT012', 7584158964831001, NULL),
('TK7584158964831002', 'NS005', '$2y$10$drnucZraKqTNDuXocfJieeufMG9mfq8RiAqDL7smdctpInkd2h0pu', 'Hoạt động', '2024-04-15 07:00:00', 'THPT', 'NS005', NULL, 'THPT013', 7584158964831002, NULL),
('TK7584158964831003', 'NS006', '$2y$10$YbI4IbVwN7HXr9bWCqmmQ.NYMXp8KTcEvX03f.l6v36BiDoJ7dNCu', 'Hoạt động', '2024-04-15 07:00:00', 'PHACH', 'NS006', NULL, NULL, 7584158964831003, NULL),
('TK7584158964831004', 'NS007', '$2y$10$VGez7a/SagOV2o9jstsZjuopw5wVxYsaGcYCYvZ5b6FuwsX8h6Eeq', 'Hoạt động', '2024-04-15 07:00:00', 'CHAM', 'NS007', NULL, NULL, 7584158964831004, NULL),
('TK7584158964831005', 'NS008', '$2y$10$3/3Woka1i8QJZz/vsPkBQ.qQnkh2jqv/bFTKKyTTY5hK.D8cR7eg2', 'Hoạt động', '2024-04-15 07:00:00', 'CHAM', 'NS008', NULL, NULL, 7584158964831005, NULL),
('TK7584158964831006', 'NS009', '$2y$10$MGYfIWer5nKGhkvOLG1fseJl.c9ic8A10fbgdWz69SlWNwXq8cnWS', 'Hoạt động', '2024-04-15 07:00:00', 'CHAM', 'NS009', NULL, NULL, 7584158964831006, NULL),
('TK7584158964831007', 'NS010', '$2y$10$MOHRuT8kB5tnRKu3eALp0.MNo5BhQWbsLlv1MevvFTvD9K8h9pY/u', 'Hoạt động', '2024-04-15 07:00:00', 'PK', 'NS010', NULL, NULL, 7584158964831007, NULL),
('TK7584158964831008', 'NS011', '$2y$10$zh2KgCOXvxvqUchOAiSv0uu9ZH9BwR47FKH9pUDAl8aXs4WWNrov6', 'Hoạt động', '2024-04-15 07:00:00', 'PK', 'NS011', NULL, NULL, 7584158964831008, NULL),
('TK7584158964831009', 'NS012', '$2y$10$50AHwJbeRJipuUqFjXRneefBvyYoUHcigMSdlPU7dd.a7zBTuCo7e', 'Hoạt động', '2024-04-15 07:00:00', 'PK', 'NS012', NULL, NULL, 7584158964831009, NULL),
('TK7584158964831010', 'TS021', '$2y$10$IOHlTbLmJW5hAq38jxbjR.mDakTHyJoskuZqVCfP57wj6uRHHL/66', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS021', NULL, 7584158964831010, NULL),
('TK7584158964831011', 'TS022', '$2y$10$8hCf5hw0NgT42Pqz/nqh/ePxckb7NUG.3Ob6W1t8VJTicYjn9WFsS', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS022', NULL, 7584158964831011, NULL),
('TK7584158964831012', 'TS023', '$2y$10$vw7pkXdxjbeOoOxc.mnC5eBrk2OQjvS0pNe7h4xq/IZluYMDnRTXO', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS023', NULL, 7584158964831012, NULL),
('TK7584158964831013', 'TS024', '$2y$10$N8BK6dBbBYND6zXEPnm0KujLETRKIcwS8uK71oJuqfW.er0v7FD2a', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS024', NULL, 7584158964831013, NULL),
('TK7584158964831014', 'TS025', '$2y$10$Qur3rrAU0f/Vliiknjuj5OVRTn.uAvCb5j1Cm7mn7ItUpEm8jFFy6', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS025', NULL, 7584158964831014, NULL),
('TK7584158964831015', 'TS026', '$2y$10$5CxIP/776rLigJzLES7ineBwaBeJJfYtYUfeHcW8VD08Vkws6OxTa', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS026', NULL, 7584158964831015, NULL),
('TK7584158964831016', 'TS027', '$2y$10$uRTM1/NTTcgxsn0BN903qOlt39j2oiuC92Kx6x028FN.Y03tvXGIm', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS027', NULL, 7584158964831016, NULL),
('TK7584158964831017', 'TS028', '$2y$10$IQBD5kKPZyivj1Ju1J.1euK8knkebJCwii/DhvThblRBXyib.HlGm', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS028', NULL, 7584158964831017, NULL),
('TK7584158964831018', 'TS029', '$2y$10$uHc/V6Nydv2RpS5/K91ARORCRCYM.9ybo52G4xsP1CyX02L0cN6Ve', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS029', NULL, 7584158964831018, NULL),
('TK7584158964831019', 'TS030', '$2y$10$afrlGb4BW05O1accvYCekOFR/vmbPTfVOeIUFS6emmQpXpr1D2PoS', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS030', NULL, 7584158964831019, NULL),
('TK7584158964831020', 'TS031', '$2y$10$SKLbrhSYVTshRi45meIZVuIlk2pSJ2gTLnAnpqNutdDAwr8UgJDqu', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS031', NULL, 7584158964831020, NULL),
('TK7584158964831021', 'TS032', '$2y$10$x3tes3SlWOIQ1WhK.TtuFubYb8PpGEphZh0hHEcKv3/BxPVW/F4r.', 'Hoạt động', '2024-04-15 08:15:00', 'TS', NULL, 'TS032', NULL, 7584158964831021, NULL),
('TK7584158964831022', 'TS033', '$2y$10$b6u345cfh3NT08rJmjeilOyMI.JJVUTd4HukeQSeTfyC8eTo62vYG', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS033', NULL, 7584158964831022, NULL),
('TK7584158964831023', 'TS034', '$2y$10$hBSsCffqM/.dvdlvN6x6e.s3NbDMATPTNdO5pFFDCejv1zrxoxZgW', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS034', NULL, 7584158964831023, NULL),
('TK7584158964831024', 'TS035', '$2y$10$dM8dKWxZtCdS/wkee9Mm7.bbCytcznJ4tmERCdrgP/gqhtPzIrage', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS035', NULL, 7584158964831024, NULL),
('TK7584158964831025', 'TS036', '$2y$10$ZUP68b.RD94kjRp3AgBQGu.k7E0aVOqWpkm8/eWFjBEff91jtr9pm', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS036', NULL, 7584158964831025, NULL),
('TK7584158964831026', 'TS037', '$2y$10$.d6sWc9EG8rWNYsytT8ciuB.Gq1Yk35Od6qGMb986sD4IAPb2rRuu', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS037', NULL, 7584158964831026, NULL),
('TK7584158964831027', 'TS038', '$2y$10$3eEeVZiYgkcqCbIrCU/4eeg5tcZGt.1lvDp3n1.a42OunqcLLMdbS', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS038', NULL, 7584158964831027, NULL),
('TK7584158964831028', 'TS039', '$2y$10$bWKPcLv7DFBs4aPfvlyYMOrTx261Mh.O3rvoG5AWOvaEnTS859EJK', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS039', NULL, 7584158964831028, NULL),
('TK7584158964831029', 'TS040', '$2y$10$HynyWxhN1LMGaXzjf1l.eupaQbxUB5zkmAE7h9gYBEsM0dWZkeJFi', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS040', NULL, 7584158964831029, NULL),
('TK7584158964831030', 'TS041', '$2y$10$co8Vz.N9SFD4sA5QadlFv.G80fRfGNsxjAVojQh1ZYt/.PBE8OjrK', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS041', NULL, 7584158964831030, NULL),
('TK7584158964831031', 'TS042', '$2y$10$iaKm3RtcBdHD9RgJOZq/P./cw5hb.ZFi7nYFj.QXo5R8BOdruwG7W', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS042', NULL, 7584158964831031, NULL),
('TK7584158964831032', 'TS043', '$2y$10$srVkfVDpuYk1ruIkPtR7WOvYwVW8XVFaxmJ7NuO/gXu6Xelw1yWmy', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS043', NULL, 7584158964831032, NULL),
('TK7584158964831033', 'TS044', '$2y$10$3ISLMiA8VEvjnXCHEHljN.KlFXr5qh0xfntTuLPrwMCNIZZVT8jOa', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS044', NULL, 7584158964831033, NULL),
('TK7584158964831034', 'TS045', '$2y$10$HH9bhYWiJylJzbLb9okSUebzimwEBpdqkNrSU/rI3pDycdHr4zeFi', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS045', NULL, 7584158964831034, NULL),
('TK7584158964831035', 'TS046', '$2y$10$LhkfDkPf8/vRhEHK0ELn0OJOBD/tHrZ3xUzIGbPj5CMl/XQmHYCNG', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS046', NULL, 7584158964831035, NULL),
('TK7584158964831036', 'TS047', '$2y$10$vg54s10xqBn133AfMcF/OOiB1Jd4OHiRAH3xddnh2bgqwE8dbVA3W', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS047', NULL, 7584158964831036, NULL),
('TK7584158964831037', 'TS048', '$2y$10$gIziymmOrnsD3qEV/1c8F.AdrE6WwdFMbSf20ZTttbxKsb.9YTrh2', 'Hoạt động', '2025-04-15 08:15:00', 'TS', NULL, 'TS048', NULL, 7584158964831037, NULL),
('TK7584158964831038', 'TS049', '$2y$10$VlNbuSkOOd4lmt8sV5gEtecieCIZ8WA8yNFxwhkHdP9ZMsjBiypEa', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS049', NULL, 7584158964831038, NULL),
('TK7584158964831039', 'TS050', '$2y$10$8eeKK2dl9x.c8/TxSuT1geZDMyBY7BgeNxylMLP0nF.lwqf08a0sC', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS050', NULL, 7584158964831039, NULL),
('TK7584158964831040', 'TS051', '$2y$10$V6nhYrp9pZkRpAGQdhgKk.Ldo8hkM3pGOfqtwQM0NbjrIVxT8RmxW', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS051', NULL, 7584158964831040, NULL),
('TK7584158964831041', 'TS052', '$2y$10$9GbMLDYNK6ehQS3N60G9u.VUm9QUaFtE04JAjMCyW7QrIE2ldjEtm', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS052', NULL, 7584158964831041, NULL),
('TK7584158964831042', 'TS053', '$2y$10$TGJkoYfj34uFgPIw0Vq4xu59NOMXm5e/bzyvTO4YM7mXNr3coVlGm', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS053', NULL, 7584158964831042, NULL),
('TK7584158964831043', 'TS054', '$2y$10$NFm8JPMxBuEwsDyrn.7OQu1Wz196/0QtvBE.Rsp5uDDNcbjK9AlP2', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS054', NULL, 7584158964831043, NULL),
('TK7584158964831044', 'TS055', '$2y$10$fBlxawDOyG31wkmWh9RNNeVYgMx7dbPaU.5Oam8Gt5mZ./VG0P6CO', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS055', NULL, 7584158964831044, NULL),
('TK7584158964831045', 'TS056', '$2y$10$sZ1QM5NDeIQfqWc.dvifJumrpUqq/6ndDx.B8YatxMouAUl2JmqEy', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS056', NULL, 7584158964831045, NULL),
('TK7584158964831046', 'TS057', '$2y$10$ZYSpn3iXvIQfunBfgYuLqOPb7fpHHYMMSlHPW3o4s/5qqvPAYvYMS', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS057', NULL, 7584158964831046, NULL),
('TK7584158964831047', 'TS058', '$2y$10$0tmfnEx80dZ/pQveGmMjAeOzct5BOduuqgMl0xIeczsSasbnwwOB2', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS058', NULL, 7584158964831047, NULL),
('TK7584158964831048', 'TS059', '$2y$10$1Gr2HFMvyqO/719BZ6dm4O5.ffW4pnBdLl.wo7AI4wzDjWgPRh0A2', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS059', NULL, 7584158964831048, NULL),
('TK7584158964831049', 'TS060', '$2y$10$L2OW2KiJyvcIGlkzSs3v/u1FUIQJ//6tV3kjaqKTfoGaZZIbdDhFm', 'Hoạt động', '2026-12-02 08:15:00', 'TS', NULL, 'TS060', NULL, 7584158964831049, NULL),
('TK7584158964831050', 'TS061', '$2y$10$4qOaEdMYn45v4PW.WgqJl.QVtQax1/L3luI0q9eGi9yy46BNGOoo.', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS061', NULL, 7584158964831050, NULL),
('TK7584158964831051', 'TS062', '$2y$10$D95Sj.njz1JmLdK6BCyMy.pCnv54uskQxOy86HYmUKuxC4t7Eqw0m', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS062', NULL, 7584158964831051, NULL),
('TK7584158964831052', 'TS063', '$2y$10$T24MIqscm2bP8HnS7O9RWe0gklRVAP82gVpgQHBkvMn1UcnX4Znju', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS063', NULL, 7584158964831052, NULL),
('TK7584158964831053', 'TS064', '$2y$10$jZrs4MtzEtKG3HosVZF0AuF/yow1V8OLCK6HTPSZbuzN4.x2IV6e2', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS064', NULL, 7584158964831053, NULL),
('TK7584158964831054', 'TS065', '$2y$10$NRjB7B.WQxWqUhN4Ff5nv.Y4S8TFNz73HcLivbwWaGVM5iyh90wSq', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS065', NULL, 7584158964831054, NULL),
('TK7584158964831055', 'TS066', '$2y$10$zdNX.mTqwsqeUJKLs6U7ZuSAUmE6cLPmSWAYi1rc4vTPZ2r/PtO..', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS066', NULL, 7584158964831055, NULL),
('TK7584158964831056', 'TS067', '$2y$10$7zs.0TC4GDvNRi87nWTUTOkNgTTv2sOG7edjrITRVWFlC4hHu80VS', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS067', NULL, 7584158964831056, NULL),
('TK7584158964831057', 'TS068', '$2y$10$qmTGV/J2TEkOOE7mDYRC8ONSxUoHYaB7WB99sTJ.MXaWSZ23rIMaa', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS068', NULL, 7584158964831057, NULL),
('TK7584158964831058', 'TS069', '$2y$10$VkFr4GaMUDngww6nBxWTfuNaHoLCfeN1mJNUiZAfn7tLsswVQ8v2S', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS069', NULL, 7584158964831058, NULL),
('TK7584158964831059', 'TS070', '$2y$10$cbOODVez0PzZkUIu0QeOHODOkLVbnMUxh5vguTGLamOUMV1yOVtl2', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS070', NULL, 7584158964831059, NULL),
('TK7584158964831060', 'TS071', '$2y$10$fYUnpQCAJrLtPDG1BF1.fO.noBqdZlyv4xQeGe5r.oLCtuHoNfa6y', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS071', NULL, 7584158964831060, NULL),
('TK7584158964831061', 'TS072', '$2y$10$/o6V7hRUb3Tt0Xffxz0YSebvQzz42UKC4UmFURMFK9YuxgVScoGOS', 'Hoạt động', '2026-10-17 08:15:00', 'TS', NULL, 'TS072', NULL, 7584158964831061, NULL),
('TK7584158964831062', 'TS073', '$2y$10$LTUFaECJczzOdddGQPuy3.7lMFkGe.y8OMkocy7mc5YmQPiUXNuUe', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS073', NULL, 7584158964831062, NULL),
('TK7584158964831063', 'TS074', '$2y$10$JdxH721sZi3CI.fUmXrHJeaVawY8PxPbvgz1acqvIFffsu6b1A8Py', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS074', NULL, 7584158964831063, NULL),
('TK7584158964831064', 'TS075', '$2y$10$g9jsm3xKpK5y9ceangQhIebnWp32AGJw9KzE4G1QjeIuO8xNs2lSy', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS075', NULL, 7584158964831064, NULL),
('TK7584158964831065', 'TS076', '$2y$10$STwx0CSwHPb3lwGp90mubuMQkvafS4TFzbQgu16zVZ9q97e4S6iuC', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS076', NULL, 7584158964831065, NULL),
('TK7584158964831066', 'TS077', '$2y$10$aQhM6tf98WaFqqcQw4B.7uhpJfzgW0qGv0KyglcXRPd2upJAcBAJC', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS077', NULL, 7584158964831066, NULL),
('TK7584158964831067', 'TS078', '$2y$10$m5t0SzaTUWEw1qIGBopqu.tPQEj2l25f9LJXgdySs8SwVfAB5wH8a', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS078', NULL, 7584158964831067, NULL),
('TK7584158964831068', 'TS079', '$2y$10$Et.TSTgsqOIKgmFfv.92XOnzwLRPOKEWz2jj3n42FrpZ.LjnVtstO', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS079', NULL, 7584158964831068, NULL),
('TK7584158964831069', 'TS080', '$2y$10$WpKvw7SMB5bctRuNeSGu/uG2zX3UDH5HcL6yizPmKUyDJErBtes2C', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS080', NULL, 7584158964831069, NULL),
('TK7584158964831070', 'TS081', '$2y$10$6e2grJlskLGoaXBlh5xu/uKdE7TcIG/MMg4w66JH76Y8c3T2L8Zhu', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS081', NULL, 7584158964831070, NULL),
('TK7584158964831071', 'TS082', '$2y$10$ZXKcOwEfKUVbMqbnDnFJGemS.4kL8T/qRy5e9j4e0yX1OuCXkVWj.', 'Hoạt động', '2026-10-24 08:15:00', 'TS', NULL, 'TS082', NULL, 7584158964831071, NULL),
('TK7584158964831072', 'TS083', '$2y$10$B.XmWQwS4uwZbEEqVG65U.D86IfJpgEP44.YThQuSKSiDb.ICvaUO', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS083', NULL, 7584158964831072, NULL),
('TK7584158964831073', 'TS084', '$2y$10$8grXJXHuVBxSnl1xxGF6aOlI3XiR9cDnL48MK6LrPS0scc21dd/2.', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS084', NULL, 7584158964831073, NULL),
('TK7584158964831074', 'TS085', '$2y$10$rNnqksKBKM4gbXDYcJEgGe/POsgkQ.zUIxb5oHzza.Rht47oI.1wi', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS085', NULL, 7584158964831074, NULL),
('TK7584158964831075', 'TS086', '$2y$10$3mGPPW0Ffa2Y4TTZrS0wN.dUfXkuF4gInOv9V18lci8uTBgZV4zSq', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS086', NULL, 7584158964831075, NULL),
('TK7584158964831076', 'TS087', '$2y$10$rN61K8jWI6Bw.CnZCJPzTeXxic0Jh6q7bXEB1bjEXl3W3B82KLjHG', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS087', NULL, 7584158964831076, NULL),
('TK7584158964831077', 'TS088', '$2y$10$Ez7Rt3hUW/2lDMWZe8IRkOL.NNWCvivL6ZcKt6pdAxWDcS3aawEQi', 'Hoạt động', '2026-12-05 08:15:00', 'TS', NULL, 'TS088', NULL, 7584158964831077, NULL),
('TK7584158964831078', 'TS169', '$2y$10$6QDEHFSUS/vnWh8BzCYdluWucY76RNeGVLQFaZDqshi2OWDqKUmiO', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS169', NULL, 7584158964831078, NULL),
('TK7584158964831079', 'TS170', '$2y$10$96bVayEMtt39c89WkhxIvuYaT3ccc9WgueP5SEtesx4bpSE2nCI26', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS170', NULL, 7584158964831079, NULL),
('TK7584158964831080', 'TS171', '$2y$10$u/mnjhuDabpffvcHIYaHTe/qL63vru9SVUGz2E2nNrQYcyb4UkZnu', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS171', NULL, 7584158964831080, NULL),
('TK7584158964831081', 'TS172', '$2y$10$WOiBR2rMTBkkg7Z8OOEHGu6qwboUAJpsL8XhYWoQAtnTSA.w1OrEW', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS172', NULL, 7584158964831081, NULL),
('TK7584158964831082', 'TS173', '$2y$10$GY4IBE1w5EgE52.XKiVB/.zXWYKRE0CuCDAKPh6GHwcVvplbcfFQe', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS173', NULL, 7584158964831082, NULL),
('TK7584158964831083', 'TS174', '$2y$10$9syY9dKpUWNMRikkrZ6KGOhtbC5N0BP66W1AGBSOJ4nONBQ2gulEm', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS174', NULL, 7584158964831083, NULL),
('TK7584158964831084', 'TS175', '$2y$10$CZ3dmJWWNlAubnT87wimCeuERJsTeoqy0VTgdJIjd9OfCqqbZrAr2', 'Hoạt động', '2024-04-16 08:30:00', 'TS', NULL, 'TS175', NULL, 7584158964831084, NULL),
('TK7584158964831085', 'TS176', '$2y$10$LZ/Rjehh3w8s/eQWkLc24eKGESD9v3rLQCvh4axtRhgf7GG49Ks1u', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS176', NULL, 7584158964831085, NULL),
('TK7584158964831086', 'TS177', '$2y$10$Ap/Mnd6pqlgp0/VJYTmfB.ti1uPj37EoH6mVuPWMdQS.znhGq45QK', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS177', NULL, 7584158964831086, NULL),
('TK7584158964831087', 'TS178', '$2y$10$8hjicc8yMKQin43bXjgV9uWRpNPwLRbPOQhFiyN1T9XFV4NLOIni.', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS178', NULL, 7584158964831087, NULL),
('TK7584158964831088', 'TS179', '$2y$10$fGg2cJ5s7EsAhFCHh5WtjO5gj12yQJm3JBwpzNBj9UikdyQkxqybO', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS179', NULL, 7584158964831088, NULL),
('TK7584158964831089', 'TS180', '$2y$10$/OMjwa3Gs7ISBSirA8VKPOS/41AkHIskK5olZfXHdnnFdIzjcGEWK', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS180', NULL, 7584158964831089, NULL),
('TK7584158964831090', 'TS181', '$2y$10$2EGMvP7GGPVSQ.XRR0b1v.XRBv2MwGav8GOLKi6EBNWJLmWrZ9oO2', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS181', NULL, 7584158964831090, NULL),
('TK7584158964831091', 'TS182', '$2y$10$4hf.Je861yLve9mXiz4InOUSaMDbe6nURb7dfcAgoXw3FAO./zuSS', 'Hoạt động', '2025-04-16 08:30:00', 'TS', NULL, 'TS182', NULL, 7584158964831091, NULL),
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
('TK7584158964830998', 'UC01'),
('TK7584158964830998', 'UC02'),
('TK7584158964830998', 'UC03'),
('TK7584158964830998', 'UC22'),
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
('TS049', 'Phan Minh Anh', '2011-01-01', 0, '999600000049', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001049', 'ts049@hocsinh.example', 49),
('TS050', 'Vũ Gia Bảo', '2011-02-04', 1, '999600000050', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001050', 'ts050@hocsinh.example', 50),
('TS051', 'Võ Ngọc Hân', '2011-03-07', 0, '999600000051', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001051', 'ts051@hocsinh.example', 51),
('TS052', 'Đặng Đức Minh', '2011-04-10', 1, '999600000052', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001052', 'ts052@hocsinh.example', 52),
('TS053', 'Bùi Tuệ Nhi', '2011-05-13', 0, '999600000053', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001053', 'ts053@hocsinh.example', 53),
('TS054', 'Đỗ Quốc An', '2011-06-16', 1, '999600000054', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001054', 'ts054@hocsinh.example', 54),
('TS055', 'Hồ Hoài Thương', '2011-07-19', 0, '999600000055', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001055', 'ts055@hocsinh.example', 55),
('TS056', 'Ngô Hải Đăng', '2011-08-22', 1, '999600000056', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001056', 'ts056@hocsinh.example', 56),
('TS057', 'Dương Bảo Châu', '2011-09-25', 0, '999600000057', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001057', 'ts057@hocsinh.example', 57),
('TS058', 'Lý Quang Huy', '2011-10-01', 1, '999600000058', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001058', 'ts058@hocsinh.example', 58),
('TS059', 'Nguyễn Gia Hân', '2011-11-04', 0, '999600000059', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001059', 'ts059@hocsinh.example', 59),
('TS060', 'Trần Minh Khang', '2011-12-07', 1, '999600000060', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001060', 'ts060@hocsinh.example', 60),
('TS061', 'Đặng Gia Bảo', '2011-01-01', 1, '999600000061', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001061', 'ts061@hocsinh.example', 61),
('TS062', 'Bùi Minh Anh', '2011-02-04', 0, '999600000062', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001062', 'ts062@hocsinh.example', 62),
('TS063', 'Đỗ Đức Minh', '2011-03-07', 1, '999600000063', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001063', 'ts063@hocsinh.example', 63),
('TS064', 'Hồ Ngọc Hân', '2011-04-10', 0, '999600000064', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001064', 'ts064@hocsinh.example', 64),
('TS065', 'Ngô Quốc An', '2011-05-13', 1, '999600000065', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001065', 'ts065@hocsinh.example', 65),
('TS066', 'Dương Tuệ Nhi', '2011-06-16', 0, '999600000066', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001066', 'ts066@hocsinh.example', 66),
('TS067', 'Lý Hải Đăng', '2011-07-19', 1, '999600000067', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001067', 'ts067@hocsinh.example', 67),
('TS068', 'Nguyễn Hoài Thương', '2011-08-22', 0, '999600000068', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001068', 'ts068@hocsinh.example', 68),
('TS069', 'Trần Quang Huy', '2011-09-25', 1, '999600000069', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001069', 'ts069@hocsinh.example', 69),
('TS070', 'Lê Bảo Châu', '2011-10-01', 0, '999600000070', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001070', 'ts070@hocsinh.example', 70),
('TS071', 'Phạm Minh Khang', '2011-11-04', 1, '999600000071', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001071', 'ts071@hocsinh.example', 71),
('TS072', 'Hoàng Gia Hân', '2011-12-07', 0, '999600000072', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001072', 'ts072@hocsinh.example', 72),
('TS073', 'Hồ Minh Anh', '2011-01-01', 0, '999600000073', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001073', 'ts073@hocsinh.example', 73),
('TS074', 'Ngô Gia Bảo', '2011-02-04', 1, '999600000074', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001074', 'ts074@hocsinh.example', 74),
('TS075', 'Dương Ngọc Hân', '2011-03-07', 0, '999600000075', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001075', 'ts075@hocsinh.example', 75),
('TS076', 'Lý Đức Minh', '2011-04-10', 1, '999600000076', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001076', 'ts076@hocsinh.example', 76),
('TS077', 'Nguyễn Tuệ Nhi', '2011-05-13', 0, '999600000077', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001077', 'ts077@hocsinh.example', 77),
('TS078', 'Trần Quốc An', '2011-06-16', 1, '999600000078', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001078', 'ts078@hocsinh.example', 78),
('TS079', 'Lê Hoài Thương', '2011-07-19', 0, '999600000079', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001079', 'ts079@hocsinh.example', 79),
('TS080', 'Phạm Hải Đăng', '2011-08-22', 1, '999600000080', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001080', 'ts080@hocsinh.example', 80),
('TS081', 'Hoàng Bảo Châu', '2011-09-25', 0, '999600000081', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001081', 'ts081@hocsinh.example', 81),
('TS082', 'Huỳnh Quang Huy', '2011-10-01', 1, '999600000082', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001082', 'ts082@hocsinh.example', 82),
('TS083', 'Lý Gia Bảo', '2012-01-01', 1, '999600000083', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001083', 'ts083@hocsinh.example', 83),
('TS084', 'Nguyễn Minh Anh', '2012-02-04', 0, '999600000084', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001084', 'ts084@hocsinh.example', 84),
('TS085', 'Trần Đức Minh', '2012-03-07', 1, '999600000085', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001085', 'ts085@hocsinh.example', 85),
('TS086', 'Lê Ngọc Hân', '2012-04-10', 0, '999600000086', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '0000001086', 'ts086@hocsinh.example', 86),
('TS087', 'Phạm Quốc An', '2012-05-13', 1, '999600000087', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '0000001087', 'ts087@hocsinh.example', 87),
('TS088', 'Hoàng Tuệ Nhi', '2012-06-16', 0, '999600000088', 'Phường Phú Lâm, TP. Hồ Chí Minh', '0000001088', 'ts088@hocsinh.example', 88),
('TS089', 'Nguyễn Bảo Ngọc', '2011-01-01', 0, '999311000089', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 89),
('TS090', 'Hoàng Quốc Huy', '2011-08-12', 1, '999211000090', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 90),
('TS091', 'Đặng Kim Ngân', '2011-03-23', 0, '999311000091', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 91),
('TS092', 'Đỗ Vĩnh Phát', '2011-10-06', 1, '999211000092', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 92),
('TS093', 'Hồ Minh Thư', '2011-05-17', 0, '999311000093', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 93),
('TS094', 'Phạm Tuệ Nghi', '2011-12-28', 0, '999311000094', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 94),
('TS095', 'Bùi Đăng Khoa', '2011-07-11', 1, '999211000095', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 95),
('TS096', 'Trần Khánh Vy', '2011-02-22', 0, '999311000096', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 96),
('TS097', 'Phan Anh Khoa', '2011-09-05', 1, '999211000097', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 97),
('TS098', 'Trương Hà My', '2011-04-16', 0, '999311000098', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 98),
('TS099', 'Võ Bảo Ngọc', '2011-11-27', 0, '999311000099', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 99),
('TS0FAE0F6DA52BCE58', 'Hồ Ngọc Trâm', '2012-07-02', 0, '999312408629', NULL, NULL, NULL, 1),
('TS100', 'Đặng Quốc Huy', '2011-06-10', 1, '999211000100', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 100),
('TS101', 'Đỗ Kim Ngân', '2011-01-21', 0, '999311000101', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 101),
('TS102', 'Hồ Vĩnh Phát', '2011-08-04', 1, '999211000102', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 102),
('TS103', 'Phạm Minh Thư', '2011-03-15', 0, '999311000103', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 103),
('TS104', 'Bùi Tuệ Nghi', '2011-10-26', 0, '999311000104', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 104),
('TS105', 'Trần Đăng Khoa', '2011-05-09', 1, '999211000105', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 105),
('TS106', 'Phan Khánh Vy', '2011-12-20', 0, '999311000106', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 106),
('TS107', 'Trương Tuấn Kiệt', '2011-07-03', 1, '999211000107', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 107),
('TS108', 'Võ Hà My', '2011-02-14', 0, '999311000108', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 108),
('TS109', 'Ngô Bảo Ngọc', '2011-09-25', 0, '999311000109', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 109),
('TS110', 'Huỳnh Quốc Huy', '2011-04-08', 1, '999211000110', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 110),
('TS111', 'Hồ Kim Ngân', '2011-11-19', 0, '999311000111', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 111),
('TS112', 'Phạm Vĩnh Phát', '2011-06-02', 1, '999211000112', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 112),
('TS113', 'Bùi Minh Thư', '2011-01-13', 0, '999311000113', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 113),
('TS114', 'Trần Tuệ Nghi', '2011-08-24', 0, '999311000114', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 114),
('TS115', 'Phan Đăng Khoa', '2011-03-07', 1, '999211000115', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 115),
('TS116', 'Trương Gia Hân', '2011-10-18', 0, '999311000116', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 116),
('TS117', 'Võ Tuấn Kiệt', '2011-05-01', 1, '999211000117', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 117),
('TS118', 'Ngô Hà My', '2011-12-12', 0, '999311000118', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 118),
('TS119', 'Huỳnh Bảo Ngọc', '2011-07-23', 0, '999311000119', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 119),
('TS120', 'Dương Quốc Huy', '2011-02-06', 1, '999211000120', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 120),
('TS121', 'Lê Kim Ngân', '2011-09-17', 0, '999311000121', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 121),
('TS122', 'Bùi Vĩnh Phát', '2011-04-28', 1, '999211000122', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 122),
('TS123', 'Trần Minh Thư', '2011-11-11', 0, '999311000123', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 123),
('TS124', 'Phan Tuệ Nghi', '2011-06-22', 0, '999311000124', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 124),
('TS125', 'Trương Trọng Nghĩa', '2011-01-05', 1, '999211000125', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 125),
('TS126', 'Võ Gia Hân', '2011-08-16', 0, '999311000126', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 126),
('TS127', 'Ngô Tuấn Kiệt', '2011-03-27', 1, '999211000127', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 127),
('TS128', 'Huỳnh Hà My', '2011-10-10', 0, '999311000128', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 128),
('TS129', 'Dương Bảo Ngọc', '2011-05-21', 0, '999311000129', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 129),
('TS130', 'Lê Quốc Huy', '2011-12-04', 1, '999211000130', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 130),
('TS131', 'Vũ Kim Ngân', '2011-07-15', 0, '999311000131', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 131),
('TS132', 'Nguyễn Vĩnh Phát', '2011-02-26', 1, '999211000132', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 132),
('TS133', 'Phan Minh Thư', '2011-09-09', 0, '999311000133', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 133),
('TS134', 'Trương Mai Chi', '2011-04-20', 0, '999311000134', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 134),
('TS135', 'Võ Trọng Nghĩa', '2011-11-03', 1, '999211000135', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 135),
('TS136', 'Ngô Gia Hân', '2011-06-14', 0, '999311000136', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 136),
('TS137', 'Huỳnh Tuấn Kiệt', '2011-01-25', 1, '999211000137', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 137),
('TS138', 'Dương Hà My', '2011-08-08', 0, '999311000138', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 138),
('TS139', 'Lê Bảo Ngọc', '2011-03-19', 0, '999311000139', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 139),
('TS140', 'Vũ Quốc Huy', '2011-10-02', 1, '999211000140', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 140),
('TS141', 'Nguyễn Kim Ngân', '2011-05-13', 0, '999311000141', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 141),
('TS142', 'Hoàng Vĩnh Phát', '2011-12-24', 1, '999211000142', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 142),
('TS143', 'Đặng Phương Nhi', '2011-07-07', 0, '999311000143', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 143),
('TS144', 'Võ Mai Chi', '2011-02-18', 0, '999311000144', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 144),
('TS145', 'Ngô Trọng Nghĩa', '2011-09-01', 1, '999211000145', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 145),
('TS146', 'Huỳnh Gia Hân', '2011-04-12', 0, '999311000146', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 146),
('TS147', 'Dương Tuấn Kiệt', '2011-11-23', 1, '999211000147', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 147),
('TS148', 'Lê Hà My', '2011-06-06', 0, '999311000148', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 148),
('TS149', 'Vũ Bảo Ngọc', '2010-01-17', 0, '999310000149', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 149),
('TS150', 'Nguyễn Quốc Huy', '2010-08-28', 1, '999210000150', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 150),
('TS151', 'Hoàng Kim Ngân', '2010-03-11', 0, '999310000151', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 151),
('TS152', 'Đặng Khôi Nguyên', '2010-10-22', 1, '999210000152', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 152),
('TS153', 'Đỗ Phương Nhi', '2010-05-05', 0, '999310000153', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 153),
('TS154', 'Hồ Mai Chi', '2010-12-16', 0, '999310000154', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 154),
('TS155', 'Huỳnh Trọng Nghĩa', '2010-07-27', 1, '999210000155', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 155),
('TS156', 'Dương Gia Hân', '2010-02-10', 0, '999310000156', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 156),
('TS157', 'Lê Tuấn Kiệt', '2010-09-21', 1, '999210000157', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 157),
('TS158', 'Vũ Hà My', '2010-04-04', 0, '999310000158', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 158),
('TS159', 'Nguyễn Bảo Ngọc', '2010-11-15', 0, '999310000159', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 159),
('TS160', 'Hoàng Quốc Huy', '2010-06-26', 1, '999210000160', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 160),
('TS161', 'Đặng An Nhiên', '2012-01-09', 0, '999312000161', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 161),
('TS162', 'Đỗ Khôi Nguyên', '2012-08-20', 1, '999212000162', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 162),
('TS163', 'Hồ Phương Nhi', '2012-03-03', 0, '999312000163', 'Đường Cộng Hòa, TP. Hồ Chí Minh', NULL, NULL, 163),
('TS164', 'Phạm Mai Chi', '2012-10-14', 0, '999312000164', 'Đường Hòa Bình, TP. Hồ Chí Minh', NULL, NULL, 164),
('TS165', 'Bùi Trọng Nghĩa', '2012-05-25', 1, '999212000165', 'Đường Kinh Dương Vương, TP. Hồ Chí Minh', NULL, NULL, 165),
('TS166', 'Lê Gia Hân', '2012-12-08', 0, '999312000166', 'Đường Hồng Bàng, TP. Hồ Chí Minh', NULL, NULL, 166),
('TS167', 'Vũ Tuấn Kiệt', '2012-07-19', 1, '999212000167', 'Đường Lê Trọng Tấn, TP. Hồ Chí Minh', NULL, NULL, 167),
('TS168', 'Nguyễn Hà My', '2012-02-02', 0, '999312000168', 'Đường Hương Lộ 2, TP. Hồ Chí Minh', NULL, NULL, 168),
('TS169', 'Nguyễn Gia Hân', '2009-02-06', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 169),
('TS170', 'Trần Đức Huy', '2009-03-08', 1, NULL, 'Phường 12, quận 6, TP. Hồ Chí Minh', NULL, NULL, 170),
('TS171', 'Phạm Hoàng Phúc', '2009-04-10', 1, NULL, 'Phường 2, quận Tân Bình, TP. Hồ Chí Minh', NULL, NULL, 171),
('TS1713351D8C4C86B9', 'Đỗ Yến Nhi', '2012-10-05', 0, '999312168395', NULL, NULL, NULL, 2),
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
('TS182', 'Bùi Thanh An', '2010-08-18', 0, NULL, 'Phường Bình Hưng Hòa A, quận Bình Tân, TP. Hồ Chí Minh', NULL, NULL, 182),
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
('THPT01', 'THPT Bình An', NULL, 'Phường Đông Hòa, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT011', 'THPT Minh Khánh', 'Công lập', 'Phường Bình Hưng Hòa, TP. Hồ Chí Minh', '02800001001', 'thpt011@truong.example', 'Hoạt động'),
('THPT012', 'THPT Nam Vân', 'Công lập', 'Phường Tân Sơn Hòa, TP. Hồ Chí Minh', '02800001002', 'thpt012@truong.example', 'Hoạt động'),
('THPT013', 'THPT Phú Lâm', 'Công lập', 'Phường Phú Lâm, TP. Hồ Chí Minh', '02800001003', 'thpt013@truong.example', 'Hoạt động'),
('THPT014', 'THPT Tân Thới Nhất', 'Công lập', 'Đường Phan Văn Hớn, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT02', 'THPT Hòa Bình', NULL, 'Phường Bình Hòa, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT03', 'THPT Tân An', NULL, 'Phường Phú An, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT04', 'THPT An Phú', NULL, 'Phường An Phú, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT05', 'THPT Phú An', NULL, 'Phường Phú An, TP. Hồ Chí Minh', NULL, NULL, 'Hoạt động'),
('THPT06', 'THPT Lê Quý Đôn', NULL, 'Phường An Khánh, TP. Hồ Chí Minh', '0280000601', 'lequydon@example.com', 'Hoạt động'),
('THPT07', 'THPT Nguyễn Trãi', NULL, 'Phường Đông Hòa, TP. Hồ Chí Minh', '0280000602', 'nguyentrai@example.com', 'Hoạt động'),
('THPT08', 'THPT Trần Hưng Đạo', NULL, 'Phường Tân Sơn Nhất, TP. Hồ Chí Minh', '0280000603', 'tranhungdao@example.com', 'Hoạt động'),
('THPT09', 'THPT Nguyễn Du', NULL, 'Phường Bình Phú, TP. Hồ Chí Minh', '0280000604', 'nguyendu@example.com', 'Hoạt động'),
('THPT10', 'THPT Phan Chu Trinh', NULL, 'Phường Phú An, TP. Hồ Chí Minh', '0280000605', 'phanchutrinh@example.com', 'Hoạt động');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `hosotuyensinh`
--
ALTER TABLE `hosotuyensinh`
  MODIFY `soHoSo` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=183;

--
-- AUTO_INCREMENT cho bảng `loinhapexcel`
--
ALTER TABLE `loinhapexcel`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT cho bảng `nhatkyhethong`
--
ALTER TABLE `nhatkyhethong`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=626;

--
-- AUTO_INCREMENT cho bảng `taikhoan`
--
ALTER TABLE `taikhoan`
  MODIFY `soTaiKhoan` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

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
