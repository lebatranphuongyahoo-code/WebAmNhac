package model.bo;

import model.bean.BaiHat;
import model.bean.NgheSi;
import model.dao.ThongKeDAO;

import java.sql.SQLException;
import java.util.List;

/** BO thong ke: giu controller khong truy cap DAO truc tiep. */
public class ThongKeBO {
    private final ThongKeDAO dao = new ThongKeDAO();

    public int demNgheSi() throws SQLException { return dao.demNgheSi(); }
    public int demBaiHat() throws SQLException { return dao.demBaiHat(); }
    public int demAlbum() throws SQLException { return dao.demAlbum(); }
    public int demUser() throws SQLException { return dao.demUser(); }
    public int tongLuotNghe() throws SQLException { return dao.tongLuotNghe(); }
    public List<BaiHat> topBaiHatTheoLuotNghe(int limit) throws SQLException { return dao.topBaiHatTheoLuotNghe(limit); }
    public List<BaiHat> baiHatMoiNhat(int limit) throws SQLException { return dao.baiHatMoiNhat(limit); }
    public List<NgheSi> nghesiNoiBat(int limit) throws SQLException { return dao.nghesiNoiBat(limit); }
}
