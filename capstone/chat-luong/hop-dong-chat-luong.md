# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

**Bên cung cấp:** …
**Bên sử dụng:** …
**Owner hợp đồng (chức danh):** …

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | … | … | … | … | … |
| chuyen_di.trang_thai | … | … | … | … | … |
| chuyen_di.tai_xe_id | … | … | … | … | … |
| chuyen_di.kenh | … | … | … | … | … |
| thanh_toan.so_tien | … | … | … | … | … |
| thanh_toan.don_vi | … | … | … | … | … |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** …
**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** …
**dbt contract có bắt được đổi đơn vị không:** …

> Gợi ý cho câu cuối: dbt model contract kiểm tên cột và kiểu dữ liệu lúc build. Nếu `so_tien` vẫn là số nguyên
> nhưng tính theo nghìn đồng thì sao? Phần nào của hợp đồng ở trên mới bắt được?
