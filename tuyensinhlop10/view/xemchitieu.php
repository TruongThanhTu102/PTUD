<?php
// UC12: Sở GD&ĐT xem sức chứa và giao hoặc cập nhật chỉ tiêu cho từng trường trong kỳ.
if (!defined('APP_ENTRY')) {
    http_response_code(403);
    exit;
}
include_once("controller/cChiTieu.php");
$p = new clsCCT();
$ds = dsKy();
$ky = chonKy($ds, !isset($_GET['ky']), uuTienDangDienRa: true);
// Lấy thời điểm xét tuyển của kỳ đang chọn, kể cả khi chưa có trường.
$kyHienTai = null;
while ($r = $ds->fetch_assoc()) {
    if ($r['maKyTuyenSinh'] == $ky) {
        $kyHienTai = $r;
        break;
    }
}
if ($ds->num_rows > 0) {
    $ds->data_seek(0);
}
$truong = '';
if (isset($_GET['truong']) && is_string($_GET['truong'])) {
    $truong = $_GET['truong'];
}
?>
<style>
    /* Chỉ giữ CSS đặc thù của UC12. */
    .ct-ui .filter label {
        flex: 0 1 380px;
    }

    .ct-ui .ct-thoihan {
        background: #f4f6f9;
        padding: 12px;
        border-radius: 5px;
    }

    .ct-ui .ct-thoihan p {
        margin: 4px 0;
    }

    .ct-ui .ct-thongke {
        margin: 16px 0;
        line-height: 1.8;
    }

    .ct-ui .ct-num {
        text-align: center;
    }

