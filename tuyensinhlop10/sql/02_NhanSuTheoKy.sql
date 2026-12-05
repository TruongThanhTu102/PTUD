CREATE TABLE IF NOT EXISTS NhanSuKyTuyenSinh (
    maKyTuyenSinh VARCHAR(20) NOT NULL,
    maNhanSu VARCHAR(20) NOT NULL,
    PRIMARY KEY (maKyTuyenSinh, maNhanSu),
    FOREIGN KEY (maKyTuyenSinh) REFERENCES KyTuyenSinh(maKyTuyenSinh) ON DELETE CASCADE,
    FOREIGN KEY (maNhanSu) REFERENCES NhanSu(maNhanSu)
) ENGINE=InnoDB;
