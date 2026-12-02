package filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.utils.SessionUtils;
import java.io.IOException;

/**
 * Phan quyen 3 cap, chi can sua 1 cho nay:
 *   guest : khong can dang nhap  -> /home, /baihat, /nghesi, /search, /login, /register
 *   user  : /user/*              -> yeu thich, doi mat khau, ...
 *   admin : /admin/*             -> quan ly bai hat / nghe si / the loai / user
 * Muon bao ve them thi them URL pattern o day, KHONG rai if-else vao tung servlet.
 */
@WebFilter(urlPatterns = {"/user/*", "/admin/*"})
public class AuthFilter implements Filter {
    @Override
    public void doFilter(ServletRequest rq, ServletResponse rs, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) rq;
        HttpServletResponse res = (HttpServletResponse) rs;
        String path = req.getServletPath();

        if (!SessionUtils.isLoggedIn(req)) {                    // guest -> bat dang nhap
            res.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        if (path.startsWith("/admin") && !SessionUtils.isAdmin(req)) {   // user thuong vao admin
            res.sendError(HttpServletResponse.SC_FORBIDDEN, "Ban khong co quyen admin");
            return;
        }
        chain.doFilter(rq, rs);
    }
}
