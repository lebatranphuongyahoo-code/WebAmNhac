package model.dao;

import model.bean.BaiHat;
import model.utils.DBConnect;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BaiHatDAO {
    private static final String JOIN = " FROM baihat b JOIN nghesi n ON n.id=b.nghesi_id "
            + "LEFT JOIN album a ON a.id=b.album_id JOIN theloai t ON t.id=b.theloai_id ";

    private BaiHat map(ResultSet rs) throws SQLException {
        BaiHat b = new BaiHat();
        b.setId(rs.getInt("id"));
        b.setTenBaiHat(rs.getString("ten_baihat"));
        b.setNghesiId(rs.getInt("nghesi_id"));
        int album = rs.getInt("album_id");
        b.setAlbumId(rs.wasNull() ? null : album);
        b.setTheloaiId(rs.getInt("theloai_id"));
        int nam = rs.getInt("nam_sang_tac");
        b.setNamSangTac(rs.wasNull() ? null : nam);
        int duration = rs.getInt("thoi_luong");
        b.setThoiLuong(rs.wasNull() ? null : duration);
        b.setLoiBaiHat(rs.getString("loi_bai_hat"));
        b.setLinkNghe(rs.getString("link_nghe"));
        b.setLuotNghe(rs.getInt("luot_nghe"));
        b.setCreatedAt(rs.getObject("created_at", java.time.LocalDateTime.class));
        b.setTenNgheSi(rs.getString("ten_nghesi"));
        b.setTenAlbum(rs.getString("ten_album"));
        b.setTenTheLoai(rs.getString("ten_theloai"));
        return b;
    }

    public List<BaiHat> list(int page, int pageSize, Integer theloaiId) throws SQLException {
        return list(page, pageSize, theloaiId, null);
    }

    public List<BaiHat> list(int page, int pageSize, Integer theloaiId, Integer nghesiId) throws SQLException {
        List<BaiHat> out = new ArrayList<>();
        StringBuilder where = new StringBuilder();
        List<Integer> params = new ArrayList<>();
        if (theloaiId != null) {
            where.append(" WHERE b.theloai_id=?");
            params.add(theloaiId);
        }
        if (nghesiId != null) {
            where.append(where.length() == 0 ? " WHERE " : " AND ").append("b.nghesi_id=?");
            params.add(nghesiId);
        }
        String sql = "SELECT b.*, n.ten_nghesi, a.ten_album, t.ten_theloai" + JOIN + where
                + " ORDER BY b.id DESC LIMIT ? OFFSET ?";
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            int i = 1;
            for (Integer v : params) p.setInt(i++, v);
            p.setInt(i++, pageSize);
            p.setInt(i, Math.max(0, (page - 1) * pageSize));
            try (ResultSet r = p.executeQuery()) {
                while (r.next()) out.add(map(r));
            }
        }
        return out;
    }

    public int count(Integer theloaiId) throws SQLException { return count(theloaiId, null); }

    public int count(Integer theloaiId, Integer nghesiId) throws SQLException {
        StringBuilder where = new StringBuilder();
        List<Integer> params = new ArrayList<>();
        if (theloaiId != null) {
            where.append(" WHERE b.theloai_id=?");
            params.add(theloaiId);
        }
        if (nghesiId != null) {
            where.append(where.length() == 0 ? " WHERE " : " AND ").append("b.nghesi_id=?");
            params.add(nghesiId);
        }
        try (Connection c = DBConnect.getConnection();
             PreparedStatement p = c.prepareStatement("SELECT COUNT(*)" + JOIN + where)) {
            int i = 1;
            for (Integer v : params) p.setInt(i++, v);
            try (ResultSet r = p.executeQuery()) {
                r.next();
                return r.getInt(1);
            }
        }
    }

    public BaiHat findById(int id) throws SQLException {
        String sql = "SELECT b.*, n.ten_nghesi, a.ten_album, t.ten_theloai" + JOIN + " WHERE b.id=?";
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            p.setInt(1, id);
            try (ResultSet r = p.executeQuery()) {
                return r.next() ? map(r) : null;
            }
        }
    }

    public int insert(BaiHat b) throws SQLException {
        String sql = "INSERT INTO baihat(ten_baihat,nghesi_id,album_id,theloai_id,nam_sang_tac,"
                + "thoi_luong,loi_bai_hat,link_nghe) VALUES(?,?,?,?,?,?,?,?)";
        try (Connection c = DBConnect.getConnection();
             PreparedStatement p = c.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            fill(p, b);
            p.executeUpdate();
            try (ResultSet r = p.getGeneratedKeys()) {
                return r.next() ? r.getInt(1) : 0;
            }
        }
    }

    public boolean update(BaiHat b) throws SQLException {
        String sql = "UPDATE baihat SET ten_baihat=?,nghesi_id=?,album_id=?,theloai_id=?,"
                + "nam_sang_tac=?,thoi_luong=?,loi_bai_hat=?,link_nghe=? WHERE id=?";
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            fill(p, b);
            p.setInt(9, b.getId());
            return p.executeUpdate() > 0;
        }
    }

    private void fill(PreparedStatement p, BaiHat b) throws SQLException {
        p.setString(1, b.getTenBaiHat());
        p.setInt(2, b.getNghesiId());
        if (b.getAlbumId() == null) p.setNull(3, Types.INTEGER); else p.setInt(3, b.getAlbumId());
        p.setInt(4, b.getTheloaiId());
        if (b.getNamSangTac() == null) p.setNull(5, Types.INTEGER); else p.setInt(5, b.getNamSangTac());
        if (b.getThoiLuong() == null) p.setNull(6, Types.INTEGER); else p.setInt(6, b.getThoiLuong());
        p.setString(7, b.getLoiBaiHat());
        p.setString(8, b.getLinkNghe());
    }

    public boolean delete(int id) throws SQLException {
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement("DELETE FROM baihat WHERE id=?")) {
            p.setInt(1, id);
            return p.executeUpdate() > 0;
        }
    }

    public boolean tangLuotNghe(int id) throws SQLException {
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement("UPDATE baihat SET luot_nghe=luot_nghe+1 WHERE id=?")) {
            p.setInt(1, id);
            return p.executeUpdate() > 0;
        }
    }

    public boolean isFavorite(int userId, int baihatId) throws SQLException {
        try (Connection c = DBConnect.getConnection();
             PreparedStatement p = c.prepareStatement("SELECT 1 FROM yeuthich WHERE user_id=? AND baihat_id=?")) {
            p.setInt(1, userId); p.setInt(2, baihatId);
            try (ResultSet r = p.executeQuery()) { return r.next(); }
        }
    }

    public int countAll() throws SQLException {
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement("SELECT COUNT(*) FROM baihat");
             ResultSet r = p.executeQuery()) {
            r.next(); return r.getInt(1);
        }
    }

    public List<BaiHat> search(String keyword) throws SQLException {
        List<BaiHat> out = new ArrayList<>();
        String sql = "SELECT b.*, n.ten_nghesi, a.ten_album, t.ten_theloai" + JOIN
                + " WHERE b.ten_baihat LIKE ? ESCAPE '!' OR n.ten_nghesi LIKE ? ESCAPE '!'"
                + " OR t.ten_theloai LIKE ? ESCAPE '!' ORDER BY b.id DESC";
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            String q = "%" + escapeLike(keyword) + "%";
            p.setString(1, q); p.setString(2, q); p.setString(3, q);
            try (ResultSet r = p.executeQuery()) { while (r.next()) out.add(map(r)); }
        }
        return out;
    }

    /** Nguoi dung gõ '%' hoac '_' van duoc tim theo nghia chu chu, khong bi coi la wildcard. */
    private String escapeLike(String s) {
        return s.replace("!", "!!").replace("%", "!%").replace("_", "!_");
    }
}
