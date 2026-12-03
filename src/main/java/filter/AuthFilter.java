package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.bean.User;
import model.bo.UserBO;
import model.utils.SessionUtils;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.UUID;

/**
 * Phan quyen 3 cap, chi can sua 1 cho nay:
 *   guest : khong can dang nhap  -> /home, /baihat, /nghesi, /search, /login, /register
 *   user  : /user/*              -> yeu thich, doi mat khau, ...
 *   admin : /admin/*             -> quan ly bai hat / nghe si / the loai / user
 * Form POST dung token theo phien, quyen trang rieng duoc kiem tra lai tu BO.
 */
@WebFilter(urlPatterns = "/*")
public class AuthFilter implements Filter {
    private final UserBO users = new UserBO();

    @Override
    public void doFilter(ServletRequest rq, ServletResponse rs, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) rq;
        HttpServletResponse res = (HttpServletResponse) rs;
        String path = req.getServletPath();
        if (path.startsWith("/assets/")) {
            chain.doFilter(rq, rs);
            return;
        }

        boolean admin = path.startsWith("/admin/") || path.equals("/admin");
        boolean account = path.startsWith("/user/") || path.equals("/user");
        boolean authForm = path.equals("/login") || path.equals("/register");
        User loggedIn = SessionUtils.getUser(req);
        if (loggedIn != null && (admin || account || path.equals("/login"))) {
            try {
                User current = users.findById(loggedIn.getId());
                if (current == null || current.getRole() != loggedIn.getRole()) {
                    SessionUtils.logout(req);
                    loggedIn = null;
                }
            } catch (Exception e) {
                req.getServletContext().log("Could not verify account access", e);
                res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Không xác minh được quyền truy cập lúc này.");
                return;
            }
        }
        if ((admin || account) && loggedIn == null) {
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (admin && !loggedIn.isAdmin()) {
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền quản trị.");
            return;
        }

        if (req.getMethod().equals("POST") && (admin || account || authForm)) {
            req.setCharacterEncoding(StandardCharsets.UTF_8.name());
            HttpSession session = req.getSession(false);
            String expected = session == null ? null : (String) session.getAttribute("csrfToken");
            String submitted = req.getParameter("csrfToken");
            if (expected == null || submitted == null || !MessageDigest.isEqual(
                    expected.getBytes(StandardCharsets.UTF_8), submitted.getBytes(StandardCharsets.UTF_8))) {
                res.sendError(HttpServletResponse.SC_FORBIDDEN, "Biểu mẫu đã hết hiệu lực. Hãy tải lại trang và thử lại.");
                return;
            }
        }
        if (authForm || loggedIn != null) {
            HttpSession session = req.getSession();
            synchronized (session) {
                if (session.getAttribute("csrfToken") == null) {
                    session.setAttribute("csrfToken", UUID.randomUUID().toString());
                }
            }
        }
        chain.doFilter(rq, rs);
    }
}
