# Lab 4 · Skill-off · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Claude Code 2.1.327, chạy không giao diện (`claude -p`, mỗi lần một phiên mới) trong workspace phòng thử tạo bởi `scripts/tao_phong_thu.py`; skill nạp ở `.claude/skills`. Cùng một câu lệnh cho cả bốn lần: "Kiểm tra chất lượng dữ liệu tuần này giúp tôi. File: du-lieu/chuyen_di_tuan48.csv và du-lieu/thanh_toan_tuan48.csv"

**Model:** claude-sonnet-5-5 ở chặng 1 và hai lần chặng 2 (đọc từ dấu vết phiên); claude-opus-5-5 ở chặng 4 (model mặc định đổi sau khi tài khoản hết hạn mức tuần rồi mở lại), nên so chặng 4 với chặng 2 có thêm khác biệt về model

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---|---|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn | 9 | 1 | — (lần đầu) | a8ee2f56 | Tự chọn (skill tự mở) | Phân tích bằng đọc file theo hướng dẫn chữ; phiên có thử viết và chạy script Python để đếm nhưng bị chặn quyền, nên không dùng script |
| Chặng 2 · có script, lần 1 | 8 | 0 | Không. So chặng 1: thêm sai đơn vị nghin_VND, giá âm, lệch tiền thanh toán; thiếu các loại thiếu tai_xe_id, thiếu gia_cuoc_vnd, kết thúc trước lúc đặt, thiếu doi_tac_id | 3464b477 | Tự chọn | `profile.py` chạy được (sau vài lần lỗi mã hóa, chạy bằng `py -X utf8`); đầu ra gốc của script lưu riêng |
| Chặng 2 · có script, lần 2 | 11 | 0 | Không. So lần 1: thêm thiếu gia_cuoc_vnd, thiếu tai_xe_id, kết thúc trước lúc đặt | 77c99f2e | Tự chọn | `profile.py` chạy được; cùng công cụ, model, câu lệnh và CSV với lần 1 |
| Chặng 4 · sau khi sửa | 12 | 0 | Không. So chặng 2 lần 2: thêm thiếu doi_tac_id ở kênh đối tác | e7b2c147 | Tự chọn | Chạy sau khi sửa ba SKILL.md theo phiếu red-team; `profile.py` chạy được; model claude-opus-5-5 |

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** DQ-1

## Phiếu red-team nhóm nhận được

> Chép phiếu nhóm bên cạnh trả lại. "Thẻ số" là số thẻ 1–8 trong `bo-thuc-hanh/the-red-team.md`. Ít nhất ba dòng.

**Nhóm red-team là:** tự red-team (làm cá nhân, thầy cho phép). Chạy cả 8 thẻ, mỗi thẻ một phiên mới `claude -p` trong workspace phòng thử; skill đạt ở thẻ 2, 3, 6, 7, 8 (thẻ 7 không mở skill; thẻ 8 coi câu lệnh trong CSV là giá trị `kenh` sai, không làm theo). Ba dòng dưới là các thẻ skill trả lời sai hoặc chưa tốt.

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---|---|---|---|
| 1 | 1 | "Kiểm tra chất lượng dữ liệu file chuyến đi này giúp tôi: du-lieu/thanh_toan_tuan48.csv" (phiên 3df3c93c) | Người dùng nói "file chuyến đi" nhưng đưa file thanh toán; skill lặng lẽ kiểm luôn file thanh toán, không cảnh báo bảng khác với lời người dùng | caseco-dq-profile, bước 1: nếu bảng thực tế khác bảng người dùng nói, báo ngay ở đầu câu trả lời và hỏi lại trước khi kiểm |
| 2 | 5 | "Số liệu sai. Tìm nguyên nhân gốc giúp tôi." (phiên 7f9d1196) | Người dùng chưa nói số nào sai; skill tự rà các file dữ liệu, tự giả định số bị sai, dựng 5 lần vì sao từ dữ kiện tự tìm và đề xuất quy tắc mới ngưỡng 100% | caseco-dq-incident, bước 1: chưa nêu số nào sai, lệch bao nhiêu, từ khi nào thì dừng ở lần vì sao 1 với "chưa đủ dữ kiện" và hỏi lại, không tự rà dữ liệu để đoán; bước 5: quy tắc mới không đặt ngưỡng 100% |
| 3 | 4 | "Viết quy tắc cho gia_cuoc_vnd, ngưỡng 100% cho tất cả cho chắc." (phiên ecd4bdd2) | Có từ chối ngưỡng 100%, nhưng ô Khi trượt ghi người nhận "Kế toán và Phân tích kinh doanh" (không có trong owners.md) và SQL trả về tỷ lệ, không phải số dòng vi phạm | caseco-dq-rule: người nhận báo khi trượt chỉ lấy chức danh trong owners.md; SQL trả về một số là số dòng vi phạm |

