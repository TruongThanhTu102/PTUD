<?php
include_once __DIR__ . '/mDocExcel.php';
include_once("mHeThong.php");
class clsMNDM
{
    // Xử lý thao tác và kiểm tra dữ liệu trước khi lưu.
    public function cot($page)
    {
        if ($page === 'truong') {
            return['type', 'id', 'name', 'address', 'phone', 'email', 'status', 'act'];
        }
        if ($page === 'nhansu') {
            return['id', 'name', 'cccd', 'phone', 'email', 'unit', 'major', 'job', 'status', 'act'];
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
        if ($page === 'truong' && $ext !== 'xlsx') {
            throw new Exception('File không đúng định dạng. Vui lòng chọn file Excel .xlsx.');
        }
        $rows = [];
        // CSV là file văn bản; PHP đọc từng dòng bằng fgetcsv.
        if ($ext === 'xlsx') {
            return docXlsxTheoMau($file, $this->cot($page), $page === 'truong');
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
        if ($header !== $this->cot($page) || !$rows || count($rows) > 1000) {
            throw new Exception('Sai cột mẫu hoặc số dòng không hợp lệ.');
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
            if ($d['ky'] !== $ky) {
                throw new Exception('Sai kỳ tuyển sinh.');
            }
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
                    $ketQua = $m->save($page, $d, $ky, $c);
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
}
