package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.Album;
import model.bean.NgheSi;
import model.bean.TheLoai;
import model.bo.AlbumBO;
import model.bo.NgheSiBO;
import model.bo.TheLoaiBO;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/nghesi/*", "/admin/album/*", "/admin/theloai/*"})
public class CatalogAdminServlet extends HttpServlet {
    private static final String VIEW = "/WEB-INF/views/admin/catalog.jsp";
    private final NgheSiBO artists = new NgheSiBO();
    private final AlbumBO albums = new AlbumBO();
    private final TheLoaiBO genres = new TheLoaiBO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String catalog = initialize(req);
        String action = req.getPathInfo();
        try {
            if (action == null || "/".equals(action)) {
                req.setAttribute("items", switch (catalog) {
                    case "nghesi" -> artists.list();
                    case "album" -> albums.list();
                    default -> genres.list();
                });
                var session = req.getSession(false);
                if (session != null) {
                    String noticeKey = "catalogNotice." + catalog;
                    req.setAttribute("notice", session.getAttribute(noticeKey));
                    session.removeAttribute(noticeKey);
                    req.setAttribute("noticeError", session.getAttribute(noticeKey + ".error"));
                    session.removeAttribute(noticeKey + ".error");
                }
                req.getRequestDispatcher(VIEW).forward(req, res);
            } else if ("/form".equals(action)) {
                int id = parseId(req.getParameter("id"), true);
                Object entry = switch (catalog) {
                    case "nghesi" -> id == 0 ? new NgheSi() : artists.findById(id);
                    case "album" -> id == 0 ? new Album() : albums.findById(id);
                    default -> id == 0 ? new TheLoai() : genres.findById(id);
                };
                if (entry == null) res.sendError(404);
                else showForm(req, res, catalog, entry, List.of());
            } else res.sendError(404);
        } catch (NumberFormatException e) {
            res.sendError(400, "Mã không hợp lệ.");
        } catch (Exception e) {
            log("Could not load catalog", e);
            res.sendError(503, "Không tải được danh mục.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String catalog = initialize(req);
        String action = req.getPathInfo();
        try {
            if ("/delete".equals(action)) {
                int id = parseId(req.getParameter("id"), false);
                String error = switch (catalog) {
                    case "nghesi" -> artists.findById(id) == null ? "Không tìm thấy nghệ sĩ." : artists.delete(id);
                    case "album" -> albums.findById(id) == null ? "Không tìm thấy album." : albums.delete(id);
                    default -> genres.findById(id) == null ? "Không tìm thấy thể loại." : genres.delete(id);
                };
                back(req, res, catalog, error == null ? "Đã xóa mục." : error, error != null);
            } else if ("/save".equals(action)) {
                int id = parseId(req.getParameter("id"), true);
                switch (catalog) {
                    case "nghesi" -> {
                        NgheSi n = id == 0 ? new NgheSi() : artists.findById(id);
                        if (n == null) { res.sendError(404); return; }
                        n.setTenNgheSi(text(req, "name"));
                        n.setQuocGia(text(req, "country"));
                        n.setTieuSu(text(req, "description"));
                        finish(req, res, catalog, n, artists.save(n));
                    }
                    case "album" -> {
                        Album a = id == 0 ? new Album() : albums.findById(id);
                        if (a == null) { res.sendError(404); return; }
                        a.setTenAlbum(text(req, "name"));
                        try {
                            a.setNghesiId(parseId(req.getParameter("artistId"), false));
                            String year = text(req, "year");
                            a.setNamPhatHanh(year.isEmpty() ? null : Integer.valueOf(year));
                        } catch (NumberFormatException e) {
                            showForm(req, res, catalog, a, List.of("Chọn nghệ sĩ và nhập năm phát hành hợp lệ."));
                            return;
                        }
                        finish(req, res, catalog, a, albums.save(a));
                    }
                    default -> {
                        TheLoai t = id == 0 ? new TheLoai() : genres.findById(id);
                        if (t == null) { res.sendError(404); return; }
                        t.setTenTheLoai(text(req, "name")); t.setMoTa(text(req, "description"));
                        finish(req, res, catalog, t, genres.save(t));
                    }
                }
            } else res.sendError(404);
        } catch (NumberFormatException e) {
            res.sendError(400, "Mã không hợp lệ.");
        } catch (Exception e) {
            log("Could not update catalog", e);
            res.sendError(503, "Không cập nhật được danh mục.");
        }
    }

    private String initialize(HttpServletRequest req) {
        String path = req.getServletPath();
        String kind = path.substring(path.lastIndexOf('/') + 1);
        req.setAttribute("catalogPath", req.getContextPath() + path);
        req.setAttribute("kind", kind);
        req.setAttribute("pageTitle", switch (kind) {
            case "nghesi" -> "Quản lý nghệ sĩ";
            case "album" -> "Quản lý album";
            default -> "Quản lý thể loại";
        });
        return kind;
    }

    private void finish(HttpServletRequest req, HttpServletResponse res, String catalog, Object entry, List<String> errors)
            throws Exception {
        if (errors.isEmpty()) back(req, res, catalog, "Đã lưu mục.", false);
        else showForm(req, res, catalog, entry, errors);
    }

    private void showForm(HttpServletRequest req, HttpServletResponse res, String catalog, Object entry, List<String> errors)
            throws Exception {
        req.setAttribute("entry", entry);
        req.setAttribute("errors", errors);
        if ("album".equals(catalog)) req.setAttribute("artists", artists.list());
        req.getRequestDispatcher(VIEW).forward(req, res);
    }

    private void back(HttpServletRequest req, HttpServletResponse res, String catalog, String notice, boolean error) throws IOException {
        String key = "catalogNotice." + catalog;
        req.getSession().setAttribute(key, notice);
        req.getSession().setAttribute(key + ".error", error);
        res.sendRedirect((String) req.getAttribute("catalogPath"));
    }

    private static String text(HttpServletRequest req, String key) {
        String value = req.getParameter(key);
        return value == null ? "" : value.trim();
    }

    private static int parseId(String value, boolean optional) {
        if (optional && (value == null || value.isBlank() || "0".equals(value))) return 0;
        int id = Integer.parseInt(value);
        if (id <= 0) throw new NumberFormatException();
        return id;
    }
}
