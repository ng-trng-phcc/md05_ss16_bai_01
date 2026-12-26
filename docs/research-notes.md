# Nghiên cứu

- [Spring Boot 3.5 logging](https://docs.spring.io/spring-boot/3.5/reference/features/logging.html): starter mặc định sử dụng Logback; `logging.level.<logger>` đặt mức cho logger.
- [Spring Boot 3.5 profiles](https://docs.spring.io/spring-boot/3.5/reference/features/profiles.html): profile tách cấu hình theo môi trường; `spring.profiles.active` chọn profile.
- [Spring Boot 3.5 external config](https://docs.spring.io/spring-boot/3.5/reference/features/external-config.html): `application-{profile}.yml` được nạp khi profile hoạt động và có thể ghi đè cấu hình chung; biến môi trường, system property và tham số dòng lệnh có thứ tự ưu tiên cao hơn config data.
- [Logback architecture](https://logback.qos.ch/manual/architecture.html): logger kế thừa mức hiệu lực từ tổ tiên gần nhất có mức rõ ràng, Logback classic triển khai SLF4J.
- [Logback configuration](https://logback.qos.ch/manual/configuration.html): cấu hình/appender/filter có thể ảnh hưởng kết quả.
- [SLF4J manual](https://www.slf4j.org/manual.html): SLF4J là facade, backend xử lý event.

Dòng startup xác nhận profile. Mức effective được đọc từ LoggerContext, không thay đổi mức. Mỗi event có trường severity riêng; console có thể chứa dòng tiếp nối và từ DEBUG trong nội dung, không nên đếm những từ đó như event.
