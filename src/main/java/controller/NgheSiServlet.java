package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.NgheSiBO;

import java.io.IOException;
import java.util.List;

@WebServlet("/nghesi")
public class NgheSiServlet extends HttpServlet {
    private final NgheSiBO bo = new NgheSiBO();

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            req.setAttribute("ngheSiList", bo.list());
        } catch (Exception e) {
            log("Could not load artists", e);
            req.setAttribute("ngheSiList", List.of());
            req.setAttribute("error", "Không tải được danh sách nghệ sĩ lúc này.");
        }
        req.getRequestDispatcher("/WEB-INF/views/nghesi/list.jsp").forward(req, resp);
    }
}
