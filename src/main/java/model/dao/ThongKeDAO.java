package model.dao;

import model.bean.BaiHat;
import model.bean.NgheSi;
import model.utils.DBConnect;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/** DAO doc so lieu cho trang chu va dashboard. */
public class ThongKeDAO {
    public int demNgheSi() throws SQLException { return count("SELECT COUNT(*) FROM nghesi"); }
    public int demBaiHat() throws SQLException { return count("SELECT COUNT(*) FROM baihat"); }
    public int demAlbum() throws SQLException { return count("SELECT COUNT(*) FROM album"); }
    public int demUser() throws SQLException { return count("SELECT COUNT(*) FROM user"); }
    public int tongLuotNghe() throws SQLException { return count("SELECT COALESCE(SUM(luot_nghe),0) FROM baihat"); }

    private int count(String sql) throws SQLException {
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql); ResultSet r = p.executeQuery()) {
            r.next(); return r.getInt(1);
        }
    }

    public List<BaiHat> topBaiHatTheoLuotNghe(int limit) throws SQLException { return listSongs("ORDER BY b.luot_nghe DESC, b.id DESC LIMIT ?", limit); }
    public List<BaiHat> baiHatMoiNhat(int limit) throws SQLException { return listSongs("ORDER BY b.created_at DESC, b.id DESC LIMIT ?", limit); }

    private List<BaiHat> listSongs(String order, int limit) throws SQLException {
        List<BaiHat> out = new ArrayList<>();
        String sql = "SELECT b.*, n.ten_nghesi, t.ten_theloai, a.ten_album "
                + "FROM baihat b JOIN nghesi n ON n.id=b.nghesi_id "
                + "JOIN theloai t ON t.id=b.theloai_id LEFT JOIN album a ON a.id=b.album_id " + order;
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            p.setInt(1, Math.max(1, Math.min(limit, 50)));
            try (ResultSet r = p.executeQuery()) { while (r.next()) out.add(mapSong(r)); }
        }
        return out;
    }

    public List<NgheSi> nghesiNoiBat(int limit) throws SQLException {
        List<NgheSi> out = new ArrayList<>();
        String sql = "SELECT n.*, COUNT(b.id) AS so_bai FROM nghesi n LEFT JOIN baihat b ON b.nghesi_id=n.id "
                + "GROUP BY n.id ORDER BY so_bai DESC, n.ten_nghesi LIMIT ?";
        try (Connection c = DBConnect.getConnection(); PreparedStatement p = c.prepareStatement(sql)) {
            p.setInt(1, Math.max(1, Math.min(limit, 50)));
            try (ResultSet r = p.executeQuery()) { while (r.next()) {
                NgheSi n = new NgheSi(); n.setId(r.getInt("id")); n.setTenNgheSi(r.getString("ten_nghesi"));
                n.setQuocGia(r.getString("quoc_gia")); n.setTieuSu(r.getString("tieu_su")); n.setAnh(r.getString("anh")); out.add(n);
            }}
        }
        return out;
    }

    private BaiHat mapSong(ResultSet r) throws SQLException {
        BaiHat b = new BaiHat(); b.setId(r.getInt("id")); b.setTenBaiHat(r.getString("ten_baihat"));
        b.setNghesiId(r.getInt("nghesi_id")); b.setTheloaiId(r.getInt("theloai_id")); b.setAlbumId((Integer) r.getObject("album_id"));
        b.setNamSangTac((Integer) r.getObject("nam_sang_tac")); b.setThoiLuong((Integer) r.getObject("thoi_luong"));
        b.setLinkNghe(r.getString("link_nghe")); b.setLuotNghe(r.getInt("luot_nghe"));
        b.setTenNgheSi(r.getString("ten_nghesi")); b.setTenTheLoai(r.getString("ten_theloai")); b.setTenAlbum(r.getString("ten_album"));
        b.setCreatedAt(r.getObject("created_at", java.time.LocalDateTime.class)); return b;
    }
}
