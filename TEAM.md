# TEAM · Track 5 · Day 04

- **Tên nhóm** 2A202603506-TranVanTai (làm cá nhân, được thầy cho phép)
- **Lớp:** L3 - Track 5
- **Nhóm red-team của chúng tôi trong Lab 4 (nhóm bên cạnh):** chưa có, làm cá nhân; hỏi thầy cách thay thế

## Thành viên

Điền một dòng cho mỗi thành viên. Cột "Phần việc trước Ngày 5" chia bốn mảng: quy tắc SQL, SLA, lineage cột, hợp đồng và charter.

| STT | Tên GitHub | Họ và tên (bản riêng) | MSSV (bản riêng) | Phần việc trước Ngày 5 |
|---:|---|---|---|---|
| 1 | iat-123 | | | Cả bốn mảng: quy tắc SQL (`dq_rules.sql`), SLA (`sla.csv`), lineage cột (`lineage-cot.md`), hợp đồng và charter (`hop-dong-chat-luong.md`, `charter-v0.md`, `muc-truong-thanh.md`) |

## Vai trong ba chu trình và Lab 4

> Làm cá nhân (thầy cho phép), nên một người giữ cả ba vai ở mọi chu trình.

Vai đổi sau mỗi chu trình: **Người gõ** (gõ SKILL.md và nạp bản mới), **Người đọc slide** (đọc to yêu cầu, giữ giờ), **Người thử** (chạy câu lệnh kiểm thử trong cuộc trò chuyện mới, ghi kết quả và bằng chứng vào `capstone/skills/kiem-thu.md`).

| Phần | Người gõ | Người đọc slide | Người thử |
|---|---|---|---|
| Chu trình 1 · skill hồ sơ | iat-123 | iat-123 | iat-123 |
| Chu trình 2 · skill quy tắc | iat-123 | iat-123 | iat-123 |
| Chu trình 3 · skill sự cố | iat-123 | iat-123 | iat-123 |
| Lab 4 · skill-off | iat-123 | iat-123 | iat-123 |

## INDIVIDUAL

Mỗi bạn sao chép mục dưới đây và ghi một việc cụ thể mình đã làm cùng một điều mình học được. Bài viết cá nhân nộp riêng trên LMS.

### @iat-123

- **Phần tôi đã đóng góp:** làm toàn bộ bài một mình (thầy cho phép), dùng Claude Code làm trợ lý.
  - Săn lỗi 10 dòng (`ngay-04/san-loi-10-dong.md`): chỉ ra chiều, cột, bằng chứng, Lỗi hay Nghi vấn, và phe bị ảnh hưởng cho từng dòng.
  - Ba skill trong `capstone/skills/`: chốt nội dung từng phần cho caseco-dq-profile (sáu chiều, Lỗi/Nghi vấn, không tự sửa), caseco-dq-rule (bảng kiểm 6 tiêu chí, owner chỉ lấy từ `owners.md`), caseco-dq-incident (5 vì sao có dẫn dữ kiện, mức 1/2/3 với SLA 2/24/72 giờ); điền `owners.md` (8 CDE); kiểm thử P1, P3, P4, R1–R4, I2, I3 trong phiên mới và ghi vào `kiem-thu.md`.
  - Trước Ngày 5: chốt ngưỡng, mức sự cố và hành động cho 12 quy tắc (`quy-tac-cde.md`, `dq_rules.sql`), `sla.csv`, 23 cạnh lineage cột cùng phân tích tác động và chất lượng cho mô hình (`lineage-cot.md`), hợp đồng chất lượng, mục "Lineage và chất lượng dữ liệu" trong charter và dòng Chất lượng dữ liệu trong bảng trưởng thành.
- **Điều tôi học được:**
  - Nguyên nhân gốc không được là một người. "Nhân viên nhập sai" chỉ là dữ kiện; nguyên nhân gốc phải nằm ở quy trình hoặc công cụ (ví dụ biểu mẫu không kiểm tra định dạng), để sửa xong thì ai làm cũng không lặp lại lỗi.
  - Mức sự cố tính theo hậu quả nặng nhất, không theo số dòng lỗi. Mã tài xế sai dạng chỉ có vài dòng nhưng làm tài xế bị trả thiếu tiền, nên vẫn là mức 1. Ranh giới tôi dùng là tổng tiền có sai không: sai thì mức 1; tổng vẫn đúng, chỉ lệch cách chia hoặc thời điểm thì mức 2.
  - Cách ly không phải lúc nào cũng an toàn. Với kênh ngoài danh mục (R09), tách dòng ra lại làm tổng doanh thu thiếu tiền, nên cảnh báo mới đúng. Chỉ cách ly khi tách dòng lỗi ra làm phần còn lại đúng hơn.
  - Kiểm tra kiểu dữ liệu là chưa đủ. Khi `so_tien` đổi từ 74000 thành 74, kiểu vẫn là INTEGER nên dbt contract không bắt được; phải có cam kết đơn vị trong hợp đồng và quy tắc so chéo như R07. Lineage cấp cột giúp tôi thấy lỗi này chỉ làm sai `doanh_thu_vnd`, nhờ đó báo đúng người, không báo thừa.
  - Dùng AI làm trợ lý thì AI nháp, người chốt. Tôi phải tự kiểm lại đề xuất của AI: AI xếp R06 (mã tài xế sai dạng) ở mức 3 (mức dành cho lỗi lẻ tẻ, ít dòng), nhưng tôi nâng lên mức 1 vì mã sai thì chuyến không nối được với hồ sơ tài xế, tài xế bị trả thiếu tiền, giống hậu quả của R05.

Fork của bài lab hiển thị công khai. Dùng tên GitHub và để trống hai cột họ tên, MSSV trong bản đẩy lên fork. Nếu lớp cần các thông tin này, điền vào bản riêng và gửi qua kênh do giảng viên chỉ định.
