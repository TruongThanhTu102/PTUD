<?php
include_once __DIR__ . '/mDocExcel.php';
include_once __DIR__ . '/mQuanLyPhucKhao.php';
include_once("mHeThong.php");
class clsMNDM
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function cot($page)
    {
        if ($page === 'truong') {
            return ['type', 'id', 'name', 'address', 'phone', 'email', 'status', 'act', 'capacity'];
        }
        if ($page === 'nhansu') {
            return['id', 'name', 'cccd', 'phone', 'email', 'unit', 'major', 'job', 'status', 'act'];
        }
        if ($page === 'hdpk_bai') {
            return ['ky', 'subject', 'phach', 'council', 'staff1', 'staff2', 'act'];
        }
        return['ky', 'id', 'council', 'staff', 'subject', 'room', 'role', 'act'];
    }
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function read($page, $file)
    {
        if (($file['error'] ?? 1) !== 0 || $file['size'] > 3000000) {
            throw new Exception('File không hợp lệ hoặc vượt 3 MB.');
        }
        $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
        if (in_array($page, ['truong', 'hdpk_bai'], true) && $ext !== 'xlsx') {
            throw new Exception('File không đúng định dạng. Vui lòng chọn file Excel .xlsx.');
        }
        $rows = [];
        $cot = $this->cot($page);
        $cotRutGon = in_array('ky', $cot, true) ? array_values(array_diff($cot, ['ky', 'council'])) : [];
        if ($ext === 'xlsx') {
            if ($page === 'truong') {
                // Vẫn nhận file trường cũ chưa có cột sức chứa.
                $cotRutGon = array_slice($cot, 0, -1);
            }
            $rows = docXlsxTheoMau($file, $cot, in_array($page, ['truong', 'hdpk_bai'], true), $cotRutGon);
            return $cotRutGon && count(reset($rows)) === count($cotRutGon) ? $this->boSungCotNhapTheoNam($rows, $cotRutGon, $cot) : $rows;
        }
        if ($ext != 'csv') {
            throw new Exception(in_array($page, ['rade', 'chamthi'], true)
                ? 'File không đúng định dạng. Vui lòng chọn file Excel .xlsx hoặc CSV.'
                : 'Chỉ nhận file Excel .xlsx hoặc CSV.');
        }
        $f = fopen($file['tmp_name'], 'r');
        if (!$f) {
            throw new Exception('Không thể đọc file.');
        }
        while (($r = fgetcsv($f, 0, ',', '"', '')) !== false) {
            $dong = array();
            foreach ($r as $v) {
                $dong[] = trim((string)$v);
            }
            $rows[] = $dong;
            if (count($rows) > 1001) {
                fclose($f);
                throw new Exception('File vượt quá 1000 dòng dữ liệu.');
            }
        }
        fclose($f);
        $header = array_shift($rows);
        if ($header) {
            $header[0] = preg_replace('/^\xEF\xBB\xBF/', '', $header[0]);
        }
        if ($cotRutGon && $header === $cotRutGon && $rows) {
            return $this->boSungCotNhapTheoNam($rows, $cotRutGon, $cot);
        }
        if ($header !== $cot || !$rows || count($rows) > 1000) {
            throw new Exception('Sai cột mẫu hoặc số dòng không hợp lệ.');
        }
        return $rows;
    }
    // Bổ sung cột tùy chọn còn thiếu, giữ nguyên thứ tự cột và số dòng Excel.
    private function boSungCotNhapTheoNam(array $rows, array $cotRutGon, array $cot): array
    {
        foreach ($rows as $i => $row) {
            if (count($row) !== count($cotRutGon)) throw new Exception('Sai số cột ở dòng ' . ($i + 2) . '.');
            $data = array_combine($cotRutGon, $row);
            $rows[$i] = array_map(static fn($ten) => $data[$ten] ?? '', $cot);
        }
        return $rows;
    }

    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function row($page, $ky, $r)
    {
        $cols = $this->cot($page);
        if (count($cols) !== count($r)) {
            throw new Exception('Sai số cột.');
        }
        $d = array_combine($cols, $r);
        $a = ['Thêm mới' => 'save', 'Cập nhật' => 'update', 'Xóa' => 'delete'];
        if (!isset($a[$d['act']])) {
            throw new Exception('Thao tác phải là Thêm mới, Cập nhật hoặc Xóa.');
        }
        $d['act'] = $a[$d['act']];
        if ($page === 'truong') {
            if (!in_array($d['type'], ['THCS', 'THPT'], true) || !$d['id']) {
                throw new Exception('Sai loại hoặc mã trường.');
            }
            if ($d['act'] === 'delete' &&
                (trim($d['name']) === '' || doDai($d['name']) > 200 || trim($d['address']) === '' || doDai($d['address']) > 255)) {
                throw new Exception('Nhập tên trường (tối đa 200 ký tự) và địa chỉ (tối đa 255 ký tự).');
            }
        } elseif ($page === 'nhansu') {
            if (!$d['id']) {
                throw new Exception('Thiếu mã nhân sự.');
            }
        } else {
            if ($d['ky'] !== '' && $d['ky'] !== $ky) {
                throw new Exception('Sai kỳ tuyển sinh.');
            }
            if ($page === 'hdpk_bai') return $d;
            if ($d['act'] === 'delete') {
                $d['act'] = 'cancel';
            }
            elseif ($d['act'] === 'save') $d['act'] = 'assign';
            if ($d['act'] !== 'assign' && !$d['id']) {
                throw new Exception('Thiếu mã phân công.');
            }
        }
        return $d;
    }
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function process($page, $ky, $rows, $preview = true)
    {
        $c = (new clsKetNoi())->moketnoi();
        $c->begin_transaction();
        $m = new clsMHT();
        $out = [];
        $thaoTac = [];
        $maTruong = [];
        $daNhapPhach = [];
        $ok = 0;
        try {
            foreach ($rows as $i => $r) {
                $c->query('SAVEPOINT dong');
                try {
                    $d = $this->row($page, $ky, $r);
                    if ($page === 'truong') {
                        $ma = strtoupper(trim($d['id']));
                        if (isset($maTruong[$ma])) {
                            throw new Exception('Mã trường trùng với dòng ' . $maTruong[$ma] . ' trong file.');
                        }
                        $maTruong[$ma] = $i;
                    }
                    if ($page === 'hdpk_bai') {
                        $key = strtoupper($d['subject'] . ':' . $d['phach']);
                        if (isset($daNhapPhach[$key])) throw new Exception('Bài thi đã có ở dòng ' . $daNhapPhach[$key] . '.');
                        $daNhapPhach[$key] = $i;
                        $this->luuPhucKhaoTheoPhach($c, $ky, $d);
                        $ketQua = null;
                    } else {
                        $ketQua = $m->save($page, $d, $ky, $c);
                    }
                    if ($page === 'truong') $thaoTac[$i] = $ketQua;
                    $out[$i] = 'Hợp lệ';
                    $ok++;
                } catch (Throwable $e) {
                    $c->query('ROLLBACK TO SAVEPOINT dong');
                    $out[$i] = $e instanceof mysqli_sql_exception ? 'Lỗi dữ liệu, trùng hoặc ràng buộc' : $e->getMessage();
                }
            }
            if ($preview || (!in_array($page, ['nhansu', 'coithi'], true) && $ok !== count($rows))) {
                $c->rollback();
                if (!$preview) {
                    $ok = 0;
                }
            } else $c->commit();
            return $page === 'truong' ? [$ok, $out, $thaoTac] : [$ok, $out];
        } catch (Throwable $e) {
            $c->rollback();
            throw $e;
        } finally {
            $c->close();
        }
    }

    private function luuPhucKhaoTheoPhach($c, $maKy, array $row): void
    {
        if (($_SESSION['maVaiTro'] ?? '') !== 'SO') throw new Exception('Bạn không có quyền nhập phân công theo số phách.');
        if ($row['subject'] === '' || $row['phach'] === '') throw new Exception('Nhập mã môn thi và số phách.');
        $ky = q($c, $maKy);
        $mon = q($c, $row['subject']);
        $phach = q($c, $row['phach']);
        $req = $c->query("SELECT d.maYeuCau FROM DonPhucKhao d JOIN BaiThi b USING(maBaiThi)
            WHERE b.maKyTuyenSinh=$ky AND b.maMonThi=$mon AND b.maPhach=$phach FOR UPDATE")->fetch_assoc();
        if (!$req) throw new Exception('Không tìm thấy đơn phúc khảo theo số phách, môn và kỳ tuyển sinh.');
        $m = new clsMQLPK();
        if ($row['act'] === 'delete') {
            $m->mupdate(null, $maKy, $req['maYeuCau'], null, null, $c, 'remove');
            return;
        }
        if ($row['staff1'] === '' || $row['staff2'] === '' || strcasecmp($row['staff1'], $row['staff2']) === 0) {
            throw new Exception('Chọn hai cán bộ chấm khác nhau.');
        }
        [$pc1, $pc2] = $m->chonCapNhapTheoPhach($c, $maKy, $row['subject'], $row['staff1'], $row['staff2'], $row['council']);
        $m->mupdate(null, $maKy, $req['maYeuCau'], $pc1, $pc2, $c, $row['act'] === 'update' ? 'replace' : 'assign');
    }
}
