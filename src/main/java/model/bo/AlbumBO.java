package model.bo;

import model.bean.Album;
import model.dao.AlbumDAO;
import model.dao.NgheSiDAO;

import java.time.Year;
import java.util.ArrayList;
import java.util.List;

public class AlbumBO {
    private final AlbumDAO dao = new AlbumDAO();

    public List<Album> list() throws Exception { return dao.list(); }

    public Album findById(int id) throws Exception { return dao.findById(id); }

    public List<String> save(Album album) {
        List<String> errors = new ArrayList<>();
        if (album.getTenAlbum() == null || album.getTenAlbum().trim().isEmpty()) {
            errors.add("Tên album không được trống");
        } else if (album.getTenAlbum().length() > 150) {
            errors.add("Tên album tối đa 150 ký tự");
        }
        if (album.getNamPhatHanh() != null
                && (album.getNamPhatHanh() < 1900 || album.getNamPhatHanh() > Year.now().getValue() + 1)) {
            errors.add("Năm phát hành không hợp lệ");
        }
        try {
            if (!errors.isEmpty()) return errors;
            if (new NgheSiDAO().findById(album.getNghesiId()) == null) {
                errors.add("Nghệ sĩ không tồn tại");
            }
            if (errors.isEmpty()) {
                if (album.getId() == 0) dao.insert(album);
                else dao.update(album);
            }
        } catch (Exception e) {
            errors.add("Không thể lưu album");
        }
        return errors;
    }

    public String delete(int id) {
        try {
            dao.delete(id);
            return null;
        } catch (Exception e) {
            return "Không xóa được album";
        }
    }
}
