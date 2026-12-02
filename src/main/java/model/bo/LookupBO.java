package model.bo;

import model.bean.Album;
import model.bean.NgheSi;
import model.bean.TheLoai;
import model.dao.LookupDAO;

import java.sql.SQLException;
import java.util.List;

/** BO DUNG CHUNG, CHI DOC - lop mau ve cach viet BO: Servlet goi BO, BO goi DAO. */
public class LookupBO {
    private final LookupDAO dao = new LookupDAO();

    public List<TheLoai> allTheLoai() throws SQLException { return dao.allTheLoai(); }
    public List<NgheSi> allNgheSi()   throws SQLException { return dao.allNgheSi(); }
    public List<Album> allAlbum()     throws SQLException { return dao.allAlbum(); }
}
