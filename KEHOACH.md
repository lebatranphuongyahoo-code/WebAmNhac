# KẾ HOẠCH CHIA VIỆC — Website giới thiệu âm nhạc (đề 11)

> Đọc theo thứ tự: **mục 1 (đề đòi gì) → mục 3 (việc của MÌNH) → mục 4 (quy tắc)**. Các mục còn lại để tra khi cần.

## 1. Đề đòi đúng 4 thứ
| # | Yêu cầu của đề | Hiểu đơn giản |
|---|---|---|
| 1 | JSP-Servlet theo **MVC** | Servlet = nhận/điều hướng, JSP = hiển thị, Model (Bean/DAO/BO) = dữ liệu + nghiệp vụ |
| 2 | CSDL bất kỳ | Dùng MySQL (đã có `database/webamnhac.sql`) |
| 3 | **Phân quyền** guest / user / admin | 3 mức quyền, chặn bằng `AuthFilter` |
| 4 | Các trang: **xem, chèn, sửa, xóa, tìm kiếm** | CRUD + search trên dữ liệu âm nhạc |

## 2. Ai được làm gì (ma trận quyền)
| Chức năng | Guest | User | Admin |
|---|:-:|:-:|:-:|
| Xem trang chủ, danh sách/chi tiết bài hát, nghệ sĩ | ✔ | ✔ | ✔ |
| Tìm kiếm bài hát / nghệ sĩ | ✔ | ✔ | ✔ |
| Đăng ký / đăng nhập | ✔ | – | – |
| Thêm/bỏ **yêu thích**, xem danh sách yêu thích, sửa hồ sơ | ✘ | ✔ | ✔ |
| **Thêm / Sửa / Xóa** bài hát, nghệ sĩ, album, thể loại | ✘ | ✘ | ✔ |
| Quản lý tài khoản (đổi quyền, xóa) + thống kê | ✘ | ✘ | ✔ |

## 3. Chia việc — theo CHỨC NĂNG (không chia theo tầng)
Năm ngoái chia theo tầng (A làm Model, B làm Controller…) ⇒ B phải **chờ** A xong mới chạy được. Chia theo chức năng thì **mỗi người tự làm trọn Bean → DAO → BO → Servlet → JSP** cho phần của mình, không ai chờ ai.

### TV1 — Tài khoản & Phân quyền
| Việc | File cần tạo |
|---|---|
| Đăng ký (kiểm tra trùng username/email, băm mật khẩu) | `UserDAO`, `UserBO`, `RegisterServlet`, `register.jsp` |
| Đăng nhập / đăng xuất | `LoginServlet`, `LogoutServlet`, `login.jsp` |
| Hồ sơ cá nhân + đổi mật khẩu | `ProfileServlet`, `user/profile.jsp` |
| **Yêu thích** (thêm/bỏ/xem) | bean `YeuThich`, `YeuThichDAO/BO`, `user/FavoriteServlet`, `user/favorites.jsp` |
| Admin: danh sách user, đổi quyền, xóa | `admin/UserAdminServlet`, `admin/users.jsp` |
**Nhìn thấy được:** đăng nhập bằng `admin/123456` vào được trang Quản trị; `user1/111111` bị chặn 403.

### TV2 — Bài hát (phần lõi của đề)
| Việc | File cần tạo |
|---|---|
| Danh sách bài hát + phân trang + lọc thể loại | bean `BaiHat`, `BaiHatDAO/BO`, `BaiHatServlet`, `baihat/list.jsp` |
| Chi tiết bài hát (lời, nhúng YouTube, +1 lượt nghe) | `BaiHatDetailServlet`, `baihat/detail.jsp` |
| **Tìm kiếm** (theo tên bài, nghệ sĩ, thể loại) | `SearchServlet`, `search.jsp` |
| Admin: **thêm / sửa / xóa** bài hát | `admin/BaiHatAdminServlet`, `admin/baihat-form.jsp` |
**Nhìn thấy được:** admin thêm 1 bài ⇒ guest tìm thấy ngay.

### TV3 — Nghệ sĩ · Album · Thể loại · Giao diện · Báo cáo
| Việc | File cần tạo |
|---|---|
| Nghệ sĩ: danh sách + chi tiết (kèm bài hát/album) + admin CRUD | beans `NgheSi`, `Album`, `NgheSiDAO/BO`, `NgheSiServlet`, `admin/NgheSiAdminServlet`, JSP |
| Album + Thể loại: admin CRUD | `AlbumDAO/BO`, `TheLoaiDAO/BO`, servlet + JSP admin |
| **Trang chủ** thật (bài mới, top lượt nghe, nghệ sĩ nổi bật) | thay `HomeServlet` bản test bằng `HomeBO` |
| **CSS/giao diện** chung + ảnh minh họa | `assets/css/style.css`, `assets/img/` |
| Admin dashboard (đếm bài/nghệ sĩ/user, top nghe nhiều) | `admin/DashboardServlet`, `admin/dashboard.jsp` |
**Nhìn thấy được:** trang chủ đẹp, dashboard có số liệu thật.

