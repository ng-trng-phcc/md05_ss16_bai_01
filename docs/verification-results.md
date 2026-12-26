# Kết quả kiểm tra

| Kiểm tra | Kỳ vọng | Thực tế | Kết quả |
|---|---|---|---|
| Logging chung đã bỏ | Có | Không có khối logging | PASS |
| Dev root | DEBUG | DEBUG | PASS |
| Prod root | INFO | INFO | PASS |
| Prod com.example | INFO | INFO | PASS |
| Dev DEBUG | Có | Hai probe DEBUG | PASS |
| Prod DEBUG | Không | Không event DEBUG | PASS |
| Prod TRACE | Không | Không event TRACE | PASS |
| Prod INFO | Có | Hai probe INFO | PASS |
| Prod WARN | Có | Hai probe WARN | PASS |
| Prod ERROR | Có | Hai probe ERROR cố ý | PASS |
| Chạy prod | Thành công | Exit 0 | PASS |

Chi tiết kiểm tra tự động: [verification-summary.txt](evidence/verification-summary.txt). Đây không phải xác nhận các yêu cầu screenshot hoặc xuất bản GitHub.

## SHA-256 ảnh bằng chứng

- `364a485e2a4f722cca22962a6df8319e4bffc079ff3094d7c10ea562a9d60850` — `01_original_logging_configuration.png`
- `8eb86810501cd00a5cf4f2af0ae818122c8ba2816fbfba8fe0492f0901e8a9da` — `02_shared_application_configuration.png`
- `503f2cb048d27ccfec9a5e4635e5faed8bc1aaa4f00c95559bd97291fc377931` — `03_application_dev_configuration.png`
- `4cb144af56376c715141c248b098bc1116c7cc446535d4501c1cd48b122b1a29` — `04_application_prod_configuration.png`
- `11fe36b70fa222d9097cce35b106a7fc023c162a125fafd90c3afee80ea37b6d` — `05_dev_profile_debug_logs.png`
- `a675584eed2653cdf9de60b8182f3432e9dcb5da62339a85a131a02999668a25` — `06_prod_profile_info_logs.png`
- `3c182b3ef6026a0df3ded8186aafcc84dd262c34f2ee9b00bd5770285db35a09` — `07_effective_logger_levels.png`
- `decc76da9c6d2e2246244d3ccf79431b1be91bc19989da1711660cf812ebe47b` — `08_log_level_comparison.png`
- `be049dcc9f9d609353b725870de4cf80a172a940f861a699452a2d0eb1a7398e` — `09_log_profile_verification_passed.png`

Script xác minh được chạy lại thành công; các log có số đo cũ được lưu lại nguyên vẹn. Ảnh được chụp từ cửa sổ Vim/Kitty trên output Hyprland tạm, giới hạn theo hình học cửa sổ; output tạm đã được gỡ.