</style>
<div class="so-ui ct-ui">
    <?php

    if (!$kyHienTai) {
        echo '<h1>Phân bổ chỉ tiêu tuyển sinh</h1>';
        kyChon('chitieu', $ky, $ds);
        tb('Chưa có kỳ tuyển sinh hợp lệ.');
        echo '</div>';
        return;
    }
    $thongBao = '';
    $loiLuu = '';
    try {
        // DEMO UC12 — Nút phân bổ và lưu thay đổi đều gọi update() với kỳ, trường và số lượng.
        if (isset($_POST['save'])) {
            kiemTraPost();
            $maTruong = $_POST['truong'] ?? '';
            if ($maTruong === '' || $maTruong !== $truong) {
                throw new Exception('Vui lòng chọn trường THPT.');
            }
            $thongBao = $p->update($ky, $maTruong, $_POST['sl'] ?? '');
        }
    } catch (mysqli_sql_exception $e) {
        $loiLuu = 'Đã xảy ra lỗi khi lưu dữ liệu. Vui lòng thử lại.';
    } catch (Exception $e) {
        $loiLuu = $e->getMessage();
    }
    $kq = $p->getAllCT($ky);
    $danhSachTruong = array();
    $chon = null;
    $daPhanBo = 0;
    $tongChiTieu = 0;
    while ($r = $kq->fetch_assoc()) {
        $danhSachTruong[] = $r;
        if ($r['maTruong'] == $truong) {
            $chon = $r;
        }
        if ($r['soLuongChiTieu'] !== null) {
            $daPhanBo++;
            $tongChiTieu += (int)$r['soLuongChiTieu'];
        }
    }
    $tongTruong = count($danhSachTruong);
    $ngayXetTuyen = $kyHienTai['ngayBatDauXetTuyen'];
    $duocSua = false;
    if ($ngayXetTuyen && strtotime($ngayXetTuyen) > DongHoHeThong::hienTai()->getTimestamp() && $kyHienTai['trangThaiCongBoKetQua'] == 0) {
        $duocSua = true;
    }
    if (count($danhSachTruong) > 0) {
        $duocSua = (bool)$danhSachTruong[0]['duocSua'];
    }

    if ($chon && $chon['duocSua'] && $chon['sucChua'] !== null) {
        $sl = $chon['soLuongChiTieu'];
        if ($loiLuu !== '' && isset($_POST['sl']) && is_scalar($_POST['sl'])) {
            $sl = $_POST['sl'];
        }
    ?>
        <div class="page-title">
            <h1><?php echo $chon['soLuongChiTieu'] === null ? 'Phân bổ chỉ tiêu tuyển sinh' : 'Cập nhật chỉ tiêu tuyển sinh'; ?></h1>
        </div>
        <section class="panel">
            <h2>Thông tin trường THPT</h2>
            <form method="post" action="?page=chitieu&amp;ky=<?php echo urlencode($ky); ?>&amp;truong=<?php echo urlencode($chon['maTruong']); ?>">
                <?php token(); ?>
                <input type="hidden" name="truong" value="<?php echo esc($chon['maTruong']); ?>">
                <fieldset class="detail-fieldset">
                    <label>Mã trường
                        <input value="<?php echo esc($chon['maTruong']); ?>" readonly>
                    </label>
                    <label>Tên trường
                        <input value="<?php echo esc($chon['tenTruong']); ?>" readonly>
                    </label>
                    <label>Khả năng tiếp nhận
                        <input value="<?php echo esc($chon['sucChua']); ?> học sinh" readonly>
                    </label>
                    <label>Chỉ tiêu hiện tại
                        <input value="<?php echo esc($chon['soLuongChiTieu'] === null ? 'Chưa phân bổ' : $chon['soLuongChiTieu'] . ' học sinh'); ?>" readonly>
                    </label>
                    <label for="ct-sl">
                        <?php echo $chon['soLuongChiTieu'] === null ? 'Chỉ tiêu được giao' : 'Chỉ tiêu mới'; ?>
                        <input id="ct-sl" type="number" name="sl" min="1" step="1" max="<?php echo esc($chon['sucChua']); ?>" value="<?php echo esc($sl ?? ''); ?>" required>
                    </label>
                    <div class="full">
                        <button type="submit" name="save"><?php echo $chon['soLuongChiTieu'] === null ? 'Xác nhận phân bổ' : 'Lưu thay đổi'; ?></button>
                        <a class="btn secondary" href="?page=chitieu&ky=<?php echo urlencode($ky); ?>">Hủy</a>
                    </div>
                </fieldset>
            </form>
        </section>
    <?php } else { ?>
        <div class="page-title">
            <div>
                <h1>Phân bổ chỉ tiêu tuyển sinh</h1>
            </div>
        </div>
        <section class="panel">
            <h2>Danh sách trường THPT</h2>
            <form method="get" class="filter">
                <input type="hidden" name="page" value="chitieu">
                <label>Kỳ tuyển sinh
                    <select name="ky">
                        <?php while ($r = $ds->fetch_assoc()) { ?>
                            <option value="<?php echo esc($r['maKyTuyenSinh']); ?>" <?php if ($ky == $r['maKyTuyenSinh']) echo 'selected'; ?>>
                                <?php echo esc($r['tenKyTuyenSinh']); ?>
                            </option>
                        <?php } ?>
                    </select>
                </label>
                <button type="submit">Tra cứu</button>
            </form>
            <div class="ct-thoihan">
                <p>Thời điểm bắt đầu xét tuyển: <b><?php echo $ngayXetTuyen ? esc(date('d/m/Y - H:i', strtotime($ngayXetTuyen))) : 'Chưa thiết lập'; ?></b></p>
                <p>Trạng thái: <b><?php echo $duocSua ? 'Cho phép phân bổ và cập nhật' : 'Đã khóa thay đổi chỉ tiêu'; ?></b></p>
            </div>
            <p class="ct-thongke">
                Tổng số trường: <b><?php echo $tongTruong; ?></b>
                · Đã phân bổ: <b><?php echo $daPhanBo; ?></b>
                · Chưa phân bổ: <b><?php echo $tongTruong - $daPhanBo; ?></b>
                · Tổng chỉ tiêu: <b><?php echo number_format($tongChiTieu, 0, ',', '.'); ?></b>
            </p>
            <div class="scroll">
                <table>
                    <tr>
                        <th>Mã trường</th>
                        <th>Trường THPT</th>
                        <th class="ct-num">Khả năng tiếp nhận</th>
                        <th class="ct-num">Chỉ tiêu hiện tại</th>
                        <th>Trạng thái</th>
                        <th>Thao tác</th>
                    </tr>
                    <?php if (count($danhSachTruong) == 0) { ?>
                        <tr>
                            <td colspan="6">Chưa có dữ liệu trường THPT trong kỳ này.</td>
                        </tr>
                    <?php } ?>
                    <?php foreach ($danhSachTruong as $r) {
                        $trangThai = 'Chưa phân bổ';
                        $nut = 'Phân bổ';
                        if ($r['soLuongChiTieu'] !== null) {
                            $trangThai = 'Đã phân bổ';
                            $nut = 'Cập nhật';
                        }
                    ?>
                        <tr>
                            <td><?php echo esc($r['maTruong']); ?></td>
                            <td><?php echo esc($r['tenTruong']); ?></td>
                            <td class="ct-num"><?php echo esc($r['sucChua'] ?? 'Chưa thiết lập'); ?></td>
                            <td class="ct-num"><?php echo esc($r['soLuongChiTieu'] ?? '—'); ?></td>
                            <td><?php echo $trangThai; ?></td>
                            <td><?php if ($r['sucChua'] === null) { ?>
                                    <?php if (in_array('UC11', $quyen, true)) { ?>
                                        <a class="action-btn" href="<?php echo esc('?' . http_build_query([
                                            'page' => 'truong', 'ky' => $ky, 'type' => 'THPT', 'mode' => 'edit', 'id' => $r['maTruong'],
                                        ])); ?>">Thiết lập sức chứa</a>
                                    <?php } else { ?>Chưa thiết lập<?php } ?>
                                <?php } elseif ($r['duocSua']) { ?>
                                    <a class="action-btn" href="?page=chitieu&ky=<?php echo urlencode($ky); ?>&truong=<?php echo urlencode($r['maTruong']); ?>"><?php echo $nut; ?></a>
                                <?php } else {
                                    echo 'Đã khóa';
                                } ?>
                            </td>
                        </tr>
                    <?php } ?>
                </table>
            </div>
        </section>

    <?php } ?>
    <?php if ($thongBao !== '' || $loiLuu !== '') { ?>
        <dialog class="portal-dialog" aria-labelledby="ct-ketqua-title" data-open-on-load>
            <header class="portal-dialog-header">
                <h2 id="ct-ketqua-title"><?php echo $loiLuu === '' ? esc($thongBao) : 'Không thể lưu chỉ tiêu'; ?></h2>
                <form method="dialog">
                    <button type="submit" class="secondary" data-close-dialog autofocus>Đóng</button>
                </form>
            </header>
            <?php if ($loiLuu !== '') { ?>
                <p class="alert error"><?php echo esc($loiLuu); ?></p>
            <?php } else { ?>
                <?php if ($chon && $chon['soLuongChiTieu'] !== null) { ?>
                    <p>Đã lưu <strong><?php echo number_format((int)$chon['soLuongChiTieu'], 0, ',', '.'); ?> chỉ tiêu</strong> cho <strong><?php echo esc($chon['tenTruong']); ?></strong>.</p>
                <?php } ?>
            <?php } ?>
        </dialog>
    <?php } ?>
    <?php if (isset($soImportHtml)) echo $soImportHtml; ?>
</div>
