package controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.utils.SessionUtils;

import java.io.IOException;

@WebServlet(urlPatterns = {"/logout"})
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        SessionUtils.logout(req);
        res.sendRedirect(req.getContextPath() + "/home");
    }
}
