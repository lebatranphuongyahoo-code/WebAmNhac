package model.bean;

/** Bean: chi chua du lieu (private) + get/set. Khong co logic, khong goi DB. */
public class User {
    public static final int ROLE_ADMIN = 1;
    public static final int ROLE_USER  = 2;

    private int id;
    private String username;
    private String password;   // SHA-256 hex
    private String email;
    private String fullname;
    private int role;

    public User() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    public String getFullname() { return fullname; }
    public void setFullname(String fullname) { this.fullname = fullname; }
    public int getRole() { return role; }
    public void setRole(int role) { this.role = role; }

    public boolean isAdmin() { return role == ROLE_ADMIN; }
}
