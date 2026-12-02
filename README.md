# WebAmNhac — Website giới thiệu âm nhạc (JSP-Servlet, MVC)

## Chạy dự án lần đầu (5 bước)
Clone repo bằng **GitHub Desktop** hoặc `git clone` rồi mở thư mục chứa `pom.xml`. Cần **JDK 17 trở lên**, **Maven**, **Tomcat 10.1** và **MySQL/MariaDB** (có thể dùng XAMPP).

1. **Bật MySQL/MariaDB** trong XAMPP Control Panel. Nếu dùng phpMyAdmin, bật thêm Apache. Kiểm tra cổng MySQL trong XAMPP: máy Minh dùng **3307**, máy khác có thể dùng **3306**.
2. **Nạp dữ liệu mẫu:** trong phpMyAdmin, vào *Import* và chọn `database/webamnhac.sql`. **Script xóa và tạo lại toàn bộ database `webamnhac`. Chỉ chạy trên DB thử khi không có dữ liệu cần giữ.** Không cần import lại mỗi lần chạy.
3. **Cấu hình DB:** mặc định dự án kết nối `localhost:3307` bằng `root` với mật khẩu trống. Nếu thông số máy bạn khác, copy `src/main/resources/db.local.properties.example` thành `src/main/resources/db.local.properties`, rồi chỉnh `db.url`, `db.user`, `db.password`. File mẫu dùng cổng **3306**. Git bỏ qua file riêng này, nhưng WAR bạn build vẫn chứa nó; không chia sẻ WAR có mật khẩu thật.
4. **Build:** từ thư mục chứa `pom.xml`, chạy `mvn clean package` (hoặc chạy Maven goal `clean package` trong IDE). Lần đầu Maven cần mạng để tải thư viện. Kết quả nằm ở `target/WebAmNhac.war`.
5. **Chạy:** chép `WebAmNhac.war` vào `webapps/` của Tomcat 10.1, khởi động Tomcat, rồi mở `http://localhost:8080/WebAmNhac/home`. Mở thêm `http://localhost:8080/WebAmNhac/baihat` và kiểm tra có bài hát mẫu để xác nhận web đọc được DB. Nếu Tomcat dùng cổng khác, thay `8080` bằng cổng đó.

## Kiểm tra nhanh sau khi cài

- **Guest:** mở trang chủ, danh sách và chi tiết bài hát, danh sách và chi tiết nghệ sĩ; thử tìm bài hát hoặc nghệ sĩ. Mở `/WebAmNhac/user/favorites` khi chưa đăng nhập phải được chuyển đến trang đăng nhập.
- **User:** đăng ký hoặc đăng nhập bằng tài khoản mẫu; thử sửa hồ sơ và thêm/bỏ yêu thích. Mở `/WebAmNhac/admin/dashboard` bằng tài khoản user phải nhận `403`.
- **Admin:** đăng nhập bằng tài khoản admin để vào dashboard; thử thêm, sửa và xóa bản ghi thử ở mục **Bài hát**, **Nghệ sĩ**, **Album** và **Thể loại**. Mục **Người dùng** cho phép quản lý tài khoản và phân quyền.

Dự án đã được kiểm tra các luồng trên với Tomcat 10.1 và XAMPP trên máy phát triển. Đây là bản demo môn học để nhóm chạy local, không phải bản triển khai Internet. Chỉ dùng tài khoản mẫu bên dưới cho dữ liệu thử.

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
