package model.bean;

/** Bean: nghe si. Chi chua du lieu (private + get/set). */
public class NgheSi {
    private int id;
    private String tenNgheSi;
    private String quocGia;
    private String tieuSu;
    private String anh;          // ten file anh trong /assets/img/

    public NgheSi() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTenNgheSi() { return tenNgheSi; }
    public void setTenNgheSi(String tenNgheSi) { this.tenNgheSi = tenNgheSi; }
    public String getQuocGia() { return quocGia; }
    public void setQuocGia(String quocGia) { this.quocGia = quocGia; }
    public String getTieuSu() { return tieuSu; }
    public void setTieuSu(String tieuSu) { this.tieuSu = tieuSu; }
    public String getAnh() { return anh; }
    public void setAnh(String anh) { this.anh = anh; }
}
