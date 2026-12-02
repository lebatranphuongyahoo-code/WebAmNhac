# AGENTS.md — luật bắt buộc cho mọi AI worker (Codex đọc file này tự động)

Dự án: **WebAmNhac** — website giới thiệu âm nhạc, JSP-Servlet MVC, bài tập nhóm môn Công nghệ web (ĐH Bách khoa Đà Nẵng).
Đọc thêm: `KEHOACH.md` (chia việc), `README.md`, `database/webamnhac.sql` (lược đồ CSDL — **không sửa**).

## 1. Công nghệ cố định
Java 17 (release 17), Maven WAR, **Tomcat 10.1 ⇒ `jakarta.servlet.*`** (CẤM `javax.servlet`), JSP + JSTL (`uri="jakarta.tags.core"`, `jakarta.tags.functions`), MySQL (JDBC thuần, KHÔNG framework, KHÔNG thêm dependency vào `pom.xml`). Không JavaScript framework; JS thuần tối thiểu.

## 2. Kiến trúc MVC — thầy chấm đúng các điều này
1. Chuỗi gọi một chiều: `JSP ← Servlet → BO → DAO → DB`.
2. **Chỉ lớp trong `model/dao` được dùng `java.sql.*` và `DBConnect`.** Servlet/BO/JSP tuyệt đối không.
3. DAO: luôn `try-with-resources` + **`PreparedStatement`** (không nối chuỗi SQL với dữ liệu người dùng).
4. BO chứa nghiệp vụ/kiểm tra hợp lệ (trống, độ dài, trùng, định dạng số…). Servlet chỉ: đọc tham số → gọi BO → đặt attribute → forward JSP / redirect.
5. Bean (`model/bean`): thuộc tính `private` + get/set, không logic DB.
6. **Mọi JSP nằm trong `WEB-INF/views/`** và chỉ được mở qua Servlet (`req.getRequestDispatcher("/WEB-INF/views/...").forward`).
7. JSP chỉ dùng JSTL/EL; **CẤM scriptlet `<% %>`** ngoại trừ dòng khai báo `pageTitle`/`extraCss` ở đầu file (xem mẫu `home.jsp`). In dữ liệu người dùng bằng `<c:out value="..."/>` hoặc `fn:escapeXml` (chống XSS).
8. Phân quyền do `filter/AuthFilter` lo: URL `/user/*` cần đăng nhập, `/admin/*` cần admin. **Không** tự viết kiểm tra quyền trong servlet (chỉ lấy user hiện tại bằng `SessionUtils.getUser(req)`). Thao tác ghi/xóa dùng **POST**, sau khi xong **redirect** (PRG). Có thông báo thành công/lỗi qua session flash hoặc tham số `?msg=`.
9. Tiếng Việt có dấu trong giao diện; comment code ngắn bằng tiếng Việt không dấu hoặc có dấu đều được, nhưng phải nhất quán UTF-8.
10. Quy ước tên: `XxxServlet`, `XxxDAO`, `XxxBO`. Servlet dùng `@WebServlet(urlPatterns = {...})`.

## 3. File DÙNG CHUNG — chỉ ĐỌC, không sửa (trừ khi được nói rõ)
`pom.xml`, `database/webamnhac.sql`, `filter/*`, `model/utils/*` (DBConnect, SessionUtils, PasswordUtils), `model/bean/*` đã có (`User, BaiHat, NgheSi, Album, TheLoai`), `model/dao/LookupDAO`, `model/bo/LookupBO`, `common/header.jspf`, `common/footer.jspf`, `admin/_nav.jspf`, `assets/css/style.css`, `AGENTS.md`, `KEHOACH.md`, `README.md`.
Cần CSS riêng? Tạo file `assets/css/<tenban>.css` và khai báo `<% request.setAttribute("extraCss","<tenban>.css"); %>` trước khi include header. **Không sửa `style.css`.** (Ngoại lệ: worker TV3 được sửa `style.css` và `HomeServlet`/`home.jsp`.)
Cần thêm bean/cột mới? Tạo bean MỚI của riêng bạn; không sửa bean chung, không sửa SQL.

