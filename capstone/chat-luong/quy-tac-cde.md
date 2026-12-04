# Quy tắc chất lượng cho CDE · Nhóm 2A202603506-TranVanTai (làm cá nhân)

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

**Cách xếp mức sự cố:** mức 1 khi lỗi làm sai tổng tiền (doanh thu, tiền trả tài xế hoặc đối tác) mà Tài chính hoặc ban điều hành dùng; mức 2 khi tổng tiền vẫn đúng, chỉ lệch cách chia hoặc thời điểm; mức 3 khi lỗi lẻ tẻ, ít dòng, không ảnh hưởng con số tổng. SLA khoanh vùng theo skill caseco-dq-incident: mức 1 = 2 giờ, mức 2 = 24 giờ, mức 3 = 72 giờ.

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
| Ngưỡng | ≥ 99,0% chuyến có trạng thái khớp thanh toán mỗi ngày (chuyến `hoan_thanh` có thanh toán `thanh_cong`; chuyến `huy` không có thanh toán `thanh_cong`) |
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

### DQ-R07 · Số tiền thanh toán khớp giá cước chuyến

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `thanh_toan.so_tien` · thanh toán `thanh_cong`, `don_vi` = `VND`, chuyến tương ứng có `gia_cuoc_vnd` |
| Ngưỡng | ≤ 0,5% số thanh toán trong phạm vi có `so_tien` khác `gia_cuoc_vnd`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R07 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Steward dữ liệu doanh thu; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Tài chính đối soát doanh thu và tiền thu của khách |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; người làm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo · **Hành động khi trượt:** cách ly

### DQ-R08 · Đơn vị tiền tệ hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi dòng thanh toán |
| Ngưỡng | ≤ 0,1% số dòng có `don_vi` trống hoặc khác `VND`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R08 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính và Steward dữ liệu doanh thu; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Tài chính cộng doanh thu: `so_tien` theo đơn vị khác làm tổng sai cả nghìn lần |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; người làm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; nâng mức từ 2 lên 1 · **Hành động khi trượt:** chặn

### DQ-R09 · Kênh đặt chuyến hợp lệ

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi chuyến có `kenh` không trống |
| Ngưỡng | ≤ 0,5% số chuyến có `kenh` ngoài {`ung_dung`, `doi_tac`, `doanh_nghiep`}, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R09 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Marketing và Vận hành so doanh thu theo kênh để chia ngân sách |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; người làm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; nâng mức từ 3 lên 2 · **Hành động khi trượt:** cảnh báo

### DQ-R10 · Chuyến được ghi nhận kịp thời

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · chuyến có `ket_thuc_luc` (chuyến hủy thì dùng `dat_luc`) |
| Ngưỡng | ≤ 1% số chuyến có `ghi_nhan_luc` trễ hơn 2 giờ so với `ket_thuc_luc` (hoặc `dat_luc` với chuyến hủy), mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R10 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Báo cáo doanh thu ngày: chuyến vào muộn làm số ngày đã chốt bị thiếu |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; người làm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; đổi ngưỡng trễ từ 24 giờ sang 2 giờ cho khớp skill caseco-dq-profile; 2 giờ là ngưỡng nghi vấn theo skill caseco-dq-profile, nên hành động khi trượt chỉ là cảnh báo, không dừng pipeline · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Mã chuyến không trùng

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · mọi dòng chuyến đi |
| Ngưỡng | ≤ 0,1% số dòng thừa do trùng `chuyen_id`, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R11 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Đếm chuyến và cộng doanh thu: dòng trùng làm một chuyến bị đếm hai lần |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; người làm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; nâng mức từ 2 lên 1 · **Hành động khi trượt:** cách ly

### DQ-R12 · Thời điểm kết thúc chuyến hợp lý

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · chuyến có `ket_thuc_luc` không trống |
| Ngưỡng | ≤ 0,1% số chuyến có `ket_thuc_luc` trước `dat_luc` hoặc sau thời điểm trích dữ liệu, mỗi ngày |
| Đo bằng | `capstone/chat-luong/dq_rules.sql` DQ-R12 · chạy lúc 06:00 hằng ngày |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi; đội phụ trách hệ thống nguồn sửa |
| Phục vụ quyết định | Tính thời lượng chuyến và xếp chuyến vào đúng ngày, tháng |

**Nguồn:** Claude Code (skill caseco-dq-rule) nháp; người làm chốt ngưỡng, mức sự cố, hành động khi trượt và người nhận báo; đổi chiều từ Chính xác sang Nhất quán (so hai cột thời gian) · **Hành động khi trượt:** cách ly
