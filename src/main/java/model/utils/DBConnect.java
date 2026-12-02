package model.utils;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

/**
 * Ket noi CSDL - DUNG CHUNG ca nhom. CHI duoc goi tu tang DAO (quy tac MVC).
 *
 * Cach dung trong DAO (5 buoc JDBC o slide: load driver -> ket noi -> statement -> ResultSet -> dong):
 *
 *   try (Connection con = DBConnect.getConnection();
 *        PreparedStatement ps = con.prepareStatement("SELECT * FROM baihat WHERE id = ?")) {
 *       ps.setInt(1, id);
 *       try (ResultSet rs = ps.executeQuery()) { ... }
 *   }   // try-with-resources tu dong close() => khong ro ri ket noi
 *
 * Moi lan goi tra ve 1 Connection MOI (don gian, du cho bai tap nhom).
 * Cau hinh doc tu db.properties; neu co db.local.properties thi ghi de (rieng tung may).
 */
public class DBConnect {

    private static final Properties CFG = new Properties();

    static {
        load("db.properties");
        load("db.local.properties"); // khong bat buoc phai co
        try {
            // Buoc 1 cua JDBC: nap driver
            Class.forName(CFG.getProperty("db.driver", "com.mysql.cj.jdbc.Driver"));
        } catch (ClassNotFoundException e) {
            throw new ExceptionInInitializerError("Khong tim thay MySQL driver (kiem tra pom.xml): " + e);
        }
    }

    private static void load(String name) {
        try (InputStream in = DBConnect.class.getClassLoader().getResourceAsStream(name)) {
            if (in != null) CFG.load(in);
        } catch (Exception e) {
            throw new ExceptionInInitializerError("Khong doc duoc " + name + ": " + e);
        }
    }

    /** Buoc 2 cua JDBC: tao ket noi. Nho dong lai (dung try-with-resources). */
    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(
                CFG.getProperty("db.url"),
                CFG.getProperty("db.user"),
                CFG.getProperty("db.password", ""));
    }

    private DBConnect() {}
}