## 4. Hợp đồng URL (mọi worker phải tuân đúng để link giữa các phần khớp)
| URL | Phương thức | Ai làm | Ghi chú |
|---|---|---|---|
| `/home` | GET | TV3 | trang chủ |
| `/nghesi`, `/nghesi/detail?id=` | GET | TV3 | danh sách / chi tiết nghệ sĩ (kèm bài hát + album) |
| `/baihat?page=&theloai=` | GET | TV2 | danh sách + phân trang (10/trang) + lọc thể loại |
| `/baihat/detail?id=` | GET | TV2 | chi tiết, +1 lượt nghe, nhúng YouTube (`link_nghe` là link embed), form yêu thích |
| `/search?q=` | GET | TV2 | tìm bài hát (tên/nghệ sĩ/thể loại) và nghệ sĩ (tên) |
| `/login`, `/register` | GET+POST | TV1 | |
| `/logout` | GET | TV1 | |
| `/user/profile` | GET+POST | TV1 | xem/sửa họ tên, email, đổi mật khẩu |
| `/user/favorites` | GET | TV1 | danh sách yêu thích của tôi |
| `/user/favorite/toggle` | POST (`baihatId`) | TV1 | thêm/bỏ yêu thích rồi redirect về trang trước (Referer) hoặc `/baihat/detail?id=` |
| `/admin/users` (+`/admin/users/role` POST, `/admin/users/delete` POST) | | TV1 | đổi quyền, xóa user; **không cho admin tự xóa/tự hạ quyền chính mình** |
| `/admin/baihat`, `/admin/baihat/form?id=`, `/admin/baihat/save` POST, `/admin/baihat/delete` POST | | TV2 | CRUD bài hát (form dùng `LookupBO` đổ dropdown nghệ sĩ/album/thể loại) |
| `/admin/dashboard` | GET | TV3 | số liệu tổng quan + top lượt nghe |
| `/admin/nghesi`, `/admin/nghesi/form?id=`, `/admin/nghesi/save`, `/admin/nghesi/delete` | | TV3 | CRUD nghệ sĩ |
| `/admin/album`, `/admin/album/form`, `/admin/album/save`, `/admin/album/delete` | | TV3 | CRUD album |
| `/admin/theloai`, `/admin/theloai/form`, `/admin/theloai/save`, `/admin/theloai/delete` | | TV3 | CRUD thể loại |

Khi xóa bản ghi đang bị bảng khác tham chiếu (FK), bắt `SQLIntegrityConstraintViolationException`/`SQLException` ở **BO**, trả thông báo tiếng Việt dễ hiểu ("Không xóa được vì còn bài hát thuộc nghệ sĩ này") — không để lộ stack trace ra trang.

## 5. Cách build/kiểm tra (làm trước khi báo xong)
```
export JAVA_HOME="C:/Program Files/Java/jdk-21"
"C:/apache-maven-3.9.15/bin/mvn.cmd" -q -B -o clean package
```
(Gọi `mvn.cmd`, KHÔNG gọi `mvn`.) Phải **0 lỗi biên dịch**. Không cần chạy Tomcat/MySQL — nhóm trưởng sẽ test tích hợp. Nhưng hãy tự soát: mọi đường dẫn forward có file JSP tồn tại, mọi `${...}` trong JSP trỏ đúng thuộc tính bean.

## 6. Quy trình git trong worktree của bạn
Chỉ làm việc trong thư mục worktree được giao. Khi xong: `git add -A && git commit -m "<mô tả>"` (commit trên nhánh của bạn, **không** merge, **không** đổi nhánh, **không** đụng thư mục khác).
Chỉ tạo/sửa file thuộc phần của mình (xem prompt giao việc). Đừng tạo file `.md` mới, đừng sửa lại cấu trúc dự án.
