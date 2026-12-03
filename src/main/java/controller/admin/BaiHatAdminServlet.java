package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bean.BaiHat;
import model.bo.BaiHatBO;
import model.bo.LookupBO;

import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

@WebServlet(urlPatterns = {"/admin/baihat", "/admin/baihat/form", "/admin/baihat/save", "/admin/baihat/delete"})
public class BaiHatAdminServlet extends HttpServlet {
    private final BaiHatBO bo = new BaiHatBO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        if (!req.getServletPath().equals("/admin/baihat") && !req.getServletPath().equals("/admin/baihat/form")) {
            res.setHeader("Allow", "POST");
            res.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
            return;
        }
        try {
            if (req.getServletPath().endsWith("/form")) {
                Integer id = parseId(req.getParameter("id"));
                if (id == null) {
                    res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ.");
                    return;
                }
                BaiHat song = id == 0 ? new BaiHat() : bo.find(id);
                if (song == null) {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài hát.");
                    return;
                }
                req.setAttribute("baiHat", song);
                var content = bo.readContent(song.getLoiBaiHat());
                req.setAttribute("gioiThieuBaiHat", content.gioiThieu());
                req.setAttribute("loiBaiHat", content.loi());
                loadLookups(req);
                req.getRequestDispatcher("/WEB-INF/views/admin/baihat-form.jsp").forward(req, res);
                return;
            }

            String query = trimToNull(req.getParameter("q"));
            req.setAttribute("q", query == null ? "" : query);
            if (query != null) {
                req.setAttribute("items", bo.search(query));
            } else {
                BaiHatBO.Page data = bo.list(parse(req.getParameter("page"), 1), 10, null);
                req.setAttribute("data", data);
                req.setAttribute("items", data.getItems());
            }
            req.getRequestDispatcher("/WEB-INF/views/admin/baihat.jsp").forward(req, res);
        } catch (Exception e) {
            log("Could not load song administration", e);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Không tải được danh sách bài hát lúc này.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        if (!req.getServletPath().equals("/admin/baihat/save") && !req.getServletPath().equals("/admin/baihat/delete")) {
            res.setHeader("Allow", "GET, HEAD");
            res.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
            return;
        }
        try {
            if (req.getServletPath().endsWith("/delete")) {
                Integer id = parseId(req.getParameter("id"));
                if (id == null || id == 0) {
                    res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ.");
                    return;
                }
                if (!bo.delete(id)) {
                    res.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài hát.");
                    return;
                }
                redirect(req, res, "Đã xóa bài hát.");
                return;
            }

            String rawId = req.getParameter("id");
            Integer id = rawId == null || rawId.isBlank() ? null : parseId(rawId);
            if (id == null) {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ.");
                return;
            }
            List<String> errors = new ArrayList<>();
            BaiHat song = read(req, errors);
            song.setId(id);
            errors.addAll(bo.validate(song));
            if (!errors.isEmpty()) {
                showFormWithErrors(req, res, song, errors);
                return;
            }
            if (id == 0) {
                bo.insert(song);
            } else if (!bo.update(song)) {
                res.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài hát.");
                return;
            }
            redirect(req, res, id == 0 ? "Đã thêm bài hát." : "Đã cập nhật bài hát.");
        } catch (Exception e) {
            log("Could not save song", e);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Không lưu được bài hát lúc này.");
        }
    }

    private void showFormWithErrors(HttpServletRequest req, HttpServletResponse res, BaiHat song, List<String> errors)
            throws Exception {
        req.setAttribute("errors", errors);
        req.setAttribute("baiHat", song);
        req.setAttribute("gioiThieuBaiHat", req.getParameter("gioiThieuBaiHat"));
        req.setAttribute("loiBaiHat", req.getParameter("loiBaiHat"));
        loadLookups(req);
        req.getRequestDispatcher("/WEB-INF/views/admin/baihat-form.jsp").forward(req, res);
    }

    private void redirect(HttpServletRequest req, HttpServletResponse res, String message) throws IOException {
        res.sendRedirect(req.getContextPath() + "/admin/baihat?msg="
                + URLEncoder.encode(message, StandardCharsets.UTF_8));
    }

    private BaiHat read(HttpServletRequest req, List<String> errors) {
        BaiHat song = new BaiHat();
        song.setTenBaiHat(req.getParameter("tenBaiHat"));
        song.setNghesiId(parse(req.getParameter("nghesiId"), 0));
        song.setTheloaiId(parse(req.getParameter("theloaiId"), 0));
        song.setAlbumId(nullable(req.getParameter("albumId"), "Album", errors));
        song.setNamSangTac(nullable(req.getParameter("namSangTac"), "Năm sáng tác", errors));
        song.setThoiLuong(nullable(req.getParameter("thoiLuong"), "Thời lượng", errors));
        bo.setContent(song, req.getParameter("gioiThieuBaiHat"), req.getParameter("loiBaiHat"), errors);
        song.setLinkNghe(req.getParameter("linkNghe"));
        return song;
    }

    private void loadLookups(HttpServletRequest req) throws Exception {
        LookupBO lookups = new LookupBO();
        req.setAttribute("ngheSis", lookups.allNgheSi());
        req.setAttribute("albums", lookups.allAlbum());
        req.setAttribute("theloais", lookups.allTheLoai());
    }

    private int parse(String value, int fallback) {
        try { return Integer.parseInt(value); }
        catch (Exception e) { return fallback; }
    }

    private Integer parseId(String value) {
        if (value == null || value.isBlank()) return 0;
        try {
            int id = Integer.parseInt(value);
            return id >= 0 ? id : null;
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private Integer nullable(String value, String field, List<String> errors) {
        if (value == null || value.isBlank()) return null;
        try {
            return Integer.valueOf(value.trim());
        } catch (NumberFormatException e) {
            errors.add(field + " phải là số nguyên hợp lệ.");
            return null;
        }
    }

    private String trimToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }
}
