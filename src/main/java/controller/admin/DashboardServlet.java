package controller.admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.ThongKeBO;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {
    private final ThongKeBO bo = new ThongKeBO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            req.setAttribute("songs", bo.demBaiHat());
            req.setAttribute("artists", bo.demNgheSi());
            req.setAttribute("albums", bo.demAlbum());
            req.setAttribute("users", bo.demUser());
            req.setAttribute("views", bo.tongLuotNghe());
            req.setAttribute("top", bo.topBaiHatTheoLuotNghe(5));
            req.getRequestDispatcher("/WEB-INF/views/admin/dashboard.jsp").forward(req, res);
        } catch (SQLException e) {
            log("Could not load dashboard", e);
            res.sendError(503, "Không tải được thống kê.");
        }
    }
}
