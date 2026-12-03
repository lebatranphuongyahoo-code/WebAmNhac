-- Chạy sau khi tạo lược đồ. Chọn database bằng phpMyAdmin hoặc tùy chọn --database.
-- Nạp lại được. Không xóa dữ liệu, không thay tài khoản, lượt xem hay yêu thích.
-- Thể loại là nhãn phân loại của thư viện. Giữ NULL cho năm sáng tác chưa xác minh.
-- Đối chiếu album và bài hát: https://www.edsheeran.com/music
-- https://en.wikipedia.org/wiki/%C3%B7_(album)
-- https://en.wikipedia.org/wiki/Parachutes_(Coldplay_album)
-- https://en.wikipedia.org/wiki/A_Rush_of_Blood_to_the_Head
-- https://en.wikipedia.org/wiki/21_(Adele_album)
-- https://vi.wikipedia.org/wiki/Ho%C3%A0ng_(album)
SET NAMES utf8mb4;

CREATE TEMPORARY TABLE demo_artist (
  name VARCHAR(100) PRIMARY KEY,
  legacy_name VARCHAR(100),
  country VARCHAR(50) NOT NULL,
  bio TEXT NOT NULL,
  seed_bio TEXT,
  artist_id INT
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO demo_artist (name, legacy_name, country, bio, seed_bio) VALUES
 ('Sơn Tùng M-TP', 'Son Tung M-TP', 'Việt Nam', 'Sơn Tùng M-TP là ca sĩ, nhạc sĩ pop đến từ Thái Bình. Âm nhạc của anh kết hợp giai điệu pop với yếu tố điện tử và hip-hop. Lạc trôi và Chạy ngay đi là hai ca khúc tiêu biểu.', 'Ca si, nhac si noi tieng cua nhac pop Viet.'),
 ('Đen Vâu', 'Den Vau', 'Việt Nam', 'Đen Vâu là rapper Việt Nam. Các ca khúc của anh thường kể chuyện từ những trải nghiệm đời thường bằng lối viết gần gũi. Đưa nhau đi trốn và Mang tiền về cho mẹ là hai ví dụ.', 'Rapper Viet Nam, tac gia nhieu ban hit.'),
 ('Hoàng Thùy Linh', 'Hoang Thuy Linh', 'Việt Nam', 'Hoàng Thùy Linh là ca sĩ Việt Nam. Album Hoàng kết hợp nhạc pop đương đại với chất liệu văn học và văn hóa dân gian, thể hiện rõ qua Để Mị nói cho mà nghe.', 'Ca si pha tron pop va chat lieu dan gian.'),
 ('Ed Sheeran', NULL, 'Anh', 'Ed Sheeran là ca sĩ kiêm nhạc sĩ người Anh. Anh thường kết hợp guitar acoustic, lối kể chuyện và giai điệu pop. Album ÷ (Divide) có các ca khúc như Shape of You và Perfect.', 'Ca si - nhac si nguoi Anh.'),
 ('Coldplay', NULL, 'Anh', 'Coldplay là ban nhạc rock thành lập tại London. Parachutes và A Rush of Blood to the Head là hai album đầu trong sự nghiệp của nhóm, với các ca khúc như Yellow và The Scientist.', 'Ban nhac rock/pop noi tieng the gioi.'),
 ('Thùy Chi', NULL, 'Việt Nam', 'Thùy Chi là ca sĩ Việt Nam, được biết đến với giọng hát trong trẻo và các bản nhạc nhẹ như Giấc mơ trưa và Xe đạp.', 'Ca sĩ nhạc nhẹ Việt Nam, giọng hát trong trẻo.'),
 ('Min', NULL, 'Việt Nam', 'Min là ca sĩ Việt Nam hoạt động trong dòng nhạc pop. Có em chờ và Vì yêu cứ đâm đầu là những ca khúc tiêu biểu trong các sản phẩm solo và hợp tác của cô.', 'Ca sĩ Việt Nam.'),
 ('Adele', NULL, 'Anh', 'Adele là ca sĩ kiêm nhạc sĩ người Anh, nổi bật với giọng hát giàu biểu cảm và âm hưởng soul. Album 21 gồm Rolling in the Deep và Someone Like You.', NULL);

CREATE TEMPORARY TABLE demo_album (
  title VARCHAR(150) NOT NULL,
  artist VARCHAR(100) NOT NULL,
  release_year INT NOT NULL
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO demo_album VALUES
 ('Divide', 'Ed Sheeran', 2017),
 ('Parachutes', 'Coldplay', 2000),
 ('A Rush of Blood to the Head', 'Coldplay', 2002),
 ('21', 'Adele', 2011),
 ('Hoàng', 'Hoàng Thùy Linh', 2019);

CREATE TEMPORARY TABLE demo_song (
  title VARCHAR(150) NOT NULL,
  artist VARCHAR(100) NOT NULL,
  album VARCHAR(150),
  genre VARCHAR(100) NOT NULL,
  seconds INT,
  video CHAR(11)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO demo_song VALUES
 ('Lạc trôi', 'Sơn Tùng M-TP', NULL, 'Pop', NULL, 'Llw9Q6akRo4'),
 ('Hãy trao cho anh', 'Sơn Tùng M-TP', NULL, 'Pop', NULL, 'knW7-x7Y7RE'),
 ('Chạy ngay đi', 'Sơn Tùng M-TP', NULL, 'Pop', NULL, '32sYGCOYJUM'),
 ('Chúng ta không thuộc về nhau', 'Sơn Tùng M-TP', NULL, 'Pop', NULL, NULL),
 ('Mang tiền về cho mẹ', 'Đen Vâu', NULL, 'Rap', NULL, 'UVbv-PJXm14'),
 ('Đưa nhau đi trốn', 'Đen Vâu', NULL, 'Rap', NULL, NULL),
 ('Để Mị nói cho mà nghe', 'Hoàng Thùy Linh', 'Hoàng', 'Pop', NULL, NULL),
 ('Tứ phủ', 'Hoàng Thùy Linh', 'Hoàng', 'Pop', NULL, NULL),
 ('Duyên âm', 'Hoàng Thùy Linh', 'Hoàng', 'Pop', NULL, NULL),
 ('Giấc mơ trưa', 'Thùy Chi', NULL, 'Ballad', NULL, NULL),
 ('Xe đạp', 'Thùy Chi', NULL, 'Ballad', NULL, NULL),
 ('Có em chờ', 'Min', NULL, 'Pop', NULL, NULL),
 ('Vì yêu cứ đâm đầu', 'Min', NULL, 'Pop', NULL, NULL),
 ('Shape of You', 'Ed Sheeran', 'Divide', 'Pop', 233, 'JGwWNGJdvx8'),
 ('Castle on the Hill', 'Ed Sheeran', 'Divide', 'Pop', 261, '7Qp5vcuMIlk'),
 ('Galway Girl', 'Ed Sheeran', 'Divide', 'Pop', 170, '87gWaABqGYs'),
 ('Perfect', 'Ed Sheeran', 'Divide', 'Ballad', 263, '2Vv-BfVoq4g'),
 ('Happier', 'Ed Sheeran', 'Divide', 'Pop', 207, NULL),
 ('Yellow', 'Coldplay', 'Parachutes', 'Rock', 269, 'yKNxeF4KMsY'),
 ('Shiver', 'Coldplay', 'Parachutes', 'Rock', 300, NULL),
 ('Trouble', 'Coldplay', 'Parachutes', 'Rock', 270, NULL),
 ('In My Place', 'Coldplay', 'A Rush of Blood to the Head', 'Rock', 228, NULL),
 ('Clocks', 'Coldplay', 'A Rush of Blood to the Head', 'Rock', 307, 'd020hcWA_Wg'),
 ('The Scientist', 'Coldplay', 'A Rush of Blood to the Head', 'Rock', 309, 'RB-RcX5DS5A'),
 ('Rolling in the Deep', 'Adele', '21', 'Pop', 228, 'rYEDA3JcQqw'),
 ('Someone Like You', 'Adele', '21', 'Ballad', 285, 'hLQl3WQQoQ0'),
 ('Set Fire to the Rain', 'Adele', '21', 'Pop', 242, NULL),
 ('Turning Tables', 'Adele', '21', 'Ballad', 250, NULL);

START TRANSACTION;

INSERT INTO nghesi (ten_nghesi, quoc_gia, tieu_su)
SELECT d.name, d.country, d.bio
FROM demo_artist d
WHERE NOT EXISTS (
  SELECT 1 FROM nghesi n WHERE n.ten_nghesi IN (d.name, d.legacy_name)
);

UPDATE demo_artist d
SET d.artist_id = (
  SELECT n.id FROM nghesi n
  WHERE n.ten_nghesi IN (d.name, d.legacy_name)
  ORDER BY (BINARY n.ten_nghesi = BINARY d.name) DESC, n.id LIMIT 1
);

-- Chỉ làm giàu tiểu sử còn trống hoặc vẫn nguyên như seed cũ.
UPDATE nghesi n JOIN demo_artist d ON n.id = d.artist_id
SET n.tieu_su = d.bio,
    n.quoc_gia = CASE WHEN COALESCE(TRIM(n.quoc_gia), '') IN ('', 'Viet Nam') THEN d.country ELSE n.quoc_gia END
WHERE COALESCE(TRIM(n.tieu_su), '') = '' OR BINARY n.tieu_su = BINARY d.seed_bio;

INSERT INTO album (ten_album, nghesi_id, nam_phat_hanh)
SELECT a.title, d.artist_id, a.release_year
FROM demo_album a JOIN demo_artist d ON a.artist = d.name
WHERE NOT EXISTS (
  SELECT 1 FROM album existing WHERE existing.nghesi_id = d.artist_id AND existing.ten_album = a.title
);

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, thoi_luong, link_nghe)
SELECT s.title, d.artist_id,
       (SELECT MIN(a.id) FROM album a WHERE a.nghesi_id = d.artist_id AND a.ten_album = s.album),
       t.id, s.seconds,
       CONCAT('https://www.youtube.com/embed/', s.video)
FROM demo_song s
JOIN demo_artist d ON s.artist = d.name
JOIN theloai t ON s.genre = t.ten_theloai
WHERE NOT EXISTS (
  SELECT 1 FROM baihat existing WHERE existing.nghesi_id = d.artist_id AND existing.ten_baihat = s.title
);

-- Chỉ bổ sung video cho bài đã có mà chưa có đường dẫn.
UPDATE baihat b
JOIN demo_artist d ON b.nghesi_id = d.artist_id
JOIN demo_song s ON s.artist = d.name AND s.title = b.ten_baihat
SET b.link_nghe = CONCAT('https://www.youtube.com/embed/', s.video)
WHERE s.video IS NOT NULL AND COALESCE(TRIM(b.link_nghe), '') = '';

COMMIT;

DROP TEMPORARY TABLE demo_song, demo_album, demo_artist;