package model.dao;

import model.bean.BaiHat;
import model.utils.DBConnect;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class YeuThichDAO {
    public boolean isFavorite(int userId, int baihatId) throws SQLException {
        String sql = "SELECT 1 FROM yeuthich WHERE user_id = ? AND baihat_id = ?";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, baihatId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next();
            }
        }
    }

    public void add(int userId, int baihatId) throws SQLException {
        String sql = "INSERT INTO yeuthich(user_id, baihat_id) VALUES (?, ?)";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, baihatId);
            ps.executeUpdate();
        }
    }

    public void remove(int userId, int baihatId) throws SQLException {
        String sql = "DELETE FROM yeuthich WHERE user_id = ? AND baihat_id = ?";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, baihatId);
            ps.executeUpdate();
        }
    }

    public List<BaiHat> listBaiHatByUser(int userId) throws SQLException {
        List<BaiHat> result = new ArrayList<>();
        String sql = "SELECT b.id, b.ten_baihat, b.nghesi_id, b.album_id, b.theloai_id, "
                   + "b.nam_sang_tac, b.thoi_luong, b.loi_bai_hat, b.link_nghe, b.luot_nghe, "
                   + "b.created_at, n.ten_nghesi, t.ten_theloai "
                   + "FROM yeuthich y JOIN baihat b ON b.id = y.baihat_id "
                   + "JOIN nghesi n ON n.id = b.nghesi_id "
                   + "JOIN theloai t ON t.id = b.theloai_id "
                   + "WHERE y.user_id = ? ORDER BY y.ngay_them DESC";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BaiHat b = new BaiHat();
                    b.setId(rs.getInt("id"));
                    b.setTenBaiHat(rs.getString("ten_baihat"));
                    b.setNghesiId(rs.getInt("nghesi_id"));
                    int albumId = rs.getInt("album_id");
                    b.setAlbumId(rs.wasNull() ? null : albumId);
                    b.setTheloaiId(rs.getInt("theloai_id"));
                    int year = rs.getInt("nam_sang_tac");
                    b.setNamSangTac(rs.wasNull() ? null : year);
                    int duration = rs.getInt("thoi_luong");
                    b.setThoiLuong(rs.wasNull() ? null : duration);
                    b.setLoiBaiHat(rs.getString("loi_bai_hat"));
                    b.setLinkNghe(rs.getString("link_nghe"));
                    b.setLuotNghe(rs.getInt("luot_nghe"));
                    b.setCreatedAt(rs.getObject("created_at", java.time.LocalDateTime.class));
                    b.setTenNgheSi(rs.getString("ten_nghesi"));
                    b.setTenTheLoai(rs.getString("ten_theloai"));
                    result.add(b);
                }
            }
        }
        return result;
    }

    public int count(int userId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM yeuthich WHERE user_id = ?";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                rs.next();
                return rs.getInt(1);
            }
        }
    }
}
