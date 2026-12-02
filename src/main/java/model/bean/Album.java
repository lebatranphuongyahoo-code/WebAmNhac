package model.bean;

/** Bean: album. tenNgheSi la cot JOIN de hien thi (khong co trong bang album). */
public class Album {
    private int id;
    private String tenAlbum;
    private int nghesiId;
    private Integer namPhatHanh;     // co the null
    private String anhBia;
    private String tenNgheSi;        // JOIN nghesi

    public Album() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTenAlbum() { return tenAlbum; }
    public void setTenAlbum(String tenAlbum) { this.tenAlbum = tenAlbum; }
    public int getNghesiId() { return nghesiId; }
    public void setNghesiId(int nghesiId) { this.nghesiId = nghesiId; }
    public Integer getNamPhatHanh() { return namPhatHanh; }
    public void setNamPhatHanh(Integer namPhatHanh) { this.namPhatHanh = namPhatHanh; }
    public String getAnhBia() { return anhBia; }
    public void setAnhBia(String anhBia) { this.anhBia = anhBia; }
    public String getTenNgheSi() { return tenNgheSi; }
    public void setTenNgheSi(String tenNgheSi) { this.tenNgheSi = tenNgheSi; }
}
