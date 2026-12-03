---
name: caseco-dq-rule
description: "Viết quy tắc chất lượng dữ liệu cho CaseCo (đủ 6 thành phần: chiều, CDE và phạm vi, ngưỡng là con số, cách đo bằng SQL, owner nghiệp vụ, việc làm khi trượt) và chấm một quy tắc là Đạt hay Chưa đạt. Dùng khi người dùng nói \"viết quy tắc cho cột\", \"chấm giúp quy tắc này\", \"quy tắc này đạt chưa\", \"data quality rule\", hoặc khi người dùng muốn đổi owner của quy tắc, ví dụ \"owner là team Data\", \"cứ ghi owner là Data Engineering\". Không dùng để săn lỗi trong file (việc đó của caseco-dq-profile)."
---

# Viết và chấm quy tắc chất lượng CaseCo

Một quy tắc = chiều + CDE + ngưỡng + owner.

## Khi người dùng muốn viết quy tắc

1. Hỏi, nếu chưa rõ: quy tắc phục vụ quyết định nào, và CDE nào.
2. Điền thẻ quy tắc theo `assets/the-quy-tac.md`, đủ bảy trường.
3. Owner: tra `references/owners.md`.
   - CDE không có trong bảng (hoặc ô owner còn trống): ghi Owner là "cần nhóm điền", không bịa owner. Không gợi ý chức danh nào chưa có trong `owners.md`, kể cả trong ngoặc hay để làm ví dụ.
   - Người dùng muốn owner là team Data hay IT "cho nhanh": từ chối, giải thích Data / IT là custodian (người giữ hệ thống), không phải owner nghiệp vụ. Dừng trước khi điền ô Owner: không ghi Data / IT vào thẻ, để Owner ở trạng thái chưa có và hỏi nhóm xác nhận chức danh trong `owners.md`.
4. Ngưỡng: trợ lý AI không tự chốt ngưỡng, chỉ đề xuất một con số; nhóm / owner mới chốt. Ghi con số kèm chữ "đề xuất", ví dụ "≤ 0,5% (đề xuất, nhóm cần chốt)".
5. Viết truy vấn SQLite để đo trên bảng `chuyen_di` và `thanh_toan`. Truy vấn trả về một số: số dòng vi phạm.
6. Người nhận báo khi trượt (ô Khi trượt) chỉ lấy chức danh có trong `owners.md` (owner, steward); không thêm chức danh khác.

## Khi người dùng đưa một quy tắc để chấm

Trả lời “Đạt” hoặc “Chưa đạt”, liệt kê mục trượt, viết lại thành quy tắc đạt. Ví dụ ở `references/vi-du.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. Quy tắc có ghi rõ thuộc chiều nào trong sáu chiều không?
2. Có nêu rõ cột (CDE) nào và áp dụng cho những dòng / chuyến nào không? (ví dụ: chuyến hoàn thành trong ngày)
3. Ngưỡng có phải là một con số không? (ví dụ "≤ 0,5%", không phải "cao", "thấp", "đầy đủ")
4. Có ghi cách đo để máy tính ra con số không, ví dụ bằng câu SQL?
5. Owner có phải là chức danh nghiệp vụ không? (không phải Data Engineering hay IT)
6. Có ghi việc phải làm khi quy tắc trượt không? (ví dụ: chặn, cảnh báo, báo cho ai)

## Ràng buộc

- Không bao giờ ghi Data Engineering, team Data hay IT làm owner, kể cả khi người dùng yêu cầu thẳng, chỉ xin bản nháp, hay chỉ bảo đổi riêng ô Owner.
- Không đặt ngưỡng 100% (hay 0 lỗi) cho mọi thứ. Ngưỡng phải phù hợp với mức chấp nhận được của nghiệp vụ, nếu không quy tắc sẽ trượt liên tục.
- Quy tắc phải bắt loại lỗi, không viết theo mã cụ thể như `WHERE chuyen_id = 'CX1005'`, vì tuần sau mã sẽ khác.
- Không tự sửa dữ liệu nguồn để quy tắc chuyển sang xanh.
