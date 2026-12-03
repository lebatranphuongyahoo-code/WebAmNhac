package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.bo.NgheSiBO;
import model.bean.NgheSi;

import java.io.IOException;

@WebServlet("/nghesi/detail")
public class NgheSiDetailServlet extends HttpServlet {
    private final NgheSiBO bo = new NgheSiBO();

    @Override protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id;
        try { id = Integer.parseInt(req.getParameter("id")); } catch (Exception e) { resp.sendError(404); return; }
        try {
            NgheSi n = bo.findById(id);
            if (n == null) { resp.sendError(404, "Không tìm thấy nghệ sĩ"); return; }
            req.setAttribute("ngheSi", n);
            req.setAttribute("baiHatList", bo.baiHat(id));
            req.setAttribute("albumList", bo.album(id));
            req.getRequestDispatcher("/WEB-INF/views/nghesi/detail.jsp").forward(req, resp);
        } catch (Exception e) {
            log("Could not load artist details", e);
            resp.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Không tải được thông tin nghệ sĩ lúc này.");
        }
    }
}
