# Mức trưởng thành governance của CaseCo · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> Chép điểm nhóm đã chấm ở Ngày 2 rồi cập nhật dòng **Chất lượng dữ liệu** theo [handout 10](../../docs/handouts/10-lineage-va-quy-tac-sql.md). Điểm 1–5. Mọi điểm từ 2 trở lên phải có bằng chứng là **đường dẫn tới một file trong repo** ("cho tôi xem"). Ngày 4 kiểm bằng chứng của dòng Chất lượng dữ liệu trong repo này (mốc --ngay-5); các dòng khác ghi đường dẫn ở repo Ngày 2 hoặc Ngày 3.

- 5 dòng chép từ bảng tự chấm repo Ngày 3 (Vai trò, Cơ quan, Chính sách, Bảo vệ dữ liệu cá nhân chấm ngày 2026-12-01 ở Ngày 2; Metadata và glossary chấm lại ngày 2026-12-02 ở Ngày 3), đường dẫn là của repo ngày đó.
- Dòng Chất lượng dữ liệu chấm lại ngày 2026-12-03 theo handout 10: từ 1 lên 3, bằng chứng trong repo này.

| Chiều | Điểm (1–5) | Bằng chứng (đường dẫn file) | Bước tiếp theo |
|---|---|---|---|
| Vai trò | 2 | Repo Ngày 2: `TEAM.md`, `ngay-02/lab-hoi-dong.md` (owner, steward, custodian dữ liệu chuyến đi + RACI). Hôm nay có thêm vai cho 11 bảng trong catalog nhưng chưa ban hành chung | Lập danh mục vai cho từng bảng (lấy catalog làm gốc), có người thay thế, trình ban hành |
| Cơ quan và quyết định | 2 | Repo Ngày 2: `ngay-02/lab-hoi-dong.md`, `capstone/quyet-dinh/0002-sms-khuyen-mai-theo-tuyen.md`, `capstone/quyet-dinh/0003-chia-se-doi-tac-bao-hiem.md` | Viết quy chế thẩm quyền và leo thang; ghi quyết định sửa bước 03 (đơn vị tiền HK02) vào quyet-dinh |
| Chính sách và tiêu chuẩn | 1 | Repo Ngày 2: `capstone/chinh-sach/README.md` mới là hướng dẫn, chưa có chính sách nhóm viết | Viết 1 chính sách dùng dữ liệu + 1 tiêu chuẩn đo được, trình duyệt |
| Metadata và glossary | 4 | Repo Ngày 3: `capstone/catalog/README.md`, `capstone/thuat-ngu.md`, `capstone/catalog/lineage-doanh-thu-theo-kenh.md`, `capstone/catalog/lineage-tu-dong.md`, `capstone/catalog/golden-record-tai-xe.md`, `capstone/catalog/hop-dong-chuyen-di.md`, `capstone/van-hanh/charter-v0.md` | Cho steward từng khối duyệt lại 11 mô tả; muốn lên 5 thì phải đo việc dùng catalog và kiểm hợp đồng tự động |
| Chất lượng dữ liệu | 3 | `capstone/chat-luong/dq_rules.sql`, `capstone/chat-luong/sla.csv` | Ghi sự cố đầu tiên vào `ngay-04/nhat-ky-su-co.md` ở Lab 4 với nguyên nhân gốc nằm ở quy trình, rồi kiểm tra nhật ký sự cố, `lineage-cot.md` và `hop-dong-chat-luong.md` khớp nhau để lên mức 4 |
| Bảo vệ dữ liệu cá nhân | 2 | Repo Ngày 2: `TEAM.md` (có DPO), `ngay-02/lab-hoi-dong.md`, `capstone/quyet-dinh/0002-sms-khuyen-mai-theo-tuyen.md`, `capstone/quyet-dinh/0003-chia-se-doi-tac-bao-hiem.md` | Ngày 6 nhờ DPO rà cột dữ liệu cá nhân trong catalog |

Chiều nhóm muốn nâng trước khi hết khóa, và vì sao: Chất lượng dữ liệu, từ 3 lên 4, vì Chất lượng dữ liệu đã có đủ lineage và hợp đồng, chỉ còn thiếu nhật ký sự cố sẽ làm ở Lab 4, nên nhóm chắc chắn có bằng chứng để lên 4; hơn nữa lỗi như so_tien ghi theo nghìn đồng làm sai thẳng doanh thu theo kênh, nên đây là rủi ro tiền bạc cần ưu tiên trước.
