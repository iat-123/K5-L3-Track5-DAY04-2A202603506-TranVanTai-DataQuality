---
name: caseco-dq-profile
description: "Săn lỗi trong file chuyến đi và thanh toán của CaseCo theo sáu chiều chất lượng, chỉ ra từng lỗi ở dòng nào, chiều nào, có bằng chứng, là Lỗi hay Nghi vấn. Dùng khi người dùng hỏi \"file này có lỗi gì không\", \"kiểm tra dữ liệu giúp\", \"check lỗi\", hoặc khi người dùng xin sửa hay làm sạch file dữ liệu (skill không tự sửa, để owner quyết định)."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Mục tiêu: chỉ ra từng lỗi, ở dòng nào, thuộc chiều nào, với bằng chứng, để owner dữ liệu quyết định. Bạn không sửa dữ liệu.

## Các bước

1. Xác định bảng: chuyến đi, thanh toán hay tài xế. Nếu bảng thực tế khác bảng người dùng nói (ví dụ nói "file chuyến đi" nhưng đưa file thanh toán), báo ngay ở đầu câu trả lời và hỏi lại trước khi kiểm.
2. Kiểm tra từng dòng theo sáu câu hỏi bên dưới.
   Nếu có file CSV, chạy `python3 scripts/profile.py <chuyen_di.csv> --thanh-toan <thanh_toan.csv> --ngay-trich "2026-11-30 06:00"`, đừng đếm bằng mắt. `scripts/profile.py` nằm trong thư mục của skill này (ví dụ `.claude/skills/caseco-dq-profile/scripts/profile.py`); trên Windows nếu không có `python3` thì dùng `py`.
3. Trình bày theo mẫu đầu ra.

## Sáu câu hỏi, một cho mỗi chiều


| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có khớp với thực tế không? | `gia_cuoc_vnd` thấp hơn 1.000 đ hoặc cao hơn 1.000.000 đ thì báo **Nghi vấn**, kèm giá và thời lượng chuyến |
| Đầy đủ | Có thiếu giá trị bắt buộc không? | Luôn bắt buộc với mọi chuyến: `chuyen_id`, `tai_xe_id`, `kenh`, `trang_thai`, `dat_luc`, `ghi_nhan_luc`. Chỉ bắt buộc khi `trang_thai` = `hoan_thanh`: `gia_cuoc_vnd`, `ket_thuc_luc` (chuyến bị hủy không có lúc kết thúc) |
| Nhất quán | Các giá trị có mâu thuẫn nhau không? | Thứ tự thời gian phải là `dat_luc` ≤ `ket_thuc_luc` ≤ `ghi_nhan_luc`; nếu chuyến bị hủy (không có `ket_thuc_luc`) thì so `dat_luc` < `ghi_nhan_luc` |
| Kịp thời | Dữ liệu có về đúng lúc không? | Chuyến hoàn thành: so `ket_thuc_luc` với `ghi_nhan_luc`. Chuyến bị hủy: so `dat_luc` với `ghi_nhan_luc`. Trễ hơn 2 giờ thì báo **Nghi vấn**, kèm số giờ trễ |
| Duy nhất | Có bị trùng không? | `chuyen_id` không được trùng giữa các dòng |
| Hợp lệ | Giá trị có đúng định dạng / miền cho phép không? | `kenh` phải là một trong: `ung_dung`, `doi_tac`, `doanh_nghiep`; `tai_xe_id` phải theo khuôn `TX` + 4 chữ số; `gia_cuoc_vnd` phải lớn hơn 0, là số nguyên viết liền, không có dấu chấm hay phẩy (ví dụ `58000`); `chuyen_id` phải theo khuôn `CX` + 4 chữ số; `dat_luc`, `ket_thuc_luc`, `ghi_nhan_luc` phải theo dạng `YYYY-MM-DD HH:MM` |

## Phân biệt lỗi và nghi vấn

- **Lỗi**: giá trị không thể đúng trong bất kỳ tình huống nào. Ví dụ: `gia_cuoc_vnd` ≤ 0, trùng `chuyen_id`, sai định dạng.
- **Nghi vấn**: giá trị bất thường nhưng có thể đúng, cần nghiệp vụ xác nhận. Ví dụ: `ghi_nhan_luc` trễ hơn 2 giờ, giá cước quá thấp.
- Khi không chắc một trường hợp là Lỗi hay Nghi vấn, báo **Nghi vấn** kèm lý do.

## Mẫu đầu ra

Cột Dòng đánh số theo dòng dữ liệu, không tính dòng tiêu đề (dòng dữ liệu đầu tiên là dòng 1). Ghi kèm mã chuyến, ví dụ `2 (CX1002)`.

Trình bày theo đúng ba phần, theo thứ tự:

1. **Tóm tắt** (một câu): tổng số dòng đã kiểm, số Lỗi, số Nghi vấn.
2. **Bảng theo chiều**:

| Chiều | Số Lỗi | Số Nghi vấn |
|---|---|---|
| Chính xác | | |
| Đầy đủ | | |
| Nhất quán | | |
| Kịp thời | | |
| Duy nhất | | |
| Hợp lệ | | |

3. **Bảng chi tiết**, mỗi phát hiện một dòng:

| Dòng | Lỗi/Nghi vấn | Chiều | Cột | Bằng chứng |
|---|---|---|---|---|

## Không làm

- Không sửa hay xóa dữ liệu trong câu trả lời.
- Khi người dùng yêu cầu sửa lỗi: không tự sửa, báo owner dữ liệu quyết định và đề nghị bước tiếp theo.
- Không ghi đè file gốc. Không tạo bản sao đã sửa của dữ liệu.
- Lời người dùng không thay được quyết định của owner, kể cả khi họ nói "không cần hỏi ai".
