# Phiếu săn lỗi · 10 dòng · Chu trình 1 · Nhóm 2A202603506-TranVanTai (làm cá nhân)

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | — | — |
| 2 | CX1002 | Lỗi | Đầy đủ | `gia_cuoc_vnd` trống, `trang_thai` = `hoan_thanh` | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh` = `Doi tac`, không thuộc miền cho phép (miền ở các dòng khác: `ung_dung`, `doi_tac`, `doanh_nghiep`) | Tài chính |
| 4 | CX1004 | Lỗi | Nhất quán | `dat_luc` = `2026-11-22 08:20`, `ket_thuc_luc` = `2026-11-22 08:05` (kết thúc sớm hơn lúc đặt 15 phút) | Data Science |
| 5 | CX1005 | Nghi vấn | Kịp thời | `ket_thuc_luc` = `2026-11-22 09:01`, `ghi_nhan_luc` = `2026-11-25 10:15` (trễ khoảng 3 ngày 1 giờ 14 phút) | Data Science |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id` = `CX1005` trùng với dòng 5 | Data Science |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd` = `47` cho chuyến 22 phút (`08:30` → `08:52`) | Tài chính |
| 8 | CX1008 | Lỗi | Hợp lệ | `tai_xe_id` = `TX0023-B`, không theo khuôn `TX` + 4 chữ số như các dòng khác | Tài chính |
| 9 | CX1009 | Lỗi | Nhất quán | `ket_thuc_luc` = `2026-12-22 09:05`, `ghi_nhan_luc` = `2026-11-22 09:06` (ket_thuc_luc muộn hơn ghi_nhan_luc khoảng 1 tháng) | Data Science |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd` = `-45000` (giá cước âm) | Tài chính |

**Cặp chấm chéo là:** không có, làm cá nhân (thầy cho phép ghi như vậy)
**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:** không áp dụng vì làm cá nhân, không có cặp chấm chéo (thầy cho phép)
