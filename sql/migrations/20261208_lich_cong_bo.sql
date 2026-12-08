-- Chạy trên database hiện có trước khi triển khai code UC14.
-- Giờ công bố thực tế và trạng thái đã lưu được giữ nguyên.
ALTER TABLE KyTuyenSinh
    ADD COLUMN IF NOT EXISTS duKienCongBoDiem DATETIME DEFAULT NULL,
    ADD COLUMN IF NOT EXISTS duKienCongBoKetQua DATETIME DEFAULT NULL;