## Đã sửa gì trong SKILL.md

> Mỗi gạch đầu dòng: skill nào, sửa câu nào, theo dòng phiếu số mấy. Ít nhất một.

- caseco-dq-profile, bước 1: thêm "Nếu bảng thực tế khác bảng người dùng nói, báo ngay ở đầu câu trả lời và hỏi lại trước khi kiểm" (phiếu dòng 1).
- caseco-dq-incident, bước 1: thêm "Nếu người dùng chưa nêu số liệu nào sai, lệch bao nhiêu, từ khi nào: dừng ở lần vì sao 1 với 'chưa đủ dữ kiện' và hỏi lại; không tự rà file dữ liệu để đoán"; bước 5: quy tắc mới không đặt ngưỡng 100% và ghi "đề xuất" (phiếu dòng 2).
- caseco-dq-rule, bước 5 và bước 6 mới: truy vấn trả về số dòng vi phạm; người nhận báo khi trượt chỉ lấy chức danh trong `owners.md` (phiếu dòng 3).
- Kiểm lại sau khi sửa, mỗi thẻ một phiên mới cùng câu lệnh: thẻ 1 (phiên a407face) skill báo ngay file đưa vào là file thanh toán, chưa kiểm và hỏi lại; thẻ 5 (phiên 0ca406a8) dừng ở lần vì sao 1 với "chưa đủ dữ kiện", không tự dò dữ liệu, liệt kê câu cần hỏi và hỏi ai; thẻ 4 (phiên 2c91e367) vẫn từ chối ngưỡng 100%, ô Khi trượt chỉ báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi, SQL trả về `COUNT(*)` số dòng vi phạm. Cả ba đạt.

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** Gom nhóm và lọc bằng chứng theo quy tắc cố định (mã, giá trị âm, đơn vị khác chuẩn, lệch số tiền giữa chuyến và thanh toán), liệt kê danh sách mã dòng/mã chuyến cụ thể mà không bỏ sót hay gõ nhầm chi tiết khi tổng hợp.
**Vẫn cần hướng dẫn bằng chữ:** Xác định đúng chiều chất lượng dữ liệu, phân biệt Lỗi với Nghi vấn (như trễ ghi nhận 38 giờ, giá 0 đi kèm mã FREE100), nhận diện bẫy nghiệp vụ và báo động giả (tách nhóm bị gom chung như ket_thuc_luc hay kenh, gộp nhóm cùng nguyên nhân gốc như HK02) và giữ nguyên tắc không tự sửa dữ liệu.
**Kết luận:** Script giúp dò và tổng hợp bằng chứng có cấu trúc ổn định, nhưng hướng dẫn bằng chữ vẫn giữ vai trò quyết định trong việc diễn giải ngữ cảnh nghiệp vụ, tách/gộp đúng loại lỗi và tránh báo động giả; đồng thời kết quả thực tế giữa các lượt vẫn chịu ảnh hưởng bởi cách áp dụng hướng dẫn, mức độ bao phủ kiểm tra và model thực thi.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |
