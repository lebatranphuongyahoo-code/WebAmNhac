package model.bo;

import model.bean.TheLoai;
import model.dao.TheLoaiDAO;

import java.util.ArrayList;
import java.util.List;

public class TheLoaiBO {
    private final TheLoaiDAO dao = new TheLoaiDAO();

    public List<TheLoai> list() throws Exception { return dao.list(); }

    public TheLoai findById(int id) throws Exception { return dao.findById(id); }

    public List<String> save(TheLoai genre) {
        List<String> errors = new ArrayList<>();
        if (genre.getTenTheLoai() == null || genre.getTenTheLoai().trim().isEmpty()) {
            errors.add("Tên thể loại không được trống");
        } else if (genre.getTenTheLoai().length() > 100) {
            errors.add("Tên thể loại tối đa 100 ký tự");
        }
        if (genre.getMoTa() != null && genre.getMoTa().length() > 255) {
            errors.add("Mô tả tối đa 255 ký tự");
        }
        try {
            if (errors.isEmpty()) {
                if (genre.getId() == 0) dao.insert(genre);
                else dao.update(genre);
            }
        } catch (Exception e) {
            errors.add("Tên thể loại đã tồn tại hoặc dữ liệu không hợp lệ");
        }
        return errors;
    }

    public String delete(int id) {
        try {
            if (dao.countBaiHat(id) > 0) return "Không xóa được vì còn bài hát thuộc thể loại này";
            dao.delete(id);
            return null;
        } catch (Exception e) {
            return "Không xóa được thể loại";
        }
    }
}
