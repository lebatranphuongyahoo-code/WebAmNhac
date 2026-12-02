package controller.user;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.utils.SessionUtils;
import model.bo.YeuThichBO;

import java.io.IOException;
import java.sql.SQLException;

@WebServlet(urlPatterns = {"/user/favorites"})
public class FavoriteServlet extends HttpServlet {
    private final YeuThichBO bo = new YeuThichBO();

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            req.setAttribute("favorites", bo.list(SessionUtils.getUser(req).getId()));
            req.getRequestDispatcher("/WEB-INF/views/user/favorites.jsp").forward(req, res);
        } catch (SQLException e) {
            req.setAttribute("error", "Không thể tải danh sách yêu thích.");
            req.getRequestDispatcher("/WEB-INF/views/user/favorites.jsp").forward(req, res);
        }
    }
}
