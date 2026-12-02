package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.bo.NgheSiBO;
import model.bo.BaiHatBO;
import java.io.IOException;

@WebServlet(urlPatterns="/search")
public class SearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException{
        try {
            String q=req.getParameter("q");
            req.setAttribute("q", q == null ? "" : q);
            req.setAttribute("baiHats", new BaiHatBO().search(q));
            req.setAttribute("ngheSis", new NgheSiBO().search(q));
            req.getRequestDispatcher("/WEB-INF/views/search.jsp").forward(req,res);
        } catch(Exception e){ throw new ServletException(e); }
    }
}
