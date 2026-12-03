package model.bo;

import model.bean.BaiHat;
import model.dao.BaiHatDAO;
import model.dao.AlbumDAO;
import model.dao.NgheSiDAO;
import model.dao.TheLoaiDAO;
import java.nio.charset.StandardCharsets;
import java.time.Year;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Pattern;

public class BaiHatBO {
    private final BaiHatDAO dao = new BaiHatDAO();
    // Giữ định dạng lời cũ, dùng tiêu đề có dòng riêng cho bản ghi có giới thiệu.
    private static final String INTRO_HEADER = "Giới thiệu:\n";
    private static final String LYRICS_SEPARATOR = "\n\nLời bài hát:\n";
    private static final Pattern LEGACY_LYRICS_PLACEHOLDER = Pattern.compile(
            "(?iu)l[oờ]i b[aà]i h[aá]t \\(m[aẫ]u\\)\\.*");
    private static final Pattern YOUTUBE = Pattern.compile(
            "https://(?:(?:www\\.)?youtube\\.com/(?:embed/|watch\\?v=)|youtu\\.be/|www\\.youtube-nocookie\\.com/embed/)([A-Za-z0-9_-]{11})(?:[?&#][^\\s]*)?");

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
        BaiHat song = dao.findById(id);
        if (song != null) song.setLinkNghe(normalizeVideo(song.getLinkNghe()));
        return song;
    }

    public BaiHat find(int id) throws Exception { return dao.findById(id); }
    public int countAll() throws Exception { return dao.countAll(); }
    public boolean isFavorite(int userId, int id) throws Exception { return dao.isFavorite(userId, id); }
    public int insert(BaiHat b) throws Exception { return dao.insert(b); }
    public boolean update(BaiHat b) throws Exception { return dao.update(b); }
    public boolean delete(int id) throws Exception { return dao.delete(id); }

    public record NoiDung(String gioiThieu, String loi) {}

    public NoiDung readContent(String text) {
        if (text == null || text.isBlank() || LEGACY_LYRICS_PLACEHOLDER.matcher(text.strip()).matches()) {
            return new NoiDung("", "");
        }
        if (!text.startsWith(INTRO_HEADER)) return new NoiDung("", text);
        String content = text.substring(INTRO_HEADER.length());
        int separator = content.indexOf(LYRICS_SEPARATOR);
        if (separator < 0) return new NoiDung(content, "");
        return new NoiDung(content.substring(0, separator), content.substring(separator + LYRICS_SEPARATOR.length()));
    }

    public void setContent(BaiHat song, String introduction, String lyrics, List<String> errors) {
        String intro = introduction == null ? "" : introduction.strip().replace("\r\n", "\n").replace('\r', '\n');
        String words = lyrics == null || lyrics.isBlank() ? "" : lyrics;
        if (intro.length() > 2000) errors.add("Giới thiệu bài hát tối đa 2.000 ký tự.");
        if (intro.lines().anyMatch("Lời bài hát:"::equals)) {
            errors.add("Bỏ dòng tiêu đề ‘Lời bài hát:’ khỏi phần giới thiệu.");
        }
        String text = words;
        if (!intro.isEmpty() || words.startsWith(INTRO_HEADER)) {
            text = INTRO_HEADER + intro + (words.isEmpty() ? "" : LYRICS_SEPARATOR + words);
        }
        if (text.getBytes(StandardCharsets.UTF_8).length > 65535) errors.add("Nội dung bài hát vượt quá dung lượng cho phép.");
        song.setLoiBaiHat(text.isEmpty() ? null : text);
    }

    public List<String> validate(BaiHat b) throws Exception {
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
        String video = normalizeVideo(b.getLinkNghe());
        if (video == null && b.getLinkNghe() != null && !b.getLinkNghe().isBlank()) {
            e.add("Nhập đường dẫn tới một video YouTube hợp lệ.");
        } else {
            b.setLinkNghe(video);
        }
        if (!e.isEmpty()) return e;
        if (new NgheSiDAO().findById(b.getNghesiId()) == null) e.add("Nghệ sĩ không còn tồn tại.");
        if (new TheLoaiDAO().findById(b.getTheloaiId()) == null) e.add("Thể loại không còn tồn tại.");
        if (b.getAlbumId() != null) {
            var album = new AlbumDAO().findById(b.getAlbumId());
            if (album == null || album.getNghesiId() != b.getNghesiId()) {
                e.add("Album phải thuộc nghệ sĩ của bài hát.");
            }
        }
        return e;
    }

    private String normalizeVideo(String raw) {
        if (raw == null || raw.length() > 255) return null;
        var match = YOUTUBE.matcher(raw.trim());
        return match.matches() ? "https://www.youtube-nocookie.com/embed/" + match.group(1) : null;
    }

    public List<BaiHat> search(String q) throws Exception {
        if (q == null || q.trim().isEmpty()) return new ArrayList<>();
        q = q.trim();
        if (q.length() > 100) q = q.substring(0, 100);
        return dao.search(q);
    }
}
