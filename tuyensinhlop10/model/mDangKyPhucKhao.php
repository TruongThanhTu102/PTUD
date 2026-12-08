<?php
include_once("ketnoi.php");
// UC08: tạo một đơn cho mỗi bài thi được chọn và lưu lại điểm lúc đăng ký.
class clsMDKPK
{
    // Lấy thông tin môn thi từ database.
    public function selectMonThi($ts, $ky)
    {
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $s = q($con, $ts);
        $k = q($con, $ky);
        $hienTai = gioHeThongSQL($con);
        $sql = "SELECT h.maHoSo,h.soHoSo,h.soBaoDanh,t.hoTen,k.trangThaiCongBoDiem,k.trangThaiCongBoKetQua,($hienTai>k.ngayKetThucPhucKhao) hetHan,($hienTai BETWEEN k.ngayBatDauPhucKhao AND k.ngayKetThucPhucKhao) trongHan,b.maBaiThi,b.diemSo,d.diemLucDangKy,b.maPhach,b.trangThai AS trangThaiBai,m.tenMonThi,d.maYeuCau,d.trangThai FROM HoSoTuyenSinh h
                       JOIN ThiSinh t ON t.maThiSinh=h.maThiSinh
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=h.maKyTuyenSinh
                       LEFT JOIN BaiThi b ON b.maHoSo=h.maHoSo
                       LEFT JOIN MonThi m ON m.maMonThi=b.maMonThi
                       LEFT JOIN DonPhucKhao d ON d.maBaiThi=b.maBaiThi
                       WHERE h.maThiSinh=$s AND h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy'";
        $re = $con->query($sql);
        $p->dongketnoi($con);
        return $re;
    }
    // Kiểm tra lại điều kiện và lưu tất cả môn trong một transaction.
    // DEMO UC08 — Mỗi bài thi tạo một đơn DonPhucKhao kèm điểm lúc đăng ký. Một môn lỗi thì rollback cả lượt gửi.
    public function insertPK($ts, $ky, $mons, $lydo)
    {
        if (!is_array($mons) || !count($mons) || count($mons) > 30) {
            throw new Exception('Vui lòng chọn ít nhất một môn.');
        }
        foreach ($mons as $mon) {
            if (!is_string($mon) || $mon === '') throw new Exception('Môn thi không hợp lệ.');
        }
        if (count(array_unique($mons)) !== count($mons)) {
            throw new Exception('Vui lòng chọn ít nhất một môn hoặc kiểm tra danh sách môn đã chọn.');
        }
        if (doDai($lydo) > 500) {
            throw new Exception('Lý do quá dài.');
        }
        $p = new clsKetNoi();
        $con = $p->moketnoi();
        $s = q($con, $ts);
        $k = q($con, $ky);
        if ($lydo == '') {
            $lydo = 'Đề nghị phúc khảo';
        }
        $l = q($con, $lydo);
        $con->begin_transaction();
        try {
            $hienTai = gioHeThongSQL($con);
            // Khóa hồ sơ và kỳ trong lúc kiểm tra để các lượt gửi cùng hồ sơ xử lý lần lượt.
            $h = $con->query("SELECT h.maHoSo,k.trangThaiCongBoDiem,k.trangThaiCongBoKetQua,($hienTai>k.ngayKetThucPhucKhao) hetHan,($hienTai BETWEEN k.ngayBatDauPhucKhao AND k.ngayKetThucPhucKhao) trongHan FROM HoSoTuyenSinh h
                       JOIN KyTuyenSinh k ON k.maKyTuyenSinh=h.maKyTuyenSinh
                       WHERE h.maThiSinh=$s AND h.maKyTuyenSinh=$k AND h.trangThai<>'Đã hủy' FOR UPDATE")->fetch_assoc();
            if (!$h) {
                throw new Exception('Không tìm thấy hồ sơ.');
            }
            // DEMO UC08 — Chỉ đăng ký sau công bố điểm, trước công bố kết quả xét tuyển và trong hạn phúc khảo.
            if (!$h['trangThaiCongBoDiem']) {
                throw new Exception('Điểm thi chưa được công bố.');
            }
            if ($h['trangThaiCongBoKetQua']) {
                throw new Exception('Kỳ đã công bố kết quả xét tuyển.');
            }
            if (!$h['trongHan']) {
                if ($h['hetHan']) {
                    throw new Exception('Đã hết thời gian đăng ký phúc khảo.');
                }
                throw new Exception('Hiện không trong thời gian đăng ký phúc khảo.');
            }
            $hs = q($con, $h['maHoSo']);
            $maYeuCauDaTao = [];
            foreach ($mons as $mon) {
                $b = q($con, $mon);
                $r = $con->query("SELECT b.diemSo FROM BaiThi b
                       WHERE b.maBaiThi=$b AND b.maHoSo=$hs AND b.diemSo IS NOT NULL AND b.maPhach IS NOT NULL AND b.trangThai='Đã chấm' FOR UPDATE")->fetch_assoc();
                if (!$r) {
                    throw new Exception('Môn thi không đủ điều kiện đăng ký.');
                }
                $kt = $con->query("SELECT maYeuCau FROM DonPhucKhao WHERE maBaiThi=$b");
                if (mysqli_num_rows($kt) > 0) {
                    throw new Exception('Môn đã được đăng ký phúc khảo.');
                }
                $id = maTuanTu($con, 'DonPhucKhao', 'maYeuCau', 'PK');
                $i = q($con, $id);
                $d = q($con, $r['diemSo']);
                // Trạng thái ban đầu lấy mặc định từ cơ sở dữ liệu: Đã gửi.
                $gioGui = gioHeThongSQL($con);
                $con->query("INSERT INTO DonPhucKhao(maYeuCau,maBaiThi,lyDo,diemLucDangKy,ngayYeuCau) VALUES($i,$b,$l,$d,$gioGui)");
                nhatKy($con, 'Đăng ký phúc khảo', 'DonPhucKhao', $id);
                $maYeuCauDaTao[] = $id;
            }
            // Kiểm tra giờ kết thúc một lần nữa trước khi lưu cả lượt đăng ký.
            $hienTai = gioHeThongSQL($con);
            $han = $con->query("SELECT $hienTai <= ngayKetThucPhucKhao AS conHan
                       FROM KyTuyenSinh WHERE maKyTuyenSinh=$k")->fetch_assoc();
            if (!$han['conHan']) {
                throw new Exception('Đã hết thời gian đăng ký phúc khảo.');
            }
            $con->commit();
            return $maYeuCauDaTao;
        } catch (Throwable $e) {
            $con->rollback();
            throw $e;
        } finally {
            $p->dongketnoi($con);
        }
    }
}
