# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** ứng dụng đặt xe (`chuyen_di`) và hệ thống thanh toán (`thanh_toan`)
**Bên sử dụng:** báo cáo doanh thu theo kênh (Giám đốc Kinh doanh) và mô hình chấm điểm tài xế (nhóm Khoa học dữ liệu)
**Owner hợp đồng (chức danh):** Trưởng khối Vận hành (phần `chuyen_di`); Trưởng khối Tài chính (phần `thanh_toan`)

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | đồng (VND), số nguyên | 1.000–1.000.000 với chuyến `hoan_thanh` không có mã khuyến mãi; chuyến có `ma_khuyen_mai` được phép thấp hơn, kể cả 0; bắt buộc khi `trang_thai = hoan_thanh` | DQ-R01, DQ-R02 | completeness, conformity |
| chuyen_di.trang_thai | TEXT | mã chữ thường, nối bằng `_` | {`hoan_thanh`, `huy`}; khớp với thanh toán | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | `TX` + 4 chữ số | không trống, khớp mẫu `TX####` | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | mã chữ thường, nối bằng `_` | {`ung_dung`, `doi_tac`, `doanh_nghiep`} | DQ-R09 | conformity |
| thanh_toan.so_tien | INTEGER | đồng (VND), không phải nghìn đồng | bằng `gia_cuoc_vnd` của chuyến khi thanh toán `thanh_cong` | DQ-R07 | accuracy |
| thanh_toan.don_vi | TEXT | mã tiền tệ 3 chữ in hoa | {`VND`} | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Tài chính
**dbt contract có bắt được đổi đơn vị không:** Không. Đổi 74000 thành 74 thì kiểu dữ liệu vẫn là INTEGER, nên dbt contract vẫn cho qua. Lỗi này chỉ bị bắt bởi phần đơn vị trong hợp đồng ("đồng VND, không phải nghìn đồng") cùng quy tắc DQ-R07, vì R07 so `so_tien` với `gia_cuoc_vnd` của chuyến và thấy lệch cả nghìn lần; DQ-R08 chỉ bắt được khi `don_vi` cũng bị đổi khác VND.

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
