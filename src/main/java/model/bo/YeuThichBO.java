package model.bo;

import model.bean.BaiHat;
import model.dao.YeuThichDAO;

import java.sql.SQLException;
import java.util.List;

public class YeuThichBO {
    private final YeuThichDAO dao = new YeuThichDAO();

    public boolean toggle(int userId, int baihatId) throws SQLException {
        if (dao.isFavorite(userId, baihatId)) {
            dao.remove(userId, baihatId);
            return false;
        }
        dao.add(userId, baihatId);
        return true;
    }

    public List<BaiHat> list(int userId) throws SQLException {
        return dao.listBaiHatByUser(userId);
    }
}
