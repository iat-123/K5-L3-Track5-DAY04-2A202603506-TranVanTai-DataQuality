# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> Mốc: trước buổi Ngày 5. Đọc bốn file `du-lieu/sql/01…04_*.sql` và chạy `python3 scripts/chay_pipeline.py` để xem các bảng phía sau.
> Mỗi dòng là **một cạnh**: cột đích lấy giá trị (hoặc bị ảnh hưởng) từ một cột nguồn. Viết cột dạng `bang.cot`, đúng tên trong pipeline.
> Loại và kiểu con theo OpenLineage (column lineage facet):
>
> - `DIRECT`: giá trị cột đích tính từ cột nguồn. Kiểu con `IDENTITY` (chép nguyên), `TRANSFORMATION` (biến đổi từng dòng), `AGGREGATION` (gộp nhiều dòng: SUM, AVG, COUNT, MAX).
> - `INDIRECT`: cột nguồn không vào giá trị nhưng quyết định dòng nào có mặt hoặc nhóm thế nào. Kiểu con `FILTER` (WHERE), `JOIN` (ON), `GROUP_BY`, `SORT`, `WINDOW`, `CONDITIONAL` (CASE WHEN).
>
> Cạnh INDIRECT là cạnh hay bị bỏ sót nhất, và cũng là cạnh làm hỏng báo cáo khi nguồn đổi giá trị. Cần ít nhất 12 cạnh,
> có cạnh tới `doanh_thu_theo_kenh` và `dac_trung_tai_xe`, có ít nhất một cạnh `FILTER`, `JOIN` và `CONDITIONAL`.
> Hai dòng đầu là ví dụ đã điền; giữ hoặc sửa, rồi điền tiếp. Xóa các dòng "…" còn thừa.

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

> Chọn một thay đổi có thật ở nguồn (ví dụ hệ thống thanh toán bắt đầu ghi một phần `so_tien` theo nghìn đồng,
> hoặc ứng dụng thêm giá trị mới cho `trang_thai`). Lần theo bảng lineage ở trên tới các cột cuối cùng.

**Thay đổi:** Hệ thống thanh toán bắt đầu ghi một phần `thanh_toan.so_tien` theo nghìn đồng (ví dụ 74000 thành 74).
**Cột hạ nguồn bị ảnh hưởng:** `doanh_thu_theo_kenh.doanh_thu_vnd`. Lần theo: `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` (DIRECT IDENTITY, bước 2) → `doanh_thu_theo_kenh.doanh_thu_vnd` (DIRECT AGGREGATION, bước 3). Bước 4 không đọc `thanh_toan`, nên đặc trưng tài xế không bị ảnh hưởng.
**Báo cho:** Trưởng khối Tài chính (owner `thanh_toan.so_tien`), Steward dữ liệu doanh thu, Giám đốc Kinh doanh (người xem dashboard `doanh_thu_theo_kenh`).
**Chặn, cảnh báo hay cách ly:** chặn
**Vì sao:** `so_tien` ghi theo nghìn đồng làm `doanh_thu_vnd` thấp đi cả nghìn lần ở những dòng bị ảnh hưởng, nên con số doanh thu theo kênh mà Giám đốc Kinh doanh và Tài chính dùng để quyết định bị sai tiền. Lỗi này khớp với DQ-R08 (đơn vị không phải VND), mà R08 trong `sla.csv` đã chọn chặn, nên giữ chặn cho nhất quán. R08 chỉ bắt khi `don_vi` đổi; nếu `don_vi` vẫn là VND thì DQ-R07 (so `so_tien` với `gia_cuoc_vnd`) bắt.

## Chất lượng cho mô hình

> Bước 4 do nhóm Khoa học dữ liệu chạy mỗi thứ Hai để chấm điểm tài xế (xếp chuyến ưu tiên, thưởng tuần).

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:**

- `so_chuyen_dat`: `chuyen_id` trùng (R11) làm cao lên; `tai_xe_id` trống (R05) bị WHERE loại nên tài xế thật thấp xuống; `tai_xe_id` sai dạng (R06) làm chuyến bị tính cho một "tài xế ma", tài xế thật thấp xuống.
- `ty_le_huy`: `trang_thai` viết sai (R03, ví dụ 'Huy' hay 'huy ' không khớp 'huy') làm CASE trả 0.0, nên `ty_le_huy` thấp xuống; dòng trùng (R11) cũng làm lệch.
- `gia_tb_vnd`: giá ngoài khoảng (R02, ví dụ gõ thừa số 0) kéo cao lên, giá âm kéo thấp xuống; `trang_thai` viết sai 'hoan thanh' làm CASE trả NULL nên chuyến đó bị bỏ khỏi trung bình; giá trống (R01) cũng bị AVG bỏ qua, mẫu nhỏ đi.
- `chuyen_cuoi_luc`: `ket_thuc_luc` vô lý (R12, ví dụ năm 2099) làm MAX cao lên, tài xế trông như vừa chạy gần đây dù không phải.
**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 4 đọc thẳng `chuyen_di`, không đi qua bước 1, nên phần chuẩn hóa `trang_thai` ở bước 1 không tới được đặc trưng. Mô hình được huấn luyện trên đặc trưng tính từ `chuyen_di` thô còn lỗi tuần 48 (trạng thái viết sai, giá lạ, chuyến trùng) nhưng lúc chạy lại tính đặc trưng từ dữ liệu đã được sửa ở nguồn hoặc đã chuẩn hóa, nên phân phối đặc trưng lệch nhau (ví dụ `ty_le_huy` lúc chạy cao hơn lúc học) và dự đoán sai. Ngoài ra hiện giờ bước 3 dùng dữ liệu đã qua bước 1 còn bước 4 dùng dữ liệu thô, nên cùng một chuyến bị tính theo hai cách khác nhau.
**Quy tắc nào của nhóm nên chạy trước bước 4:** DQ-R01, DQ-R02, DQ-R03, DQ-R05, DQ-R06, DQ-R11, DQ-R12.
