# Nhật ký sự cố chất lượng dữ liệu · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> Mỗi sự cố một mục, đánh mã DQ-1, DQ-2… theo thứ tự. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Đổi dòng tiêu đề dưới đây thành `### DQ-1 · <tên ngắn của sự cố>` rồi điền.

### DQ-1 · Thanh toán HK02 ghi nghìn VND làm thiếu doanh thu kênh đối tác (tuần 48)

> Nháp: skill caseco-dq-incident (Claude Code 2.1.327, claude-opus-5-5, phiên 008eba19, workspace phòng thử) từ dữ kiện người làm đã kiểm trên CSV. Người làm duyệt; sửa mã thành DQ-1, chốt giờ phát hiện và thay quy tắc mới bằng DQ-R08 đã có.

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Chưa có quy tắc chạy thật lúc dữ liệu vào; DQ-R08 (`thanh_toan.don_vi`) mới viết, chưa chạy ở bước nạp |
| Phát hiện lúc, bởi | 2026-12-03 tối, Lab 4 chặng 2 lần 1 (skill caseco-dq-profile có `profile.py`) · dữ liệu trích 2026-11-30 06:00 |
| Mức độ | 1 · làm sai doanh thu kênh đối tác, và Tài chính dùng số này để đối soát và trả tiền cho HK02 |
| Owner | Trưởng khối Tài chính (`thanh_toan.so_tien`, `thanh_toan.don_vi`); liên quan Trưởng khối Vận hành (`chuyen_di.gia_cuoc_vnd` của 4 chuyến) |
| SLA | Khoanh vùng trong 2 giờ kể từ lúc phát hiện: tạm dừng đối soát và chi trả HK02 tuần 48 |
| Ảnh hưởng | `doanh_thu_theo_kenh.doanh_thu_vnd` (kênh đối tác); đối soát và chi trả HK02; `gia_cuoc_vnd` của 4 chuyến |
| Trạng thái | Đang xử lý |

**Dữ kiện:** sáu dữ kiện D1–D6 dưới đây, đã kiểm trên hai CSV tuần 48.

- D1: 15 dòng trong `thanh_toan_tuan48.csv` có `don_vi = nghin_VND`, `so_tien` từ 26 đến 160; các dòng còn lại là VND. Ví dụ dòng 133: TT480133, chuyến CX48150, `so_tien` 105.
- D2: 15 dòng đó thuộc 15 chuyến, cả 15 đều `doi_tac_id = HK02`; HK02 có đúng 15 chuyến trong tuần (15/15 bị), đối tác khác không bị.
- D3: Trong `chuyen_di_tuan48.csv`, 4 chuyến HK02 (CX48150, CX48192, CX48230, CX48306) có `gia_cuoc_vnd` nhỏ bất thường (ví dụ 105 cho chuyến 33 phút); các chuyến HK02 còn lại bình thường.
- D4: Cộng thô `so_tien` của 15 dòng ra 1.512 thay vì 1.512.000 đ, nên doanh thu kênh đối tác bị thiếu; Tài chính dùng số này để trả tiền HK02.
- D5: Không có quy tắc nào chặn `don_vi` khác VND trước khi nạp; DQ-R08 chưa chạy.
- D6: Lỗi chỉ được phát hiện sau khoảng 4 ngày kể từ lúc trích dữ liệu, khi chạy kiểm tra thủ công.

**5 lần vì sao**

1. Vì sao doanh thu kênh đối tác bị thiếu? Vì số tiền ghi theo nghìn VND nhưng bị cộng như VND (D1, D4).
2. Vì sao có dòng ghi nghìn VND? Vì lỗi đi theo nguồn chứ không lẻ tẻ: 100% chuyến HK02 bị, đối tác khác không bị (D2).
3. Vì sao biết lỗi nằm ở dữ liệu HK02 gửi vào? Vì đơn vị nghìn VND còn lọt sang cả `gia_cuoc_vnd` ở bảng chuyến đi (D3).
4. Vì sao dữ liệu sai đơn vị vẫn vào được báo cáo? Vì khi nạp không có bước nào kiểm tra hay quy đổi đơn vị, và phép cộng doanh thu không xét `don_vi` (D5, D4).
5. Vì sao HK02 gửi nghìn VND, và vì sao không có thỏa thuận đơn vị với đối tác? Chưa đủ dữ kiện (D2, D5), xem Cần hỏi thêm.

**Nguyên nhân gốc:** (tạm thời) quy trình tiếp nhận dữ liệu đối tác không có cổng kiểm tra và chuẩn hóa đơn vị tiền trước khi nạp; đặc tả tích hợp với đối tác có thể chưa quy định đơn vị bắt buộc · **Nhánh xương cá:** quy trình (góp phần: dữ liệu đầu vào từ HK02; đo lường, vì phát hiện muộn và bằng tay)

**Sửa ở nguồn:** chốt với HK02 mọi trường tiền gửi theo VND nguyên đồng; trong lúc chờ, bước nạp quy đổi `nghin_VND` × 1.000 và ghi rõ đơn vị gốc; tính lại `doanh_thu_theo_kenh` tuần 48 và 4 giá trị `gia_cuoc_vnd` trước khi gửi số cho Tài chính đối soát · **Quy tắc mới:** chạy DQ-R08 đã có (đếm dòng `don_vi` khác VND, hành động chặn) ở bước nạp, trước bước 2 của pipeline · **Cần hỏi thêm:** HK02 gửi nghìn VND từ khi nào, các tuần trước có bị không, đã trả tiền HK02 theo số thiếu chưa (Steward dữ liệu doanh thu, Trưởng khối Tài chính); đặc tả tích hợp với HK02 có quy định đơn vị không, gần đây có đổi định dạng file hay API không (đội phụ trách tích hợp đối tác); vì sao chỉ 4/15 chuyến sai ở `gia_cuoc_vnd` (Steward dữ liệu chuyến đi, Trưởng khối Vận hành); giờ phát hiện chính xác để tính hạn SLA 2 giờ (người chạy Lab 4)
