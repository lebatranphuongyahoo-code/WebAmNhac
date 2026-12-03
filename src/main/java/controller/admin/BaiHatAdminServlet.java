package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bean.BaiHat;
import model.bo.BaiHatBO;
import model.bo.LookupBO;
import java.io.IOException;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.List;

@WebServlet(urlPatterns={"/admin/baihat","/admin/baihat/form","/admin/baihat/save","/admin/baihat/delete"})
public class BaiHatAdminServlet extends HttpServlet {
    private final BaiHatBO bo = new BaiHatBO();

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            if (req.getServletPath().endsWith("/form")) {
                int id = parse(req.getParameter("id"), 0);
                BaiHat b = id > 0 ? bo.find(id) : new BaiHat();
                if (id > 0 && b == null) {
                    redirect(req, res, "Không tìm thấy bài hát.");
                    return;
                }
                req.setAttribute("baiHat", b);
                loadLookups(req);
                req.getRequestDispatcher("/WEB-INF/views/admin/baihat-form.jsp").forward(req, res);
            } else {
                String q = trimToNull(req.getParameter("q"));
                req.setAttribute("q", q == null ? "" : q);
                if (q != null) {
                    req.setAttribute("items", bo.search(q));
                } else {
                    BaiHatBO.Page data = bo.list(parse(req.getParameter("page"), 1), 10, null);
                    req.setAttribute("data", data);
                    req.setAttribute("items", data.getItems());
                }
                req.getRequestDispatcher("/WEB-INF/views/admin/baihat.jsp").forward(req, res);
            }
        } catch (Exception e) { throw new ServletException(e); }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            if (req.getServletPath().endsWith("/delete")) {
                String error = bo.delete(parse(req.getParameter("id"), 0));
                redirect(req, res, error != null ? error : "Đã xóa bài hát.");
                return;
            }

            BaiHat b = read(req);
            b.setId(parse(req.getParameter("id"), 0));
            List<String> errors = bo.validate(b);
            if (!errors.isEmpty()) {
                showFormWithErrors(req, res, b, errors);
                return;
            }
            try {
                if (b.getId() == 0) {
                    bo.insert(b);
                    redirect(req, res, "Đã thêm bài hát.");
                } else {
                    bo.update(b);
                    redirect(req, res, "Đã cập nhật bài hát.");
                }
            } catch (Exception e) {
                showFormWithErrors(req, res, b, List.of("Không lưu được bài hát. Vui lòng thử lại."));
            }
        } catch (Exception e) { throw new ServletException(e); }
    }

    private void showFormWithErrors(HttpServletRequest req, HttpServletResponse res, BaiHat b, List<String> errors)
            throws ServletException, IOException {
        try {
            req.setAttribute("errors", errors);
            req.setAttribute("baiHat", b);
            loadLookups(req);
            req.getRequestDispatcher("/WEB-INF/views/admin/baihat-form.jsp").forward(req, res);
        } catch (Exception e) { throw new ServletException(e); }
    }

    private void redirect(HttpServletRequest req, HttpServletResponse res, String message) throws IOException {
        res.sendRedirect(req.getContextPath() + "/admin/baihat?msg="
                + URLEncoder.encode(message, StandardCharsets.UTF_8));
    }

    private BaiHat read(HttpServletRequest r) {
        BaiHat b = new BaiHat();
        b.setTenBaiHat(r.getParameter("tenBaiHat"));
        b.setNghesiId(parse(r.getParameter("nghesiId"), 0));
        b.setTheloaiId(parse(r.getParameter("theloaiId"), 0));
        b.setAlbumId(nullable(r.getParameter("albumId")));
        b.setNamSangTac(nullable(r.getParameter("namSangTac")));
        b.setThoiLuong(nullable(r.getParameter("thoiLuong")));
        b.setLoiBaiHat(r.getParameter("loiBaiHat"));
        b.setLinkNghe(r.getParameter("linkNghe"));
        return b;
    }

    private void loadLookups(HttpServletRequest r) throws Exception {
        LookupBO l = new LookupBO();
        r.setAttribute("ngheSis", l.allNgheSi());
        r.setAttribute("albums", l.allAlbum());
        r.setAttribute("theloais", l.allTheLoai());
    }

    private int parse(String s, int d) { try { return Integer.parseInt(s); } catch (Exception e) { return d; } }
    private Integer nullable(String s) { try { return s == null || s.isBlank() ? null : Integer.valueOf(s); } catch (Exception e) { return null; } }
    private String trimToNull(String s) { return s == null || s.isBlank() ? null : s.trim(); }
}
