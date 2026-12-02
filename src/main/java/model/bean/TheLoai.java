package model.bean;

/** Bean: the loai nhac. Chi chua du lieu (private + get/set). */
public class TheLoai {
    private int id;
    private String tenTheLoai;
    private String moTa;

    public TheLoai() {}

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getTenTheLoai() { return tenTheLoai; }
    public void setTenTheLoai(String tenTheLoai) { this.tenTheLoai = tenTheLoai; }
    public String getMoTa() { return moTa; }
    public void setMoTa(String moTa) { this.moTa = moTa; }
}
