<?php
// Đọc file .xlsx theo mẫu một trang tính, không cần Composer.
// Yêu cầu PHP có ZipArchive và SimpleXML (thường có trong XAMPP).
function docXlsxTheoMau($file, $cot, $giuSoDong = false, array $cotThayThe = [])
{
    if (!class_exists('ZipArchive') || !function_exists('simplexml_load_string')) {
        throw new Exception('Máy chủ chưa bật PHP zip và simplexml. Vui lòng bật trong php.ini để đọc file Excel.');
    }
    $zip = new ZipArchive();
    if ($zip->open($file['tmp_name']) !== true) {
        throw new Exception('File Excel không hợp lệ.');
    }
    try {
        // Giới hạn dung lượng XML giải nén để tránh file quá lớn.
        $docXml = function ($ten, $batBuoc = true) use ($zip) {
            $info = $zip->statName($ten);
            if (!$info) {
                if (!$batBuoc) return null;
                throw new Exception('File Excel không đúng mẫu một trang tính.');
            }
            if ($info['size'] > 12000000) throw new Exception('Dữ liệu Excel quá lớn.');
            $xml = $zip->getFromName($ten);
            if ($xml === false || stripos($xml, '<!DOCTYPE') !== false) throw new Exception('Cấu trúc Excel không hợp lệ.');
            $doc = @simplexml_load_string($xml, 'SimpleXMLElement', LIBXML_NONET);
            if ($doc === false) throw new Exception('Không đọc được dữ liệu Excel.');
            return $doc;
        };
        $shared = array();
        $strings = $docXml('xl/sharedStrings.xml', false);
        if ($strings !== null) {
            foreach ($strings->xpath('//*[local-name()="si"]') as $si) {
                $s = '';
                foreach ($si->xpath('.//*[local-name()="t"]') as $t) $s .= (string)$t;
                $shared[] = $s;
            }
        }
        $book = $docXml('xl/workbook.xml');
        $sheets = $book->xpath('//*[local-name()="sheets"]/*[local-name()="sheet"]');
        if (count($sheets) !== 1) throw new Exception('Vui lòng dùng file mẫu có đúng một trang tính.');
        $sheet = $docXml('xl/worksheets/sheet1.xml');
        $rows = array();
        $soDong = 0;
        $soCot = max(count($cot), count($cotThayThe));
        foreach ($sheet->xpath('//*[local-name()="sheetData"]/*[local-name()="row"]') as $row) {
            if ($giuSoDong) {
                $viTri = isset($row['r']) ? (string)$row['r'] : (string)($soDong + 1);
                if (!ctype_digit($viTri) || (int)$viTri <= $soDong || (int)$viTri > 1048576) {
                    throw new Exception('Số dòng Excel không hợp lệ.');
                }
                $soDong = (int)$viTri;
            }
            $r = array_fill(0, $soCot, '');
            foreach ($row->xpath('./*[local-name()="c"]') as $cell) {
                if (!preg_match('/^([A-Z]+)[0-9]+$/', (string)$cell['r'], $m)) throw new Exception('Vị trí ô Excel không hợp lệ.');
                $pos = 0;
                foreach (str_split($m[1]) as $ch) $pos = $pos * 26 + ord($ch) - 64;
                $pos--;
                if ($cell->xpath('./*[local-name()="f"]')) throw new Exception('File nhập không được chứa công thức.');
                $v = $cell->xpath('./*[local-name()="v"]');
                $s = $v ? (string)$v[0] : '';
                $type = (string)$cell['t'];
                if ($type === 's') {
                    if (!isset($shared[(int)$s])) throw new Exception('Chuỗi Excel không hợp lệ.');
                    $s = $shared[(int)$s];
                } elseif ($type === 'inlineStr') {
                    $s = '';
                    foreach ($cell->xpath('.//*[local-name()="t"]') as $t) $s .= (string)$t;
                } elseif ($type === 'e') {
                    throw new Exception('File chứa ô lỗi Excel.');
                }
                if ($pos >= $soCot) {
                    if (trim($s) !== '') throw new Exception('File có cột ngoài mẫu.');
                    continue;
                }
                $r[$pos] = trim($s);
            }
            // Bỏ dòng trống; ngày sinh và CCCD nhập kiểu Text theo file mẫu.
            if (count(array_filter($r, function ($s) { return $s !== ''; })) > 0) {
                if (!$rows && $cotThayThe && $r === array_pad($cotThayThe, $soCot, '')) {
                    $cot = $cotThayThe;
                    $soCot = count($cot);
                    $r = $cot;
                }
                if ($giuSoDong) {
                    $rows[$soDong] = $r;
                } else {
                    $rows[] = $r;
                }
            }
            if (count($rows) > 1001) throw new Exception('File vượt quá 1000 dòng dữ liệu.');
        }
        $dongTieuDe = array_key_first($rows);
        $header = $rows[$dongTieuDe] ?? null;
        unset($rows[$dongTieuDe]);
        if ($header !== $cot || !$rows) throw new Exception('File Excel không đúng cấu trúc mẫu hoặc không có dữ liệu.');
        return $giuSoDong ? $rows : array_values($rows);
    } finally {
        $zip->close();
    }
}
