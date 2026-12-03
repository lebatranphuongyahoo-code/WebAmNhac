package model.bo;

import model.bean.BaiHat;
import model.bean.NgheSi;
import model.dao.ThongKeDAO;

import java.util.List;

/** BO thong ke: giu controller khong truy cap DAO truc tiep. */
public class ThongKeBO {
    private final ThongKeDAO dao = new ThongKeDAO();

    public int demNgheSi() throws Exception { return dao.demNgheSi(); }
    public int demBaiHat() throws Exception { return dao.demBaiHat(); }
    public int demAlbum() throws Exception { return dao.demAlbum(); }
    public int demUser() throws Exception { return dao.demUser(); }
    public int tongLuotNghe() throws Exception { return dao.tongLuotNghe(); }
    public List<BaiHat> topBaiHatTheoLuotNghe(int limit) throws Exception { return dao.topBaiHatTheoLuotNghe(limit); }
    public List<BaiHat> baiHatMoiNhat(int limit) throws Exception { return dao.baiHatMoiNhat(limit); }
    public List<NgheSi> nghesiNoiBat(int limit) throws Exception { return dao.nghesiNoiBat(limit); }
}
