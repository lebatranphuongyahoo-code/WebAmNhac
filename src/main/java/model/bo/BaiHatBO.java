package model.bo;

import model.bean.BaiHat;
import model.dao.BaiHatDAO;
import java.sql.SQLException;
import java.time.Year;
import java.util.ArrayList;
import java.util.List;

public class BaiHatBO {
    private final BaiHatDAO dao = new BaiHatDAO();

    public static class Page {
        private final List<BaiHat> items; private final int page, totalPages, total;
        public Page(List<BaiHat> i, int p, int tp, int t) { items=i; page=p; totalPages=tp; total=t; }
        public List<BaiHat> getItems() { return items; }
        public int getPage() { return page; }
        public int getTotalPages() { return totalPages; }
        public int getTotal() { return total; }
    }

    public Page list(int page, int size, Integer genre) throws Exception {
        return list(page, size, genre, null);
    }

    /** Loc dong thoi theo the loai VA nghe si (trong so hai cai deu duoc phep null). */
    public Page list(int page, int size, Integer genre, Integer nghesi) throws Exception {
        int total = dao.count(genre, nghesi);
        int pages = Math.max(1, (total + size - 1) / size);
        int p = Math.max(1, Math.min(page, pages));
        return new Page(dao.list(p, size, genre, nghesi), p, pages, total);
    }

    public BaiHat findDetail(int id) throws Exception {
        if (id <= 0) return null;
        dao.tangLuotNghe(id);
        return dao.findById(id);
    }

    public BaiHat find(int id) throws Exception { return dao.findById(id); }
    public int countAll() throws Exception { return dao.countAll(); }
    public boolean isFavorite(int userId, int id) throws Exception { return dao.isFavorite(userId, id); }
    public int insert(BaiHat b) throws Exception { return dao.insert(b); }
    public boolean update(BaiHat b) throws Exception { return dao.update(b); }
    /** Tra null neu xoa thanh cong; nguoc lai tra thong bao loi bang tieng Viet cho nguoi dung. */
    public String delete(int id) {
        try {
            if (id <= 0) return "Mã bài hát không hợp lệ.";
            return dao.delete(id) ? null : "Không tìm thấy bài hát để xóa.";
        } catch (SQLException e) {
            return "Không xóa được bài hát vì còn dữ liệu liên quan.";
        }
    }

    public List<String> validate(BaiHat b) {
        List<String> e = new ArrayList<>();
        String name = b.getTenBaiHat() == null ? "" : b.getTenBaiHat().trim();
        b.setTenBaiHat(name);
        if (name.isEmpty()) e.add("Tên bài hát không được để trống.");
        if (name.length() > 150) e.add("Tên bài hát tối đa 150 ký tự.");
        if (b.getNghesiId() <= 0) e.add("Vui lòng chọn nghệ sĩ.");
        if (b.getTheloaiId() <= 0) e.add("Vui lòng chọn thể loại.");
        if (b.getNamSangTac() != null && (b.getNamSangTac() < 1900 || b.getNamSangTac() > Year.now().getValue() + 1))
            e.add("Năm sáng tác không hợp lệ.");
        if (b.getThoiLuong() != null && b.getThoiLuong() < 0) e.add("Thời lượng phải lớn hơn hoặc bằng 0.");
        if (b.getLinkNghe() != null && !b.getLinkNghe().trim().isEmpty()) {
            String l = b.getLinkNghe().trim();
            if (l.startsWith("https://www.youtube.com/watch?v=")) l = "https://www.youtube.com/embed/" + l.substring(l.indexOf("v=") + 2).split("&")[0];
            else if (l.startsWith("https://youtu.be/")) l = "https://www.youtube.com/embed/" + l.substring(17).split("[?&]")[0];
            b.setLinkNghe(l);
            if (!(l.startsWith("https://www.youtube.com/embed/") || l.startsWith("https://www.youtube-nocookie.com/embed/")))
                e.add("Link nghe phải là link YouTube embed.");
        } else b.setLinkNghe(null);
        return e;
    }

    public List<BaiHat> search(String q) throws Exception {
        if (q == null || q.trim().isEmpty()) return new ArrayList<>();
        q = q.trim();
        if (q.length() > 100) q = q.substring(0, 100);
        return dao.search(q);
    }
}
