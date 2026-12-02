package model.bo;

import model.bean.Album;
import model.bean.BaiHat;
import model.bean.NgheSi;
import model.dao.NgheSiDAO;

import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class NgheSiBO {
    private final NgheSiDAO dao = new NgheSiDAO();

    public List<NgheSi> list() throws SQLException { return dao.list(); }

    public List<NgheSi> search(String query) throws SQLException {
        if (query == null || query.isBlank()) return List.of();
        String keyword = query.trim();
        return new model.dao.NgheSiSearchDAO().searchNgheSi(keyword.substring(0, Math.min(keyword.length(), 100)));
    }
    public NgheSi findById(int id) throws SQLException { return dao.findById(id); }
    public List<BaiHat> baiHat(int id) throws SQLException { return dao.listBaiHatByNgheSi(id); }
    public List<Album> album(int id) throws SQLException { return dao.listAlbumByNgheSi(id); }

    public List<String> save(NgheSi n) {
        List<String> errors = new ArrayList<>();
        if (n.getTenNgheSi() == null || n.getTenNgheSi().trim().isEmpty()) errors.add("Tên nghệ sĩ không được trống");
        else if (n.getTenNgheSi().trim().length() > 100) errors.add("Tên nghệ sĩ tối đa 100 ký tự");
        if (n.getQuocGia() != null && n.getQuocGia().length() > 50) errors.add("Quốc gia tối đa 50 ký tự");
        if (errors.isEmpty()) try { if (n.getId() == 0) dao.insert(n); else dao.update(n); }
        catch (SQLException e) { errors.add("Không thể lưu nghệ sĩ"); }
        return errors;
    }

    public String delete(int id) {
        try {
            if (dao.countBaiHat(id) > 0 || !dao.listAlbumByNgheSi(id).isEmpty()) return "Không xóa được vì nghệ sĩ còn dữ liệu liên quan";
            dao.delete(id); return null;
        } catch (SQLException e) { return "Không xóa được nghệ sĩ"; }
    }
}
