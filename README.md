# Session 16 — Logging theo Spring Profiles

Bài tập phân tách mức log giữa dev và prod. Đây là fixture Spring Boot mới, độc lập, không dùng web hay database; không sao chép hoặc sửa ứng dụng SS13. Cấu hình gốc đặt root DEBUG và com.example TRACE trong cấu hình chung, có thể làm tăng lượng log và chi phí; tình huống 10 GB/ngày trong đề không phải số đo fixture.

Cấu hình gốc:
```yaml
logging:
  level:
    root: DEBUG
    com.example: TRACE
```

Cấu hình chung:
```yaml
spring:
  application:
    name: logging-profile-demo
  main:
    web-application-type: none
```

Dev:
```yaml
logging:
  level:
    root: DEBUG
```
Prod:
```yaml
logging:
  level:
    root: INFO
    com.example: INFO
```

`application-{profile}.yml` được nạp khi profile được chọn, có thể ghi đè cấu hình chung. Cấu hình môi trường, JVM hoặc dòng lệnh có thể ghi đè tiếp. Thứ tự mức: TRACE < DEBUG < INFO < WARN < ERROR. Logger con không có mức riêng kế thừa mức từ tổ tiên; một logger con có mức riêng có thể khác root.

```bash
mvn clean package
java -jar target/logging-profile-demo.jar --spring.profiles.active=dev
java -jar target/logging-profile-demo.jar --spring.profiles.active=prod
scripts/verify-log-profiles.sh
```

Cũng có thể dùng `SPRING_PROFILES_ACTIVE=prod` hoặc `-Dspring.profiles.active=prod` trước `-jar`. Không có profile được kích hoạt mặc định trong project. Cấu hình prod cho root và com.example ghi INFO trở lên, chặn DEBUG và TRACE trong lần chạy xác minh. Dev thực tế: cả hai probe có DEBUG, INFO, WARN, ERROR; root/com.example đều DEBUG. Prod thực tế: cả hai probe có INFO, WARN, ERROR, không DEBUG/TRACE; root/com.example đều INFO. ERROR là thông điệp thử nghiệm có chủ ý.

| Sự kiện / kích thước | Gốc | Dev | Prod |
|---|---:|---:|---:|
| TRACE / DEBUG / INFO / WARN / ERROR | 1 / 83 / 6 / 2 / 2 | 0 / 83 / 6 / 2 / 2 | 0 / 0 / 6 / 2 / 2 |
| Byte console | 59475 | 59395 | 2140 |

Mức INFO không bảo đảm tránh đầy đĩa. Xem [báo cáo](docs/logging-configuration-report.md), [nghiên cứu](docs/research-notes.md), [so sánh](docs/log-comparison.md), [kết quả](docs/verification-results.md) và các log nguyên gốc trong [evidence](docs/evidence/).

## Ảnh bằng chứng

Các ảnh chụp từ tệp cấu hình thực tế và log gốc; ảnh dev hiển thị trích đoạn có ghi nhãn, ảnh prod hiển thị toàn bộ console. Mức ERROR là probe có chủ ý.

![01_original_logging_configuration](homework/session_16/exercise_01/01_original_logging_configuration.png)

![02_shared_application_configuration](homework/session_16/exercise_01/02_shared_application_configuration.png)

![03_application_dev_configuration](homework/session_16/exercise_01/03_application_dev_configuration.png)

![04_application_prod_configuration](homework/session_16/exercise_01/04_application_prod_configuration.png)

![05_dev_profile_debug_logs](homework/session_16/exercise_01/05_dev_profile_debug_logs.png)

![06_prod_profile_info_logs](homework/session_16/exercise_01/06_prod_profile_info_logs.png)

![07_effective_logger_levels](homework/session_16/exercise_01/07_effective_logger_levels.png)

![08_log_level_comparison](homework/session_16/exercise_01/08_log_level_comparison.png)

![09_log_profile_verification_passed](homework/session_16/exercise_01/09_log_profile_verification_passed.png)

