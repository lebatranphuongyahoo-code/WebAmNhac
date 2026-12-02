package model.dao;
import model.bean.TheLoai;import model.utils.DBConnect;import java.sql.*;import java.util.*;
public class TheLoaiDAO{
 private TheLoai map(ResultSet r)throws SQLException{TheLoai t=new TheLoai();t.setId(r.getInt("id"));t.setTenTheLoai(r.getString("ten_theloai"));t.setMoTa(r.getString("mo_ta"));return t;}
 public List<TheLoai> list()throws SQLException{List<TheLoai>x=new ArrayList<>();try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("SELECT * FROM theloai ORDER BY ten_theloai");ResultSet r=p.executeQuery()){while(r.next())x.add(map(r));}return x;}
 public TheLoai findById(int id)throws SQLException{try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("SELECT * FROM theloai WHERE id=?")){p.setInt(1,id);try(ResultSet r=p.executeQuery()){return r.next()?map(r):null;}}}
 public void insert(TheLoai t)throws SQLException{save(t,false);}public void update(TheLoai t)throws SQLException{save(t,true);}
 private void save(TheLoai t,boolean u)throws SQLException{String q=u?"UPDATE theloai SET ten_theloai=?,mo_ta=? WHERE id=?":"INSERT INTO theloai(ten_theloai,mo_ta) VALUES(?,?)";try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement(q)){p.setString(1,t.getTenTheLoai());p.setString(2,t.getMoTa());if(u)p.setInt(3,t.getId());p.executeUpdate();}}
 public void delete(int id)throws SQLException{try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("DELETE FROM theloai WHERE id=?")){p.setInt(1,id);p.executeUpdate();}}
 public int countBaiHat(int id)throws SQLException{try(Connection c=DBConnect.getConnection();PreparedStatement p=c.prepareStatement("SELECT COUNT(*) FROM baihat WHERE theloai_id=?")){p.setInt(1,id);try(ResultSet r=p.executeQuery()){r.next();return r.getInt(1);}}}
}
