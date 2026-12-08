-- Dành cho database cũ còn trạng thái Đã xác nhận.
-- Đổi nhãn trước khi thu hẹp ENUM để giữ nguyên hồ sơ và các cột xác minh.
-- Giá trị rỗng có thể do lần sửa ENUM trước đó ở chế độ SQL không nghiêm ngặt.
SET NAMES utf8mb4;

UPDATE `hosotuyensinh`
SET `trangThai` = 'Đã lập'
WHERE `trangThai` IN ('Đã xác nhận', '');

ALTER TABLE `hosotuyensinh`
    MODIFY COLUMN `trangThai` ENUM('Đã lập', 'Đã hủy') NOT NULL DEFAULT 'Đã lập';
