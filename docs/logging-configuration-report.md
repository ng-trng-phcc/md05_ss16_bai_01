# Báo cáo cấu hình logging

Ứng dụng giáo dục mới, không dùng cơ sở dữ liệu hay web, được tạo riêng cho bài tập. Không sao chép hoặc thay đổi nguồn SS13. Java 21, Spring Boot 3.5.16, Logback 1.5.34, Maven 3.10.1.

Cấu hình gốc trong [legacy/application.yml](legacy/application.yml) đặt root DEBUG và com.example TRACE trong cấu hình chung, áp dụng mọi môi trường nếu không bị ghi đè. Điều này có thể tăng lượng log, chi phí lưu trữ/ingestion, CPU và I/O. Con số 10 GB/ngày chỉ là tình huống đề bài, không phải đo đạc ở đây.

Cấu hình chung chỉ giữ tên ứng dụng và chế độ non-web, không gán profile mặc định. Dev đặt `root: DEBUG`; prod đặt `root: INFO` và `com.example: INFO`. Xem các tệp YAML trong `src/main/resources`. Khi chọn prod, hai logger cấu hình ghi INFO trở lên, DEBUG và TRACE bị chặn trong lần chạy này.

Thứ tự `TRACE < DEBUG < INFO < WARN < ERROR`: TRACE là chi tiết sâu; DEBUG hỗ trợ chẩn đoán; INFO mô tả hoạt động bình thường; WARN cảnh báo; ERROR là lỗi nghiêm trọng. Probe ERROR cố ý, không phải lỗi ứng dụng. Logger con kế thừa mức từ tổ tiên nếu không có mức riêng; root INFO không ngăn một logger con có mức DEBUG riêng. Appender, filter và cấu hình bên ngoài có thể ảnh hưởng output.

Profile được chọn bằng `java -jar target/logging-profile-demo.jar --spring.profiles.active=prod`, `SPRING_PROFILES_ACTIVE=prod java -jar target/logging-profile-demo.jar`, hoặc `java -Dspring.profiles.active=prod -jar target/logging-profile-demo.jar`. Thay prod bằng dev để chạy dev. Tạo file profile không tự kích hoạt nó. Cấu hình ngoài có độ ưu tiên cao hơn có thể ghi đè YAML.

Chạy thực tế: dev có root/com.example/verification.external DEBUG, cả hai probe có DEBUG/INFO/WARN/ERROR, không TRACE. Prod có cả ba mức INFO, cả hai probe có INFO/WARN/ERROR, không DEBUG/TRACE. Output gốc và so sánh nằm trong `evidence/` và [log-comparison.md](log-comparison.md).

Giảm mức log không đảm bảo tránh đầy đĩa. Rotation, giới hạn kích thước, retention, structured logging, tập trung log, redaction, giám sát đĩa và cảnh báo là các biện pháp bổ sung ngoài phạm vi bài tập.
