package controller;
import jakarta.servlet.*;import jakarta.servlet.annotation.WebServlet;import jakarta.servlet.http.*;import model.bo.ThongKeBO;import java.io.IOException;
@WebServlet(urlPatterns={"","/home"})
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            ThongKeBO bo = new ThongKeBO();
            req.setAttribute("baiHatMoi", bo.baiHatMoiNhat(8));
            req.setAttribute("topBaiHat", bo.topBaiHatTheoLuotNghe(5));
            req.setAttribute("nghesiNoiBat", bo.nghesiNoiBat(6));
        } catch (Exception e) {
            log("Could not load homepage", e);
            req.setAttribute("error", "Không tải được dữ liệu lúc này.");
        }
        req.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(req, res);
    }
}
