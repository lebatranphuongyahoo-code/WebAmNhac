package model.bo;

import model.bean.User;
import model.dao.UserDAO;
import model.utils.PasswordUtils;

import java.util.List;
import java.util.regex.Pattern;

public class UserBO {
    private final UserDAO dao = new UserDAO();
    private static final Pattern USERNAME = Pattern.compile("[A-Za-z0-9_]{3,30}");
    private static final Pattern EMAIL = Pattern.compile("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$");

    public String register(String username, String password, String confirm,
                            String email, String fullname) throws Exception {
        if (username == null || !USERNAME.matcher(username).matches())
            return "Tên đăng nhập dài 3-30 ký tự, chỉ gồm chữ, số và dấu gạch dưới.";
        if (password == null || password.length() < 6)
            return "Mật khẩu phải có ít nhất 6 ký tự.";
        if (!password.equals(confirm))
            return "Xác nhận mật khẩu không khớp.";
        if (email == null || email.length() > 100 || !EMAIL.matcher(email).matches())
            return "Email không hợp lệ.";
        if (fullname != null && fullname.trim().length() > 100) return "Họ tên tối đa 100 ký tự.";
        if (dao.existsUsername(username)) return "Tên đăng nhập đã tồn tại.";
        if (dao.existsEmail(email)) return "Email đã tồn tại.";

        User u = new User();
        u.setUsername(username);
        u.setPassword(PasswordUtils.sha256(password));
        u.setEmail(email);
        u.setFullname(fullname == null ? "" : fullname.trim());
        u.setRole(User.ROLE_USER);
        dao.insert(u);
        return null;
    }

    public User login(String username, String password) throws Exception {
        if (username == null || password == null) return null;
        User u = dao.findByUsername(username);
        return u != null && u.getPassword().equals(PasswordUtils.sha256(password)) ? u : null;
    }

    public String changePassword(int id, String oldPassword, String newPassword,
                                 String confirm) throws Exception {
        User u = dao.findById(id);
        if (u == null || !u.getPassword().equals(PasswordUtils.sha256(oldPassword == null ? "" : oldPassword)))
            return "Mật khẩu hiện tại không đúng.";
        if (newPassword == null || newPassword.length() < 6)
            return "Mật khẩu mới phải có ít nhất 6 ký tự.";
        if (!newPassword.equals(confirm)) return "Xác nhận mật khẩu không khớp.";
        dao.updatePassword(id, PasswordUtils.sha256(newPassword));
        return null;
    }

    public String updateProfile(int id, String fullname, String email) throws Exception {
        if (email == null || email.length() > 100 || !EMAIL.matcher(email).matches()) return "Email không hợp lệ.";
        if (fullname != null && fullname.trim().length() > 100) return "Họ tên tối đa 100 ký tự.";
        User old = dao.findByEmail(email);
        if (old != null && old.getId() != id) return "Email đã được sử dụng.";
        dao.updateProfile(id, fullname == null ? "" : fullname.trim(), email.trim());
        return null;
    }

    public String updateRole(int adminId, int targetId, int role) throws Exception {
        if (adminId == targetId) return "Không thể tự hạ quyền chính mình.";
        if (role != User.ROLE_ADMIN && role != User.ROLE_USER) return "Quyền không hợp lệ.";
        return dao.updateRole(targetId, role) ? null : "Không tìm thấy tài khoản.";
    }

    public String deleteUser(int adminId, int targetId) throws Exception {
        if (adminId == targetId) return "Không thể tự xóa tài khoản của mình.";
        return dao.delete(targetId) ? null : "Không tìm thấy tài khoản.";
    }

    public User findById(int id) throws Exception {
        return dao.findById(id);
    }

    public List<User> listAll() throws Exception {
        return dao.listAll();
    }
}
