<?php
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cNhapDiem.php");
$p = new clsCNhapDiem();
include("view/chung.php");

$nhanSu = ($_SESSION['maNhanSu'] ?? '');
$selectedSubject = $_POST['subject'] ?? $_GET['subject'] ?? '';
$selectedRoom = $_POST['room'] ?? $_GET['room'] ?? '';
$monThi = [];
$dsMonThi = $p->getMonThi($ky, $nhanSu);
while ($row = $dsMonThi->fetch_assoc()) {
    $monThi[] = $row;
}
$chiXem = (bool)($monThi[0]['chiXem'] ?? false);
?>
<?php if (!$monThi) { ?>
    <?php tb('Không có phạm vi chấm thi được phân công.'); ?>
<?php } else { ?>
    <?php if ($chiXem) tb('Điểm thi của năm học này đã khóa. Bạn có thể xem điểm theo môn và phòng thi.'); ?>
    <form class="tools" method="get">
        <input type="hidden" name="page" value="nhapdiem">
        <input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
        <label>Môn thi
            <select name="subject" required>
                <option value="">-- Chọn môn thi --</option>
                <?php foreach ($monThi as $row) { ?>
                    <option value="<?php echo esc($row['maMonThi']); ?>" <?php echo $selectedSubject === $row['maMonThi'] ? 'selected' : ''; ?>>
                        <?php echo esc($row['tenMonThi']); ?>
                    </option>
                <?php } ?>
            </select>
        </label>
        <button type="submit">Chọn môn thi</button>
    </form>

    <?php
    $subjectAllowed = false;
    foreach ($monThi as $row) {
        if ($selectedSubject === $row['maMonThi']) {
            $subjectAllowed = true;
            break;
        }
    }
    if ($selectedSubject !== '' && !$subjectAllowed) {
        tb('Môn thi không thuộc phạm vi được phân công.');
    } elseif ($subjectAllowed) {
        $phongThi = [];
        $dsPhongThi = $p->getPhongThi($ky, $nhanSu, $selectedSubject);
        while ($row = $dsPhongThi->fetch_assoc()) {
            $phongThi[] = $row;
        }
        if (!$phongThi) {
            tb('Không có phòng thi thuộc phạm vi chấm được phân công.');
        } else {
    ?>
            <form class="tools" method="get">
                <input type="hidden" name="page" value="nhapdiem">
                <input type="hidden" name="ky" value="<?php echo esc($ky); ?>">
                <input type="hidden" name="subject" value="<?php echo esc($selectedSubject); ?>">
                <label>Phòng thi
                    <select name="room" required>
                        <option value="">-- Chọn phòng thi --</option>
                        <?php foreach ($phongThi as $row) { ?>
                            <option value="<?php echo esc($row['maPhongThi']); ?>" <?php echo $selectedRoom === $row['maPhongThi'] ? 'selected' : ''; ?>>
                                <?php echo esc($row['maPhongThi']); ?>
                            </option>
                        <?php } ?>
                    </select>
                </label>
                <button type="submit">Xem bài thi</button>
            </form>
            <?php
            $roomAllowed = false;
            foreach ($phongThi as $row) {
                if ($selectedRoom === $row['maPhongThi']) {
                    $roomAllowed = true;
                    break;
                }
            }
            if ($selectedRoom !== '' && !$roomAllowed) {
                tb('Phòng thi không thuộc phạm vi được phân công.');
            } elseif ($roomAllowed) {
                $rows = $p->getBaiThi($ky, $nhanSu, $selectedSubject, $selectedRoom);
                if (!$rows->num_rows) {
                    tb('Không có bài thi thuộc phạm vi chấm trong phòng thi này.');
                } else {
            ?>
                    <section class="panel">
                    <?php if (!$chiXem) { ?>
                        <form method="post">
                        <?php token(); ?>
                        <input type="hidden" name="act" value="save">
                        <input type="hidden" name="subject" value="<?php echo esc($selectedSubject); ?>">
                        <input type="hidden" name="room" value="<?php echo esc($selectedRoom); ?>">
                    <?php } ?>
                        <div class="tablewrap">
                            <table>
                                <thead>
                                    <tr>
                                        <th>Số phách</th>
                                        <th>Môn thi</th>
                                        <th>Phòng thi</th>
                                        <th>Điểm</th>
                                        <th>Trạng thái</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <?php while ($row = $rows->fetch_assoc()) {
                                        $score = $row['diemSo'];
                                        if (!$chiXem && isset($_POST['scores']) && is_array($_POST['scores']) && array_key_exists($row['maBaiThi'], $_POST['scores'])) {
                                            $postedScore = $_POST['scores'][$row['maBaiThi']];
                                            $score = is_scalar($postedScore) ? $postedScore : '';
                                        }
                                    ?>
                                        <tr>
                                            <td><?php echo esc($row['maPhach']); ?></td>
                                            <td><?php echo esc($row['tenMonThi']); ?></td>
                                            <td><?php echo esc($row['maPhongThi']); ?></td>
                                            <td>
                                                <?php if ($chiXem) { ?>
                                                    <?php echo esc($score ?? '—'); ?>
                                                <?php } else { ?>
                                                    <input type="number" min="0" max="10" step="0.01" name="scores[<?php echo esc($row['maBaiThi']); ?>]" value="<?php echo esc($score); ?>">
                                                <?php } ?>
                                            </td>
                                            <td><?php echo esc($row['trangThai']); ?></td>
                                        </tr>
                                    <?php } ?>
                                </tbody>
                            </table>
                        </div>
                    <?php if (!$chiXem) { ?>
                        <button type="submit" name="save" value="1">Lưu điểm</button>
                        </form>
                    <?php } ?>
                    </section>
    <?php
                }
            }
        }
    }
    ?>
<?php } ?>
