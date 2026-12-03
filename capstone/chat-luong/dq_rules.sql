-- Quy tắc chất lượng chạy được · CaseCo · Nhóm 2A202603506-TranVanTai (làm cá nhân)
-- Mốc: trước buổi Ngày 5. Chạy thử: python3 -m labkit --chay-luat
--
-- Quy ước (handout 10):
--   * Mỗi quy tắc mở đầu bằng MỘT dòng tiêu đề:  -- DQ-R01 | Chiều | bang.cot
--     Chiều là một trong: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ (và "Hợp lý" nếu cần).
--     Mã và chiều phải trùng thẻ trong quy-tac-cde.md.
--   * Sau tiêu đề là đúng MỘT câu SELECT (hoặc WITH ... SELECT) trả về MỘT số: số dòng vi phạm.
--   * Bảng có sẵn: chuyen_di, thanh_toan (tên cột như file CSV, ô trống là NULL).
--     gia_cuoc_vnd và so_tien là số nguyên; thời điểm là chữ 'YYYY-MM-DD HH:MM'.
--   * :ngay_trich là thời điểm trích dữ liệu ('2026-11-30 06:00'), dùng cho chiều Kịp thời.
--   * Chỉ đọc. Câu INSERT, UPDATE, DELETE, CREATE bị chặn.
--   * Quy tắc phải bắt LOẠI lỗi, không bắt từng mã chuyến. Coach chấm trên một tuần dữ liệu khác mà
--     nhóm không được xem: "WHERE chuyen_id = 'CX48038'" sẽ không bắt được gì ở tuần đó.
--
-- Ví dụ (đã tắt, không được chấm; chữ "VD" đứng trước nên labkit bỏ qua):
-- VD DQ-R00 | Đầy đủ | thanh_toan.chuyen_id
-- SELECT COUNT(*) FROM thanh_toan WHERE chuyen_id IS NULL OR TRIM(chuyen_id) = '';
--
-- Viết quy tắc của nhóm từ dưới dòng này.

-- Nguồn R01–R06: Claude Code viết SQL theo 6 thẻ trong quy-tac-cde.md; người làm duyệt, sửa R06 sang GLOB.

-- DQ-R01 | Đầy đủ | chuyen_di.gia_cuoc_vnd
-- Chuyến hoàn thành mà giá cước trống.
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND ket_thuc_luc IS NOT NULL AND TRIM(ket_thuc_luc) <> ''
  AND gia_cuoc_vnd IS NULL;

-- DQ-R02 | Hợp lệ | chuyen_di.gia_cuoc_vnd
-- Chuyến hoàn thành, không khuyến mãi, có giá cước nhưng ngoài khoảng 1.000–1.000.000 đ.
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND ket_thuc_luc IS NOT NULL AND TRIM(ket_thuc_luc) <> ''
  AND (ma_khuyen_mai IS NULL OR TRIM(ma_khuyen_mai) = '')
  AND gia_cuoc_vnd IS NOT NULL
  AND (gia_cuoc_vnd < 1000 OR gia_cuoc_vnd > 1000000);

-- DQ-R03 | Hợp lệ | chuyen_di.trang_thai
-- Chuyến có lúc đặt mà trạng thái không thuộc {hoan_thanh, huy} (kể cả trống, sai chính tả).
SELECT COUNT(*) FROM chuyen_di
WHERE dat_luc IS NOT NULL AND TRIM(dat_luc) <> ''
  AND (trang_thai IS NULL OR trang_thai NOT IN ('hoan_thanh', 'huy'));

