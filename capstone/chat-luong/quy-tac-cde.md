# Quy tắc chất lượng cho CDE · Nhóm …

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

### DQ-R01 · Giá cước không bị trống ở chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · các chuyến `trang_thai = hoan_thanh` có `ket_thuc_luc` trong ngày đo |
| Ngưỡng | ≥ 99,5% chuyến có giá cước (không trống) mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R01 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn (app đặt xe / tính cước) sửa |
| Phục vụ quyết định | Khối Vận hành và Tài chính dùng để chốt doanh thu ngày và đối soát với thanh toán |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; nhóm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo · **Hành động khi trượt:** cách ly

### DQ-R02 · Giá cước nằm trong khoảng hợp lý

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · các chuyến `hoan_thanh` không có `ma_khuyen_mai`, đã có giá cước, `ket_thuc_luc` trong ngày đo |
| Ngưỡng | ≥ 99,5% chuyến có giá cước là số nguyên từ 1.000 đến 1.000.000 đ, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R02 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Nhóm Phân tích kinh doanh dùng để tính giá trung bình mỗi chuyến và quyết định điều chỉnh giá |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; nhóm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; nhóm đổi khoảng giá sang 1.000–1.000.000 đ cho khớp skill caseco-dq-profile · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái chuyến nằm trong danh mục cho phép

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi chuyến có `dat_luc` trong ngày đo |
| Ngưỡng | ≥ 99,5% chuyến có `trang_thai` thuộc {`hoan_thanh`, `huy`} mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R03 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Khối Vận hành dùng tỷ lệ hoàn thành và tỷ lệ hủy theo ngày để điều phối tài xế |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; nhóm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo · **Hành động khi trượt:** cách ly

### DQ-R04 · Trạng thái chuyến khớp với thanh toán

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` đối chiếu `thanh_toan` · các chuyến `hoan_thanh` hoặc `huy` có `dat_luc` trong ngày đo. Khớp là: chuyến `hoan_thanh` có ít nhất một thanh toán `thanh_cong`; chuyến `huy` không có thanh toán `thanh_cong` nào |
| Ngưỡng | ≥ 99,0% chuyến khớp mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R04 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và Steward dữ liệu doanh thu; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Đối soát chuyến với doanh thu: chuyến hủy mà vẫn thu tiền, hoặc hoàn thành mà chưa thu tiền, đều làm sai doanh thu |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; nhóm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo · **Hành động khi trượt:** cách ly

### DQ-R05 · Chuyến hoàn thành phải có tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · các chuyến `hoan_thanh` có `ket_thuc_luc` trong ngày đo |
| Ngưỡng | ≥ 99,8% chuyến có `tai_xe_id` không trống mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R05 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 1, báo Trưởng nhóm Quản lý tài xế và Steward dữ liệu tài xế; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Nhóm Quản lý tài xế dùng để tính thu nhập, thưởng và đánh giá tài xế |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; nhóm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo · **Hành động khi trượt:** cách ly

### DQ-R06 · Mã tài xế đúng định dạng TX + 4 chữ số

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi chuyến có `tai_xe_id` không trống, theo ngày `ghi_nhan_luc` (mọi trạng thái) |
| Ngưỡng | ≥ 99,5% mã khớp mẫu `TX` + 4 chữ số mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R06 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng nhóm Quản lý tài xế |
| Khi trượt | Mở sự cố mức 1, báo Trưởng nhóm Quản lý tài xế và Steward dữ liệu tài xế; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Nhóm Quản lý tài xế nối chuyến với hồ sơ tài xế để tính thu nhập và xếp hạng |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; nhóm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; nhóm nâng mức sự cố từ 3 lên 1 · **Hành động khi trượt:** cách ly
