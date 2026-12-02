package model.utils;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import model.bean.User;

/** Doc/ghi nguoi dung dang dang nhap trong session. Dung o Servlet va Filter. */
public class SessionUtils {
    private static final String KEY = "currentUser";

    public static void login(HttpServletRequest req, User u) {
        req.getSession(true).setAttribute(KEY, u);
    }

    public static void logout(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        if (s != null) s.invalidate();
    }

    /** null = guest (chua dang nhap). */
    public static User getUser(HttpServletRequest req) {
        HttpSession s = req.getSession(false);
        return s == null ? null : (User) s.getAttribute(KEY);
    }

    public static boolean isLoggedIn(HttpServletRequest req) { return getUser(req) != null; }

    public static boolean isAdmin(HttpServletRequest req) {
        User u = getUser(req);
        return u != null && u.isAdmin();
    }

    private SessionUtils() {}
}