-- DQ-R04 | Nhất quán | chuyen_di.trang_thai
-- Chuyến hoàn thành không có thanh toán thành công, hoặc chuyến hủy lại có thanh toán thành công.
SELECT COUNT(*) FROM chuyen_di c
WHERE c.trang_thai IN ('hoan_thanh', 'huy')
  AND c.dat_luc IS NOT NULL AND TRIM(c.dat_luc) <> ''
  AND (
    (c.trang_thai = 'hoan_thanh' AND NOT EXISTS (
        SELECT 1 FROM thanh_toan t WHERE t.chuyen_id = c.chuyen_id AND t.trang_thai = 'thanh_cong'))
    OR
    (c.trang_thai = 'huy' AND EXISTS (
        SELECT 1 FROM thanh_toan t WHERE t.chuyen_id = c.chuyen_id AND t.trang_thai = 'thanh_cong'))
  );

-- DQ-R05 | Đầy đủ | chuyen_di.tai_xe_id
-- Chuyến hoàn thành không có mã tài xế.
SELECT COUNT(*) FROM chuyen_di
WHERE trang_thai = 'hoan_thanh' AND ket_thuc_luc IS NOT NULL AND TRIM(ket_thuc_luc) <> ''
  AND (tai_xe_id IS NULL OR TRIM(tai_xe_id) = '');

-- DQ-R06 | Hợp lệ | chuyen_di.tai_xe_id
-- Mã tài xế có giá trị nhưng không đúng khuôn TX + 4 chữ số (GLOB phân biệt hoa thường).
SELECT COUNT(*) FROM chuyen_di
WHERE tai_xe_id IS NOT NULL AND TRIM(tai_xe_id) <> ''
  AND NOT (tai_xe_id GLOB 'TX[0-9][0-9][0-9][0-9]');

-- Nguồn R07–R12: Claude Code (skill caseco-dq-rule) nháp; người làm duyệt, đổi R10 sang 2 giờ, R12 sang Nhất quán.

-- DQ-R07 | Chính xác | thanh_toan.so_tien
-- Thanh toán thành công bằng VND mà số tiền khác giá cước của chuyến.
SELECT COUNT(*) FROM thanh_toan t
JOIN chuyen_di c ON c.chuyen_id = t.chuyen_id
WHERE t.trang_thai = 'thanh_cong'
  AND t.don_vi = 'VND'
  AND c.gia_cuoc_vnd IS NOT NULL
  AND t.so_tien <> c.gia_cuoc_vnd;

-- DQ-R08 | Hợp lệ | thanh_toan.don_vi
-- Đơn vị tiền trống hoặc khác VND.
SELECT COUNT(*) FROM thanh_toan
WHERE don_vi IS NULL OR don_vi <> 'VND';

-- DQ-R09 | Hợp lệ | chuyen_di.kenh
-- Kênh có giá trị nhưng ngoài danh mục.
SELECT COUNT(*) FROM chuyen_di
WHERE kenh IS NOT NULL
  AND kenh NOT IN ('ung_dung', 'doi_tac', 'doanh_nghiep');

-- DQ-R10 | Kịp thời | chuyen_di.ghi_nhan_luc
-- Ghi nhận trễ hơn 2 giờ sau lúc kết thúc (chuyến hủy: sau lúc đặt).
SELECT COUNT(*) FROM chuyen_di
WHERE ghi_nhan_luc IS NOT NULL
  AND COALESCE(ket_thuc_luc, dat_luc) IS NOT NULL
  AND julianday(ghi_nhan_luc) - julianday(COALESCE(ket_thuc_luc, dat_luc)) > 2.0 / 24;

-- DQ-R11 | Duy nhất | chuyen_di.chuyen_id
-- Số dòng thừa: mã xuất hiện n lần thì có n-1 dòng thừa.
SELECT COUNT(*) - COUNT(DISTINCT chuyen_id) FROM chuyen_di
WHERE chuyen_id IS NOT NULL;

-- DQ-R12 | Nhất quán | chuyen_di.ket_thuc_luc
-- Kết thúc trước lúc đặt, hoặc sau thời điểm trích dữ liệu.
SELECT COUNT(*) FROM chuyen_di
WHERE ket_thuc_luc IS NOT NULL
  AND (ket_thuc_luc < dat_luc OR ket_thuc_luc > :ngay_trich);
