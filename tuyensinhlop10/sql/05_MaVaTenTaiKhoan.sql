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
