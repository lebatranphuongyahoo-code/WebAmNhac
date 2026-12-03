package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bean.User;
import model.bo.UserBO;
import model.utils.SessionUtils;

import java.io.IOException;

@WebServlet(urlPatterns = {"/admin/users", "/admin/users/role", "/admin/users/delete"})
public class UserAdminServlet extends HttpServlet {
    private final UserBO bo = new UserBO();

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (!req.getServletPath().equals("/admin/users")) {
            res.setHeader("Allow", "POST");
            res.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
            return;
        }
        try {
            req.setAttribute("users", bo.listAll());
            req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req, res);
        } catch (Exception e) {
            req.setAttribute("error", "Không thể tải danh sách người dùng.");
            req.getRequestDispatcher("/WEB-INF/views/admin/users.jsp").forward(req, res);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        User admin = SessionUtils.getUser(req);
        String path = req.getServletPath();
        if (!path.equals("/admin/users/role") && !path.equals("/admin/users/delete")) {
            res.setHeader("Allow", "GET, HEAD");
            res.sendError(HttpServletResponse.SC_METHOD_NOT_ALLOWED);
            return;
        }
        String message = null;
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            if (path.endsWith("/role")) {
                int role = Integer.parseInt(req.getParameter("role"));
                message = bo.updateRole(admin.getId(), id, role);
            } else {
                message = bo.deleteUser(admin.getId(), id);
            }
        } catch (NumberFormatException e) {
            message = "Dữ liệu không hợp lệ.";
        } catch (Exception e) {
            message = "Không thể cập nhật dữ liệu người dùng.";
        }
        String key = message == null ? "msg" : "err";
        String value = message == null
                ? (path.endsWith("/role") ? "Đã cập nhật quyền." : "Đã xóa người dùng.")
                : message;
        res.sendRedirect(req.getContextPath() + "/admin/users?" + key + "="
                + java.net.URLEncoder.encode(value, java.nio.charset.StandardCharsets.UTF_8));
    }
}
