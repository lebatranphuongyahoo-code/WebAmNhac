package model.dao;

import model.bean.*;
import model.utils.DBConnect;
import java.sql.*;
import java.util.*;

public class NgheSiDAO {
    private NgheSi map(ResultSet r) throws SQLException {
        NgheSi n=new NgheSi(); n.setId(r.getInt("id")); n.setTenNgheSi(r.getString("ten_nghesi"));
        n.setQuocGia(r.getString("quoc_gia")); n.setTieuSu(r.getString("tieu_su")); n.setAnh(r.getString("anh")); return n;
    }
    public List<NgheSi> list() throws SQLException {
        List<NgheSi> x=new ArrayList<>(); String q="SELECT * FROM nghesi ORDER BY ten_nghesi";
        try(Connection c=DBConnect.getConnection(); PreparedStatement p=c.prepareStatement(q); ResultSet r=p.executeQuery()){while(r.next())x.add(map(r));} return x;
    }
    public NgheSi findById(int id) throws SQLException {
        String q="SELECT * FROM nghesi WHERE id=?"; try(Connection c=DBConnect.getConnection(); PreparedStatement p=c.prepareStatement(q)){p.setInt(1,id);try(ResultSet r=p.executeQuery()){return r.next()?map(r):null;}}
    }
    public void insert(NgheSi n) throws SQLException {String q="INSERT INTO nghesi(ten_nghesi,quoc_gia,tieu_su,anh) VALUES(?,?,?,?)";try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setString(1,n.getTenNgheSi());p.setString(2,n.getQuocGia());p.setString(3,n.getTieuSu());p.setString(4,n.getAnh());p.executeUpdate();}}
    public void update(NgheSi n) throws SQLException {String q="UPDATE nghesi SET ten_nghesi=?,quoc_gia=?,tieu_su=?,anh=? WHERE id=?";try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setString(1,n.getTenNgheSi());p.setString(2,n.getQuocGia());p.setString(3,n.getTieuSu());p.setString(4,n.getAnh());p.setInt(5,n.getId());p.executeUpdate();}}
    public void delete(int id) throws SQLException {try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("DELETE FROM nghesi WHERE id=?")){p.setInt(1,id);p.executeUpdate();}}
    public int countBaiHat(int id)throws SQLException{return count("SELECT COUNT(*) FROM baihat WHERE nghesi_id=?",id);}
    private int count(String q,int id)throws SQLException{try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setInt(1,id);try(ResultSet r=p.executeQuery()){r.next();return r.getInt(1);}}}
    public List<BaiHat> listBaiHatByNgheSi(int id)throws SQLException{List<BaiHat>x=new ArrayList<>();String q="SELECT b.*,t.ten_theloai FROM baihat b JOIN theloai t ON t.id=b.theloai_id WHERE b.nghesi_id=? ORDER BY b.ten_baihat";try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setInt(1,id);try(ResultSet r=p.executeQuery()){while(r.next()){BaiHat b=new BaiHat();b.setId(r.getInt("id"));b.setTenBaiHat(r.getString("ten_baihat"));b.setTheloaiId(r.getInt("theloai_id"));b.setTenTheLoai(r.getString("ten_theloai"));b.setLinkNghe(r.getString("link_nghe"));x.add(b);}}}return x;}
    public List<Album> listAlbumByNgheSi(int id) throws SQLException {
        List<Album> albums = new ArrayList<>();
        String sql = "SELECT id, ten_album, nam_phat_hanh, anh_bia FROM album WHERE nghesi_id=? ORDER BY ten_album";
        try (Connection con = DBConnect.getConnection(); PreparedStatement stmt = con.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rows = stmt.executeQuery()) {
                while (rows.next()) {
                    Album album = new Album();
                    album.setId(rows.getInt("id"));
                    album.setTenAlbum(rows.getString("ten_album"));
                    album.setNghesiId(id);
                    album.setAnhBia(rows.getString("anh_bia"));
                    album.setNamPhatHanh(rows.getObject("nam_phat_hanh", Integer.class));
                    albums.add(album);
                }
            }
        }
        return albums;
    }
}
