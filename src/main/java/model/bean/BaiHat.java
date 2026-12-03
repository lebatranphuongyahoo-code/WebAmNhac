package model.bean;

import java.time.LocalDateTime;

/**
 * Bean: bai hat (bang trung tam). DUNG CHUNG ca 3 thanh vien - KHONG tu y sua.
 * Cac cot tenNgheSi / tenAlbum / tenTheLoai la cot JOIN de hien thi, khong nam trong bang baihat.
 * albumId va cac so nguyen co the NULL => dung Integer.
 */
public class BaiHat {
    private int id;
    private String tenBaiHat;
    private int nghesiId;
    private Integer albumId;
    private int theloaiId;
    private Integer namSangTac;
    private Integer thoiLuong;       // giay
    private String loiBaiHat;
    private String linkNghe;         // link YouTube embed
    private int luotNghe;
    private LocalDateTime createdAt;

    // cot JOIN
    private String tenNgheSi;
    private String tenAlbum;
    private String tenTheLoai;

    public BaiHat() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTenBaiHat() { return tenBaiHat; }
    public void setTenBaiHat(String tenBaiHat) { this.tenBaiHat = tenBaiHat; }
    public int getNghesiId() { return nghesiId; }
    public void setNghesiId(int nghesiId) { this.nghesiId = nghesiId; }
    public Integer getAlbumId() { return albumId; }
    public void setAlbumId(Integer albumId) { this.albumId = albumId; }
    public int getTheloaiId() { return theloaiId; }
    public void setTheloaiId(int theloaiId) { this.theloaiId = theloaiId; }
    public Integer getNamSangTac() { return namSangTac; }
    public void setNamSangTac(Integer namSangTac) { this.namSangTac = namSangTac; }
    public Integer getThoiLuong() { return thoiLuong; }
    public void setThoiLuong(Integer thoiLuong) { this.thoiLuong = thoiLuong; }
    public String getLoiBaiHat() { return loiBaiHat; }
    public void setLoiBaiHat(String loiBaiHat) { this.loiBaiHat = loiBaiHat; }
    public String getLinkNghe() { return linkNghe; }
    public void setLinkNghe(String linkNghe) { this.linkNghe = linkNghe; }
    public int getLuotNghe() { return luotNghe; }
    public void setLuotNghe(int luotNghe) { this.luotNghe = luotNghe; }
    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
    public String getTenNgheSi() { return tenNgheSi; }
    public void setTenNgheSi(String tenNgheSi) { this.tenNgheSi = tenNgheSi; }
    public String getTenAlbum() { return tenAlbum; }
    public void setTenAlbum(String tenAlbum) { this.tenAlbum = tenAlbum; }
    public String getTenTheLoai() { return tenTheLoai; }
    public void setTenTheLoai(String tenTheLoai) { this.tenTheLoai = tenTheLoai; }

    /** Tien ich cho JSP: "4:30". */
    public String getThoiLuongText() {
        if (thoiLuong == null) return "";
        return (thoiLuong / 60) + ":" + String.format("%02d", thoiLuong % 60);
    }
}
