package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bo.BaiHatBO;
import model.bo.LookupBO;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns="/baihat")
public class BaiHatServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            int page = parse(req.getParameter("page"), 1);
            Integer genre = nullableInt(req.getParameter("theloai"));
            Integer nghesi = nullableInt(req.getParameter("nghesi"));
            BaiHatBO.Page data = new BaiHatBO().list(page, 10, genre, nghesi);
            req.setAttribute("data", data);
            req.setAttribute("theloaiId", genre);
            req.setAttribute("nghesiId", nghesi);
            req.setAttribute("theloais", new LookupBO().allTheLoai());
            req.setAttribute("ngheSis", new LookupBO().allNgheSi());
            req.getRequestDispatcher("/WEB-INF/views/baihat/list.jsp").forward(req, res);
        } catch (Exception e) {
            log("Could not load songs", e);
            req.setAttribute("data", new BaiHatBO.Page(List.of(), 1, 1, 0));
            req.setAttribute("theloais", List.of());
            req.setAttribute("ngheSis", List.of());
            req.setAttribute("error", "Không tải được danh sách bài hát lúc này.");
            req.getRequestDispatcher("/WEB-INF/views/baihat/list.jsp").forward(req, res);
        }
    }
    private int parse(String s,int d){try{return Integer.parseInt(s);}catch(Exception e){return d;}}
    private Integer nullableInt(String s){try{return s==null||s.isBlank()?null:Integer.valueOf(s);}catch(Exception e){return null;}}
}
