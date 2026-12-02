package model.dao;
import model.bean.Album;import model.utils.DBConnect;import java.sql.*;import java.util.*;
public class AlbumDAO{
 private Album map(ResultSet r)throws SQLException{Album a=new Album();a.setId(r.getInt("id"));a.setTenAlbum(r.getString("ten_album"));a.setNghesiId(r.getInt("nghesi_id"));int y=r.getInt("nam_phat_hanh");a.setNamPhatHanh(r.wasNull()?null:y);a.setAnhBia(r.getString("anh_bia"));try{a.setTenNgheSi(r.getString("ten_nghesi"));}catch(SQLException e){}return a;}
 public List<Album> list()throws SQLException{List<Album>x=new ArrayList<>();String q="SELECT a.*,n.ten_nghesi FROM album a JOIN nghesi n ON n.id=a.nghesi_id ORDER BY a.ten_album";try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q);ResultSet r=p.executeQuery()){while(r.next())x.add(map(r));}return x;}
 public Album findById(int id)throws SQLException{try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("SELECT a.*,n.ten_nghesi FROM album a JOIN nghesi n ON n.id=a.nghesi_id WHERE a.id=?")){p.setInt(1,id);try(ResultSet r=p.executeQuery()){return r.next()?map(r):null;}}}
 public void insert(Album a)throws SQLException{save(a,false);} public void update(Album a)throws SQLException{save(a,true);}
 private void save(Album a,boolean u)throws SQLException{String q=u?"UPDATE album SET ten_album=?,nghesi_id=?,nam_phat_hanh=?,anh_bia=? WHERE id=?":"INSERT INTO album(ten_album,nghesi_id,nam_phat_hanh,anh_bia) VALUES(?,?,?,?)";try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setString(1,a.getTenAlbum());p.setInt(2,a.getNghesiId());if(a.getNamPhatHanh()==null)p.setNull(3,Types.INTEGER);else p.setInt(3,a.getNamPhatHanh());p.setString(4,a.getAnhBia());if(u)p.setInt(5,a.getId());p.executeUpdate();}}
 public void delete(int id)throws SQLException{try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("DELETE FROM album WHERE id=?")){p.setInt(1,id);p.executeUpdate();}}
}
