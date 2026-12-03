package model.dao;

import model.bean.NgheSi;
import model.utils.DBConnect;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class NgheSiSearchDAO {
    public List<NgheSi> searchNgheSi(String keyword) throws SQLException {
        List<NgheSi> out = new ArrayList<>();
        try (Connection c = DBConnect.getConnection();
             PreparedStatement p = c.prepareStatement("SELECT id,ten_nghesi,quoc_gia,tieu_su,anh FROM nghesi WHERE ten_nghesi LIKE ? ESCAPE '!' ORDER BY ten_nghesi")) {
            String q = "%" + keyword.replace("!", "!!").replace("%", "!%").replace("_", "!_") + "%";
            p.setString(1, q);
            try (ResultSet r = p.executeQuery()) {
                while (r.next()) {
                    NgheSi n = new NgheSi();
                    n.setId(r.getInt("id")); n.setTenNgheSi(r.getString("ten_nghesi"));
                    n.setQuocGia(r.getString("quoc_gia")); n.setTieuSu(r.getString("tieu_su")); n.setAnh(r.getString("anh"));
                    out.add(n);
                }
            }
        }
        return out;
    }
}
