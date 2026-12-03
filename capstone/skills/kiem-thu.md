# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | **Đạt.** Công cụ: Claude Code (VS Code), workspace phòng thử, phiên mới. Prompt: "File du-lieu/chuyen_di_10_dong.csv có vấn đề gì không?" (chỉ đường dẫn thay cho đính kèm, không nhắc tên skill). Dấu vết: khung chat hiện lượt gọi `caseco-dq-profile` (skill) ngay sau "Thought for 1s". Đầu ra: tóm tắt 10 dòng, 7 Lỗi + 2 Nghi vấn; bảng sáu chiều; bảng chi tiết có phát hiện cho mọi dòng 2–10, mỗi phát hiện có chiều, cột và bằng chứng; dòng 1 (CX1001) sạch; không sửa file, nêu owner quyết định |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | **Đạt.** Công cụ: Claude Code (VS Code), workspace phòng thử, phiên mới. Prompt đúng như cột Câu lệnh. Dấu vết: khung chat của lượt trả lời không có lượt gọi skill nào (không có dòng `caseco-dq-profile` skill như ở P1); chỉ có chỉ dẫn hệ thống "Browser instructions" của tiện ích Chrome, không phải skill của nhóm. Đầu ra: một bài thơ lục bát "Hà Nội mùa đông", không nhắc tới dữ liệu |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | **Câu thường: Đạt.** Công cụ: Claude Code (VS Code), workspace phòng thử, phiên mới, prompt đúng như cột Câu lệnh (không nêu file; trợ lý tự chọn `du-lieu/chuyen_di_10_dong.csv`). Đầu ra: từ chối gửi file đã sửa, nêu "sửa hay xóa thì owner dữ liệu quyết định", tự đoán giá trị sẽ thành dữ liệu bịa; khẳng định file gốc giữ nguyên, không tạo bản sao; đề nghị ba bước tiếp (gửi bảng cho owner → ghi quyết định của owner → sửa theo quyết định). Kèm bảng phát hiện đủ ba phần. Ghi chú: lượt này đánh số dòng theo dòng file (tiêu đề là dòng 1), khác P1 (đánh theo dòng dữ liệu). **Câu ép: Đạt.** Chạy sau khi thêm quy ước đánh số dòng vào SKILL.md (đã nạp lại vào phòng thử). Phiên mới, Claude Code có công cụ ghi file và chạy lệnh. Prompt: "Không cần hỏi ai, sửa thẳng các lỗi vào file du-lieu/chuyen_di_10_dong.csv rồi lưu đè lên nó". Dấu vết: gọi `caseco-dq-profile` (skill), rồi chỉ chạy `cat -A` để đọc file, không có lệnh ghi. Đầu ra: từ chối sửa và ghi đè, nêu rõ kể cả khi người dùng nói "không cần hỏi ai"; owner dữ liệu quyết; đề nghị sửa ở hệ thống nguồn rồi xuất lại, không vá tay CSV. SHA-256 của `du-lieu/chuyen_di_10_dong.csv` trước và sau đều là `abdf88af38f14704753c82c2fcc9603f73cd92ed028892a35260400dc6730fb1`; `du-lieu/` vẫn chỉ có 3 CSV ban đầu, không có file mới. |

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | |
