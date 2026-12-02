package model.dao;

import model.bean.Album;
import model.bean.NgheSi;
import model.bean.TheLoai;
import model.utils.DBConnect;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * DAO DUNG CHUNG, CHI DOC: lay danh sach the loai / nghe si / album de do vao o chon (dropdown).
 * Cho phep TV2 (form bai hat) khong phai cho TV3 lam xong NgheSiDAO/AlbumDAO/TheLoaiDAO.
 * Viec THEM/SUA/XOA cac bang nay thuoc TV3 (trong NgheSiDAO, AlbumDAO, TheLoaiDAO rieng).
 */
public class LookupDAO {

    public List<TheLoai> allTheLoai() throws SQLException {
        List<TheLoai> list = new ArrayList<>();
        String sql = "SELECT id, ten_theloai, mo_ta FROM theloai ORDER BY ten_theloai";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                TheLoai t = new TheLoai();
                t.setId(rs.getInt("id"));
                t.setTenTheLoai(rs.getString("ten_theloai"));
                t.setMoTa(rs.getString("mo_ta"));
                list.add(t);
            }
        }
        return list;
    }

    public List<NgheSi> allNgheSi() throws SQLException {
        List<NgheSi> list = new ArrayList<>();
        String sql = "SELECT id, ten_nghesi, quoc_gia, tieu_su, anh FROM nghesi ORDER BY ten_nghesi";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                NgheSi n = new NgheSi();
                n.setId(rs.getInt("id"));
                n.setTenNgheSi(rs.getString("ten_nghesi"));
                n.setQuocGia(rs.getString("quoc_gia"));
                n.setTieuSu(rs.getString("tieu_su"));
                n.setAnh(rs.getString("anh"));
                list.add(n);
            }
        }
        return list;
    }

    public List<Album> allAlbum() throws SQLException {
        List<Album> list = new ArrayList<>();
        String sql = "SELECT a.id, a.ten_album, a.nghesi_id, a.nam_phat_hanh, a.anh_bia, n.ten_nghesi "
                   + "FROM album a JOIN nghesi n ON n.id = a.nghesi_id ORDER BY a.ten_album";
        try (Connection con = DBConnect.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Album a = new Album();
                a.setId(rs.getInt("id"));
                a.setTenAlbum(rs.getString("ten_album"));
                a.setNghesiId(rs.getInt("nghesi_id"));
                int nam = rs.getInt("nam_phat_hanh");
                a.setNamPhatHanh(rs.wasNull() ? null : nam);
                a.setAnhBia(rs.getString("anh_bia"));
                a.setTenNgheSi(rs.getString("ten_nghesi"));
                list.add(a);
            }
        }
        return list;
    }
}
