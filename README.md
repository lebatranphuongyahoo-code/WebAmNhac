# WebAmNhac — Website giới thiệu âm nhạc (JSP-Servlet, MVC)

## Chạy dự án lần đầu (5 bước)
1. **Bật MySQL** trong XAMPP Control Panel. (Máy Minh: cổng **3307**. Máy khác thường là **3306**.)
2. **Nạp CSDL:** phpMyAdmin → tab *Import* → chọn `database/webamnhac.sql` → Go.
3. **Cấu hình DB (nếu máy bạn khác cổng/mật khẩu):** copy `src/main/resources/db.local.properties.example` → `db.local.properties`, sửa `db.url` / `db.password`. File này không bị commit.
4. **Build:** `mvn clean package` (cần JDK 17+, Maven; đặt `JAVA_HOME`).
5. **Deploy:** chép `target/WebAmNhac.war` vào `webapps/` của **Tomcat 10.1**, chạy Tomcat, mở `http://localhost:8080/WebAmNhac/home`. Thấy "OK - đã nối được" là xong.
   (IDE: Eclipse/IntelliJ/VS Code import là *Maven project*, add Tomcat 10.1.)

## Tài khoản test
| Vai trò | username | mật khẩu |
|---|---|---|
| admin | `admin` | `123456` |
| user | `user1` | `111111` |

## Cấu trúc
```
src/main/java
  controller/        Servlet (nhận request, gọi BO, forward JSP)   -> controller/admin/ cho trang quản trị
  model/bean/        Thực thể (private + get/set)
  model/dao/         Truy cập DB (DUY NHẤT nơi được gọi DBConnect)
  model/bo/          Nghiệp vụ (Servlet -> BO -> DAO)
  model/utils/       DBConnect, SessionUtils, PasswordUtils
  filter/            EncodingFilter (UTF-8), AuthFilter (guest/user/admin)
src/main/webapp
  WEB-INF/views/     Toàn bộ JSP (không truy cập trực tiếp được)
  assets/css, img/   CSS + ảnh
database/            webamnhac.sql
KEHOACH.md           Chia việc + quy tắc MVC  <-- ĐỌC TRƯỚC
```

## Lưu ý Tomcat 10
Dùng `jakarta.servlet.*`, KHÔNG dùng `javax.servlet.*`. JSTL: `<%@ taglib prefix="c" uri="jakarta.tags.core" %>`.
