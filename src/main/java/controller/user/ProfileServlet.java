package controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bean.User;
import model.bo.UserBO;
import model.utils.SessionUtils;

import java.io.IOException;

@WebServlet(urlPatterns = {"/user/profile"})
public class ProfileServlet extends HttpServlet {
    private final UserBO bo = new UserBO();

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.getRequestDispatcher("/WEB-INF/views/user/profile.jsp").forward(req, res);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        User current = SessionUtils.getUser(req);
        String action = req.getParameter("action");
        try {
            if ("profile".equals(action)) {
                String error = bo.updateProfile(current.getId(), req.getParameter("fullname"), req.getParameter("email"));
                if (error == null) {
                    User updated = bo.findById(current.getId());
                    SessionUtils.login(req, updated);
                    req.getSession().setAttribute("success", "Đã cập nhật hồ sơ.");
                } else req.setAttribute("error", error);
            } else if ("password".equals(action)) {
                String error = bo.changePassword(current.getId(), req.getParameter("oldPassword"),
                        req.getParameter("newPassword"), req.getParameter("confirmPassword"));
                if (error == null) req.getSession().setAttribute("success", "Đã đổi mật khẩu.");
                else req.setAttribute("error", error);
            } else {
                res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thao tác hồ sơ không hợp lệ.");
                return;
            }
        } catch (Exception e) {
            req.setAttribute("error", "Không thể cập nhật lúc này.");
        }
        if (req.getAttribute("error") != null) {
            req.getRequestDispatcher("/WEB-INF/views/user/profile.jsp").forward(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/user/profile");
        }
    }
}
