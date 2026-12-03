package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bean.User;
import model.bo.UserBO;
import model.utils.SessionUtils;

import java.io.IOException;

@WebServlet(urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {
    private final UserBO bo = new UserBO();

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        if (SessionUtils.isLoggedIn(req)) {
            res.sendRedirect(req.getContextPath() + destination(req, SessionUtils.getUser(req)));
            return;
        }
        req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        try {
            User user = bo.login(req.getParameter("username"), req.getParameter("password"));
            if (user == null) {
                req.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng.");
                req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
                return;
            }
            if (req.getSession(false) != null) {
                req.changeSessionId();
                req.getSession(false).removeAttribute("csrfToken");
            }
            SessionUtils.login(req, user);
            res.sendRedirect(req.getContextPath() + destination(req, user));
        } catch (Exception e) {
            req.setAttribute("error", "Không thể đăng nhập lúc này.");
            req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
        }
    }

    private String destination(HttpServletRequest req, User user) {
        String song = req.getParameter("song");
        try {
            int id = Integer.parseInt(song);
            if (id > 0) return "/baihat/detail?id=" + id;
        } catch (NumberFormatException ignored) {
            // Dang nhap tu menu tai khoan, khong co bai hat can quay lai.
        }
        return user.isAdmin() ? "/admin/dashboard" : "/home";
    }
}
