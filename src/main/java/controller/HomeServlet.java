package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.utils.DBConnect;
import java.io.IOException;
import java.sql.Connection;

/**
 * TRANG MAU + KIEM TRA KHUNG: /home
 * Chi de chung minh chuoi  Servlet -> JSP  chay duoc va DB noi duoc.
 * Khi lam that: thay doan test DB bang  HomeBO.layBaiHatMoi()  (Servlet -> BO -> DAO).
 * LUU Y quy tac MVC: Servlet that KHONG duoc goi DBConnect truc tiep - doan duoi day la ngoai le cho trang test.
 */
@WebServlet(urlPatterns = {"", "/home"})
public class HomeServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String dbStatus;
        try (Connection con = DBConnect.getConnection()) {
            dbStatus = "OK - da noi duoc: " + con.getMetaData().getURL();
        } catch (Exception e) {
            dbStatus = "LOI: " + e.getMessage();
        }
        req.setAttribute("dbStatus", dbStatus);
        req.getRequestDispatcher("/WEB-INF/views/home.jsp").forward(req, res);
    }
}
