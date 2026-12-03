package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bean.User;
import model.bo.BaiHatBO;
import model.utils.SessionUtils;
import java.io.IOException;

@WebServlet(urlPatterns="/baihat/detail")
public class BaiHatDetailServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            BaiHatBO bo = new BaiHatBO();
            model.bean.BaiHat b = bo.findDetail(id);
            if (b == null) { res.sendError(404, "Không tìm thấy bài hát"); return; }
            req.setAttribute("baiHat", b);
            var content = bo.readContent(b.getLoiBaiHat());
            req.setAttribute("gioiThieuBaiHat", content.gioiThieu());
            req.setAttribute("loiBaiHat", content.loi());
            User u = SessionUtils.getUser(req);
            req.setAttribute("favorite", u != null && bo.isFavorite(u.getId(), id));
            req.getRequestDispatcher("/WEB-INF/views/baihat/detail.jsp").forward(req,res);
        } catch (NumberFormatException e) { res.sendError(404, "Mã bài hát không hợp lệ"); }
        catch(Exception e) {
            log("Could not load song details", e);
            res.sendError(HttpServletResponse.SC_SERVICE_UNAVAILABLE, "Không tải được bài hát lúc này.");
        }
    }
}
