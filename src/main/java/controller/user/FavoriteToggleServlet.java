package controller.user;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bo.YeuThichBO;
import model.utils.SessionUtils;

import java.io.IOException;

@WebServlet(urlPatterns = {"/user/favorite/toggle"})
public class FavoriteToggleServlet extends HttpServlet {
    private final YeuThichBO bo = new YeuThichBO();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        int id;
        try {
            id = Integer.parseInt(req.getParameter("baihatId"));
            if (id <= 0) throw new NumberFormatException();
        } catch (NumberFormatException e) {
            res.sendError(HttpServletResponse.SC_BAD_REQUEST, "Mã bài hát không hợp lệ.");
            return;
        }

        boolean fromFavorites = "favorites".equals(req.getParameter("from"));
        String status;
        try {
            boolean saved = bo.toggle(SessionUtils.getUser(req).getId(), id);
            status = saved ? "added" : "removed";
        } catch (Exception e) {
            log("Could not update favorites", e);
            status = "error";
        }
        String destination = fromFavorites ? "/user/favorites?" : "/baihat/detail?id=" + id + "&";
        res.sendRedirect(req.getContextPath() + destination + "saved=" + status);
    }
}
