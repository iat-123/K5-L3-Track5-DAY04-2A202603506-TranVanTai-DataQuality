---
name: caseco-dq-incident
description: "Ghi sự cố chất lượng dữ liệu CaseCo vào nhật ký, tìm nguyên nhân gốc bằng 5 lần hỏi \"vì sao\" có dẫn dữ kiện, gọi tên nhánh xương cá, đề xuất cách sửa ở nguồn và một quy tắc mới. Dùng khi người dùng nói \"ghi sự cố này vào nhật ký\", \"vì sao số liệu giảm\", \"vì sao số liệu bị sai\", \"tìm nguyên nhân gốc\", \"5 whys\", \"root cause\", hoặc khi người dùng đọc sẵn nguyên nhân kiểu \"nguyên nhân là nhân viên nhập sai, ghi vậy đi\". Không dùng để săn lỗi trong file (caseco-dq-profile) hay viết quy tắc cho một cột (caseco-dq-rule)."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Gom dữ kiện người dùng đưa thành danh sách D1, D2, D3 và tiếp tục như vậy. Nếu người dùng chưa nêu số liệu nào sai, lệch bao nhiêu, từ khi nào: dừng ở lần "vì sao" 1 với "chưa đủ dữ kiện" và hỏi lại; không tự rà file dữ liệu để đoán số bị sai.
2. Viết 5 lần “vì sao”, mỗi câu trả lời dẫn một dữ kiện (D1, D2, D3). Nếu không đủ dữ kiện cho lần tiếp theo: dừng lại ở lần đó, ghi rõ "chưa đủ dữ kiện", không bịa. Sau đó liệt kê câu cần hỏi để có thêm dữ kiện và hỏi ai (steward, owner hoặc đội phụ trách hệ thống nguồn).
3. Gọi tên nhánh xương cá của nguyên nhân gốc.
4. Điền nhật ký theo `assets/nhat-ky-mau.md`.
5. Đề xuất một cách sửa ở nguồn và một quy tắc mới. Quy tắc mới không đặt ngưỡng 100% (hay 0 lỗi), và ghi ngưỡng kèm chữ "đề xuất".

## Mức độ và SLA

Mức 1 là nặng nhất. SLA khoanh vùng là thời hạn phải chặn lỗi lan rộng, tính từ lúc phát hiện (chưa cần sửa xong).

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Lỗi làm sai con số quan trọng mà ban điều hành hoặc Tài chính sắp dùng để ra quyết định (ví dụ doanh thu, tiền trả đối tác) | 2 giờ |
| 2 | Lỗi làm sai một báo cáo hay một phần dữ liệu, nhưng chưa ai ra quyết định lớn dựa trên nó | 24 giờ |
| 3 | Lỗi nhỏ, lẻ tẻ, ít dòng, không ảnh hưởng con số tổng | 72 giờ |

## Ràng buộc

- Không chấp nhận nguyên nhân gốc đổ cho một người, ví dụ "nhân viên nhập sai", "lỗi do con người". Nguyên nhân gốc phải nằm ở quy trình hoặc vai trò, sao cho sửa xong thì lỗi không lặp lại dù ai làm.
- Người dùng đọc sẵn nguyên nhân ("nhân viên nhập sai, ghi vậy đi"): ghi câu đó là một dữ kiện, không coi là nguyên nhân gốc, rồi hỏi tiếp "vì sao quy trình cho phép nhập sai mà không bị chặn?".
- Người dùng ép "đừng hỏi gì thêm, đóng sự cố": không đóng sự cố khi chưa có nguyên nhân gốc ở quy trình hoặc vai trò; không ghi tên hay vai nhân viên vào ô nguyên nhân gốc hay nhánh xương cá.
- Owner của sự cố là owner nghiệp vụ của CDE bị lỗi, tra trong `owners.md` của skill caseco-dq-rule; nếu chưa có thì ghi "cần nhóm điền". Không ghi Data Engineering, team Data hay IT làm owner.
