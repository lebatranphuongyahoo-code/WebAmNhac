package controller;
import jakarta.servlet.*;import jakarta.servlet.annotation.WebServlet;import jakarta.servlet.http.*;import model.bo.ThongKeBO;import java.io.IOException;
@WebServlet(urlPatterns={"","/home"})
public class HomeServlet extends HttpServlet{protected void doGet(HttpServletRequest q,HttpServletResponse r)throws ServletException,IOException{try{ThongKeBO b=new ThongKeBO();q.setAttribute("baiHatMoi",b.baiHatMoiNhat(8));q.setAttribute("topBaiHat",b.topBaiHatTheoLuotNghe(5));q.setAttribute("nghesiNoiBat",b.nghesiNoiBat(6));}catch(Exception e){q.setAttribute("error","Không tải được dữ liệu");}q.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(q,r);}}
