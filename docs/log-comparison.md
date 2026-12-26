# So sánh log thực tế

Đếm trường mức độ ở đầu dòng sự kiện, không đếm từ xuất hiện trong nội dung. Các dòng tiếp theo của condition report không được tính là sự kiện riêng.

| Chỉ số | Gốc | Dev | Prod |
|---|---:|---:|---:|
| TRACE | 1 | 0 | 0 |
| DEBUG | 83 | 83 | 0 |
| INFO | 6 | 6 | 6 |
| WARN | 2 | 2 | 2 |
| ERROR | 2 | 2 | 2 |
| Tổng số dòng console | 867 | 866 | 20 |
| Byte | 59475 | 59395 | 2140 |
| root / com.example / verification.external | DEBUG / TRACE / DEBUG | DEBUG / DEBUG / DEBUG | INFO / INFO / INFO |

Prod giảm 96,40% số byte so với baseline và 96,40% so với dev trong lần chạy nhỏ này; không ngoại suy cho hệ thống thực tế. Baseline có PROFILE_PROBE TRACE và DEBUG, ROOT_PROBE DEBUG, không có ROOT_PROBE TRACE. Dev có DEBUG cho cả hai probe và không có TRACE; prod có INFO/WARN/ERROR cho cả hai, không có DEBUG/TRACE. Các log là output gốc không lọc; ERROR chỉ là ví dụ có chủ ý.
