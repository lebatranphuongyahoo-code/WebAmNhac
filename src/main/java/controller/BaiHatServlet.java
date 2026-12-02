package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bo.BaiHatBO;
import model.bo.LookupBO;
import java.io.IOException;

@WebServlet(urlPatterns="/baihat")
public class BaiHatServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        try {
            int page = parse(req.getParameter("page"), 1);
            Integer genre = nullableInt(req.getParameter("theloai"));
            BaiHatBO.Page data = new BaiHatBO().list(page, 10, genre);
            req.setAttribute("data", data);
            req.setAttribute("theloaiId", genre);
            req.setAttribute("theloais", new LookupBO().allTheLoai());
            req.getRequestDispatcher("/WEB-INF/views/baihat/list.jsp").forward(req, res);
        } catch (Exception e) { throw new ServletException(e); }
    }
    private int parse(String s,int d){try{return Integer.parseInt(s);}catch(Exception e){return d;}}
    private Integer nullableInt(String s){try{return s==null||s.isBlank()?null:Integer.valueOf(s);}catch(Exception e){return null;}}
}
