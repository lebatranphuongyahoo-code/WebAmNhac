package controller.user;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bo.YeuThichBO;
import model.utils.SessionUtils;

import java.io.IOException;
import java.net.URI;
import java.sql.SQLException;

@WebServlet(urlPatterns = {"/user/favorite/toggle"})
public class FavoriteToggleServlet extends HttpServlet {
    private final YeuThichBO bo = new YeuThichBO();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("baihatId"));
            bo.toggle(SessionUtils.getUser(req).getId(), id);
        } catch (NumberFormatException | SQLException e) {
            res.sendRedirect(req.getContextPath() + "/baihat");
            return;
        }

        String referer = req.getHeader("Referer");
        String host = req.getServerName();
        if (referer != null) {
            try {
                URI uri = URI.create(referer);
                if (host.equalsIgnoreCase(uri.getHost())) {
                    res.sendRedirect(referer);
                    return;
                }
            } catch (IllegalArgumentException ignored) {
            }
        }
        res.sendRedirect(req.getContextPath() + "/baihat/detail?id=" + id);
    }
}
