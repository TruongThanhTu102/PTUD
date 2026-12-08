-- Tạo bảng liên kết danh mục trường (THCS, THPT) với kỳ tuyển sinh.
-- Chạy trên database hiện có trước khi dùng lọc danh mục trường theo kỳ (UC11).
SET NAMES utf8mb4;

CREATE TABLE IF NOT EXISTS `truongkytuyensinh` (
  `maKyTuyenSinh` varchar(20) NOT NULL,
  `loaiTruong` enum('THCS','THPT') NOT NULL,
  `maTruong` varchar(20) NOT NULL,
  PRIMARY KEY (`maKyTuyenSinh`, `loaiTruong`, `maTruong`),
  KEY `idx_truong_ky` (`loaiTruong`, `maTruong`),
  CONSTRAINT `truongkytuyensinh_ibfk_1` FOREIGN KEY (`maKyTuyenSinh`) REFERENCES `kytuyensinh` (`maKyTuyenSinh`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `truongkytuyensinh` (`maKyTuyenSinh`, `loaiTruong`, `maTruong`)
SELECT DISTINCT kn.maKyTuyenSinh, 'THPT', kn.maTruong
FROM `khanangtiepnhan` kn
JOIN `truongthpt` t ON t.maTruong = kn.maTruong;

INSERT IGNORE INTO `truongkytuyensinh` (`maKyTuyenSinh`, `loaiTruong`, `maTruong`)
SELECT DISTINCT ct.maKyTuyenSinh, 'THPT', ct.maTruong
FROM `chitieutuyensinh` ct
JOIN `truongthpt` t ON t.maTruong = ct.maTruong;

INSERT IGNORE INTO `truongkytuyensinh` (`maKyTuyenSinh`, `loaiTruong`, `maTruong`)
SELECT DISTINCT dt.maKyTuyenSinh, 'THPT', dt.maTruong
FROM `diemthi` dt
JOIN `truongthpt` t ON t.maTruong = dt.maTruong;

INSERT IGNORE INTO `truongkytuyensinh` (`maKyTuyenSinh`, `loaiTruong`, `maTruong`)
SELECT DISTINCT dc.maKyTuyenSinh, 'THPT', dc.maTruong
FROM `diemchuan` dc
JOIN `truongthpt` t ON t.maTruong = dc.maTruong;

INSERT IGNORE INTO `truongkytuyensinh` (`maKyTuyenSinh`, `loaiTruong`, `maTruong`)
SELECT DISTINCT nv.maKyTuyenSinh, 'THPT', nv.maTruong
FROM `nguyenvong` nv
JOIN `truongthpt` t ON t.maTruong = nv.maTruong;

INSERT IGNORE INTO `truongkytuyensinh` (`maKyTuyenSinh`, `loaiTruong`, `maTruong`)
SELECT DISTINCT hs.maKyTuyenSinh, 'THCS', hs.maTruong
FROM `hosotuyensinh` hs
JOIN `truongthcs` t ON t.maTruong = hs.maTruong;