### Cả nhóm — Báo cáo (mỗi người viết phần của mình)
| Phần báo cáo (theo mẫu năm ngoái) | Người viết |
|---|---|
| Mở đầu, Chương 1 (tổng quan), 1.4 công nghệ | TV3 |
| 2.1 Use Case + 2.2 CSDL/ERD + 2.3 cấu trúc MVC | TV2 |
| 3.1 cài đặt/triển khai Tomcat, 3.2–3.3 chức năng, ảnh chụp màn hình | mỗi người chụp + mô tả phần mình |
| Kết luận, bảng "Công việc thành viên" | cả nhóm, chốt cuối |

## 4. Quy tắc để KHÔNG đạp chân nhau (thầy chấm đúng các điều này)
Lấy từ slide MVC của thầy:
1. **Chỉ DAO được nói chuyện với DB.** Servlet/BO/JSP không được gọi `DBConnect`.
2. **Chuỗi gọi một chiều:** `JSP ← Servlet → BO → DAO → DB`. DAO chỉ BO gọi; BO chỉ Servlet gọi.
3. **JSP không gọi DAO/BO, không truy cập trực tiếp** — mọi trang nằm trong `WEB-INF/views/`, đi qua Servlet.
4. **Nghiệp vụ (kiểm tra, tính toán) viết ở BO**, Servlet chỉ nhận – gọi BO – chuyển trang.
5. Mọi truy vấn dùng **PreparedStatement** (chống SQL injection).
6. Bean: thuộc tính `private` + get/set.
7. **Tomcat 10 ⇒ `import jakarta.servlet.*`** (không phải `javax`).

Quy ước đặt tên: Servlet `XxxServlet`, DAO `XxxDAO`, BO `XxxBO`, JSP chữ thường `baihat/list.jsp`. URL admin bắt đầu `/admin/`, URL cần đăng nhập bắt đầu `/user/` (AuthFilter tự chặn — không tự viết `if` kiểm tra quyền trong servlet).

## 5. Git (GitHub Desktop)
- Nhánh: `main` luôn chạy được. Mỗi người 1 nhánh: `tv1-taikhoan`, `tv2-baihat`, `tv3-nghesi`.
- **Không sửa file người khác** (xem cột "File cần tạo"). File dùng chung chỉ sửa khi báo nhóm: `DBConnect`, `AuthFilter`, `header.jspf`, `style.css`, `webamnhac.sql`.
- Muốn thêm cột/bảng ⇒ báo cả nhóm, sửa `webamnhac.sql`, mọi người import lại.
- Merge về `main` ít nhất mỗi cuối ngày/giai đoạn.

## 6. Lộ trình (đặt theo giai đoạn — gắn ngày thật khi biết hạn nộp)
| GĐ | Mục tiêu | Xong khi |
|---|---|---|
| 0 | Cả nhóm chạy được khung, hiểu MVC | Mở `/home` thấy "OK - đã nối được" |
| 1 | Mỗi người làm xong **xem + tìm kiếm** phần mình (Servlet→BO→DAO→JSP) | Guest xem được dữ liệu thật |
| 2 | **Thêm/Sửa/Xóa** (admin) + đăng nhập phân quyền | Admin CRUD được, user bị chặn |
| 3 | Gộp, chỉnh giao diện, kiểm thử chéo (ai test phần người khác) | Đi hết ma trận quyền ở mục 2 không lỗi |
| 4 | Báo cáo + chụp ảnh + đóng WAR, thử trên máy sạch | Nộp được |

## 7. Danh sách nghiệm thu (tick trước khi nộp)
- [ ] Guest xem + tìm kiếm được, vào `/admin/...` bị chuyển sang đăng nhập
- [ ] User đăng nhập, yêu thích được, vào `/admin/...` bị 403
- [ ] Admin thêm/sửa/xóa được bài hát, nghệ sĩ, album, thể loại, user
- [ ] Không có file nào ngoài DAO import `java.sql`/gọi `DBConnect`
- [ ] Tiếng Việt hiển thị đúng (trang + dữ liệu DB)
- [ ] Báo cáo có Use Case, ERD, cấu trúc MVC, ảnh giao diện, bảng đóng góp từng người
