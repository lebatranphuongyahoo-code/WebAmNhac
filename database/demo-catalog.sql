-- Chạy sau khi tạo lược đồ. Chọn database bằng phpMyAdmin hoặc tùy chọn --database.
-- Nạp lại được. Không xóa dữ liệu, không thay tài khoản, lượt xem hay yêu thích.
-- Thể loại là nhãn phân loại của thư viện. Giữ NULL cho năm sáng tác chưa xác minh.
-- Đối chiếu album và bài hát: https://www.edsheeran.com/music
-- https://en.wikipedia.org/wiki/%C3%B7_(album)
-- https://en.wikipedia.org/wiki/Parachutes_(Coldplay_album)
-- https://en.wikipedia.org/wiki/A_Rush_of_Blood_to_the_Head
-- https://en.wikipedia.org/wiki/21_(Adele_album)
-- https://vi.wikipedia.org/wiki/Ho%C3%A0ng_(album)
-- https://vi.wikipedia.org/wiki/Lamoon
-- Lời gốc thuộc phạm vi công cộng:
-- https://www.scottishpoetrylibrary.org.uk/poem/auld-lang-syne/
-- https://en.wikisource.org/wiki/Rhymes_for_the_Nursery/The_Star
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
 ('Adele', NULL, 'Anh', 'Adele là ca sĩ kiêm nhạc sĩ người Anh, nổi bật với giọng hát giàu biểu cảm và âm hưởng soul. Album 21 gồm Rolling in the Deep và Someone Like You.', NULL),
 ('Lamoon', 'Diễm Hằng Lamoon', 'Việt Nam', 'Lamoon là nghệ danh của Nguyễn Lê Diễm Hằng, sinh năm 2003. Cô hoạt động với vai trò ca sĩ, nhạc sĩ và diễn viên. Cô từng tham gia Vietnam Idol 2023 và Em xinh “say hi” năm 2025. Âm nhạc của Lamoon kết hợp V-pop với những chất liệu dân gian.', 'Ca sĩ Việt Nam.'),
 ('Robert Burns', NULL, 'Scotland', 'Robert Burns (1759–1796) là nhà thơ Scotland. Ông sưu tầm và biên soạn nhiều bài hát truyền thống bằng tiếng Scots. Auld Lang Syne là một trong những tác phẩm được biết đến rộng rãi nhất của ông.', NULL),
 ('Jane Taylor', NULL, 'Anh', 'Jane Taylor (1783–1824) là nhà thơ và tác giả người Anh. Bài thơ The Star của bà xuất hiện trong tập Rhymes for the Nursery năm 1806, rồi được phổ nhạc và được biết đến với tên Twinkle, Twinkle, Little Star.', NULL);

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
  video CHAR(11),
  lyrics TEXT
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO demo_song (title, artist, album, genre, seconds, video) VALUES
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

INSERT INTO demo_song (title, artist, genre, lyrics) VALUES
 ('Auld Lang Syne', 'Robert Burns', 'Truyền thống',
'Should auld acquaintance be forgot,
And never brought to mind?
Should auld acquaintance be forgot,
And auld lang syne!

For auld lang syne, my jo,
For auld lang syne,
We’ll tak a cup o’ kindness yet,
For auld lang syne.

And surely ye’ll be your pint stowp!
And surely I’ll be mine!
And we’ll tak a cup o’ kindness yet,
For auld lang syne.

We twa hae run about the braes,
And pou’d the gowan fine;
But we’ve wander’d mony a weary fitt,
Sin’ auld lang syne.

We twa hae paidl’d in the burn,
Frae morning sun till dine;
But seas between us braid hae roar’d
Sin’ auld lang syne.

And there’s a hand, my trusty fiere!
And gie’s a hand o’ thine!
And we’ll tak a right gude-willie-waught,
For auld lang syne.'),
 ('Twinkle, Twinkle, Little Star', 'Jane Taylor', 'Truyền thống',
'Twinkle, twinkle, little star,
How I wonder what you are!
Up above the world so high,
Like a diamond in the sky.

When the blazing sun is gone,
When he nothing shines upon,
Then you show your little light,
Twinkle, twinkle, all the night.

Then the trav’ller in the dark,
Thanks you for your tiny spark,
He could not see which way to go,
If you did not twinkle so.

In the dark blue sky you keep,
And often thro’ my curtains peep,
For you never shut your eye,
Till the sun is in the sky.

’Tis your bright and tiny spark,
Lights the trav’ller in the dark:
Tho’ I know not what you are,
Twinkle, twinkle, little star.');

-- Giới thiệu do nhóm biên soạn. Tách rõ khỏi phần lời khi hiển thị.
CREATE TEMPORARY TABLE demo_intro (
  artist VARCHAR(100) NOT NULL,
  title VARCHAR(150) NOT NULL,
  intro VARCHAR(1000) NOT NULL,
  PRIMARY KEY (artist, title)
) DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO demo_intro VALUES
 ('Sơn Tùng M-TP', 'Lạc trôi', 'Ca khúc kết hợp phần sản xuất điện tử với giai điệu mang màu sắc Á Đông. MV sử dụng bối cảnh cổ trang và các hình ảnh cách điệu, tạo điểm nhấn cho câu chuyện về cảm giác lạc lõng.'),
 ('Sơn Tùng M-TP', 'Hãy trao cho anh', 'Ca khúc pop có tiết tấu mang màu sắc Latin và phần rap góp giọng của Snoop Dogg. Nhịp điệu sôi động và phần điệp khúc lặp tạo cảm giác của một bản nhạc mùa hè.'),
 ('Sơn Tùng M-TP', 'Chạy ngay đi', 'Ca khúc sử dụng nhịp điện tử dồn dập để thể hiện căng thẳng trong một mối quan hệ. Bản phối và MV đều hướng tới không khí kịch tính.'),
 ('Sơn Tùng M-TP', 'Chúng ta không thuộc về nhau', 'Ca khúc pop điện tử nói về sự xa cách giữa hai người. Bản phối giàu nhịp điệu tạo tương phản với cảm giác đổ vỡ trong nội dung.'),
 ('Đen Vâu', 'Mang tiền về cho mẹ', 'Đen Vâu kết hợp với Nguyên Thảo trong ca khúc kể về hành trình mưu sinh và tình cảm với mẹ. Lối rap kể chuyện đặt cạnh phần hát mềm mại của Nguyên Thảo.'),
 ('Đen Vâu', 'Đưa nhau đi trốn', 'Ca khúc kết hợp Đen Vâu và Linh Cáo. Phần rap kể về mong muốn rời nhịp sống thường ngày, còn phần hát tạo cảm giác nhẹ nhàng và tự do.'),
 ('Hoàng Thùy Linh', 'Để Mị nói cho mà nghe', 'Một ca khúc trong album Hoàng. Nhân vật Mị trong tác phẩm Vợ chồng A Phủ là điểm xuất phát cho cách kể mới về khát vọng tự do, với âm hưởng dân gian trên nền nhạc điện tử.'),
 ('Hoàng Thùy Linh', 'Tứ phủ', 'Ca khúc trong album Hoàng lấy cảm hứng từ tín ngưỡng thờ Mẫu. Bản phối đưa chất liệu dân gian vào nhạc điện tử, tạo sắc thái trang trọng và huyền ảo.'),
 ('Hoàng Thùy Linh', 'Duyên âm', 'Ca khúc trong album Hoàng khai thác quan niệm dân gian về duyên âm. Phần sản xuất hiện đại và cách thể hiện tinh nghịch đem lại sắc thái vui nhộn.'),
 ('Hoàng Thùy Linh', 'See You Again (mẫu)', 'Bản ghi có sẵn từ bộ dữ liệu kiểm thử. Tên bài và nghệ sĩ ở đây là dữ liệu minh họa thao tác quản trị.'),
 ('Thùy Chi', 'Con Còng Nằm Ngủ', 'Một lựa chọn nhạc nhẹ trong hồ sơ Thùy Chi. Hình ảnh gần gũi với tuổi thơ và cách thể hiện nhẹ nhàng phù hợp với nhóm ca khúc nghe thư giãn.'),
 ('Thùy Chi', 'Và Em Có Anh (mẫu)', 'Bản ghi minh họa từ dữ liệu thử của nhóm, dùng để kiểm tra thao tác xem và sửa bài hát.'),
 ('Thùy Chi', 'Giấc mơ trưa', 'Ca khúc của nhạc sĩ Giáng Son gợi lên khung cảnh làng quê và nỗi nhớ. Cách hát nhẹ của Thùy Chi làm nổi bật chất mơ màng của giai điệu.'),
 ('Thùy Chi', 'Xe đạp', 'Ca khúc gắn với Thùy Chi và nhóm M4U. Hình ảnh chiếc xe đạp gợi lại kỷ niệm học trò, phù hợp với giai điệu nhẹ và trong sáng.'),
 ('Min', 'Bài hát Min (mẫu)', 'Bản ghi minh họa của nhóm dùng để thử bộ lọc nghệ sĩ và quản lý bài hát.'),
 ('Min', 'Có em chờ', 'Ca khúc của Min có phần góp giọng của Mr. A. Giai điệu pop nhẹ và tiết tấu thư thả tạo không khí ấm áp cho câu chuyện tình yêu.'),
 ('Min', 'Vì yêu cứ đâm đầu', 'Sản phẩm kết hợp Min, Đen Vâu và JustaTee. Bản phối pha pop với hip-hop, xoay quanh những quyết định bốc đồng khi yêu.'),
 ('Lamoon', 'Chiếu', 'Ca khúc của Lamoon lấy chiếc chiếu và sinh hoạt trước hiên nhà làm hình ảnh trung tâm. Cách kể chuyện tình gần gũi kết hợp với màu sắc dân gian trong phần thể hiện.'),
 ('Ed Sheeran', 'Shape of You', 'Một đĩa đơn mở đường cho album Divide. Bản thu sử dụng mẫu tiết tấu lặp nổi bật và lối hát bám nhịp để kể về cuộc gặp gỡ giữa hai người.'),
 ('Ed Sheeran', 'Castle on the Hill', 'Ca khúc trong album Divide kể về quê nhà và những người bạn thời niên thiếu. Guitar và trống đẩy giai điệu từ lời kể hồi tưởng lên phần điệp khúc rộng mở.'),
 ('Ed Sheeran', 'Galway Girl', 'Ca khúc trong album Divide pha pop với nhạc dân gian Ireland. Ban nhạc Beoga góp phần tạo nên âm sắc truyền thống trong bản phối.'),
 ('Ed Sheeran', 'Perfect', 'Bản ballad trong album Divide viết về tình yêu lâu dài. Guitar mộc và tiết nhịp đung đưa làm nổi bật giai điệu trữ tình.'),
 ('Ed Sheeran', 'Happier', 'Ca khúc trong album Divide kể về việc bắt gặp người yêu cũ bên một người khác. Bản phối nhẹ tạo khoảng trống cho phần hát thể hiện sự tiếc nuối.'),
 ('Coldplay', 'Yellow', 'Ca khúc trong album đầu tay Parachutes của Coldplay. Tiếng guitar điện và giai điệu dễ nhớ tạo nên một bản rock nhẹ giàu cảm xúc.'),
 ('Coldplay', 'Shiver', 'Một đĩa đơn của album Parachutes. Bản thu được dẫn dắt bằng guitar, với giọng hát dâng cao để thể hiện cảm giác chờ đợi và mong được đáp lại.'),
 ('Coldplay', 'Trouble', 'Ca khúc trong Parachutes xây dựng quanh một mô-típ piano. Giọng hát tiết chế và phần phối thưa gợi cảm giác hối tiếc.'),
 ('Coldplay', 'In My Place', 'Đĩa đơn trong album A Rush of Blood to the Head. Nhịp trống mở đầu và câu guitar lặp tạo nền cho phần hát về chờ đợi và bất định.'),
 ('Coldplay', 'Clocks', 'Ca khúc trong A Rush of Blood to the Head nổi bật với chuỗi nốt piano lặp nhanh. Trống và guitar mở rộng không gian của bản phối.'),
 ('Coldplay', 'The Scientist', 'Bản ballad trong A Rush of Blood to the Head nói về mong muốn quay lại điểm bắt đầu sau rạn nứt. Piano là nhạc cụ dẫn dắt, sau đó các thành viên lần lượt nhập cuộc.'),
 ('Adele', 'Rolling in the Deep', 'Ca khúc mở đầu album 21 của Adele, kết hợp pop với âm hưởng soul và blues. Tiếng trống mạnh cùng bè hát góp phần tạo cao trào.'),
 ('Adele', 'Someone Like You', 'Bản ballad trong album 21 kể về việc đối diện với chuyện tình đã qua. Bản thu chủ yếu sử dụng giọng hát và piano.'),
 ('Adele', 'Set Fire to the Rain', 'Ca khúc trong album 21 sử dụng trống, piano và dàn dây để tạo không khí kịch tính. Bản phối làm nổi bật phần hát chuyển từ trầm lắng sang mạnh mẽ.'),
 ('Adele', 'Turning Tables', 'Bản ballad trong album 21 do Adele đồng sáng tác với Ryan Tedder. Piano và dàn dây làm nền cho câu chuyện về việc giành lại quyền tự quyết trong một mối quan hệ.'),
 ('Robert Burns', 'Auld Lang Syne', 'Lời tiếng Scots do Robert Burns ghi lại và biên soạn từ truyền thống dân gian Scotland. Bài hát thường được hát lúc giao thừa để nhớ về bạn bè và những ngày đã qua.'),
 ('Jane Taylor', 'Twinkle, Twinkle, Little Star', 'Lời bắt nguồn từ bài thơ The Star của Jane Taylor, công bố năm 1806. Bài hát dùng giai điệu dân gian Pháp và là một trong những bài hát thiếu nhi tiếng Anh quen thuộc.');

START TRANSACTION;

INSERT INTO theloai (ten_theloai, mo_ta)
SELECT 'Truyền thống', 'Các ca khúc truyền thống và bài thơ phổ nhạc.'
WHERE NOT EXISTS (SELECT 1 FROM theloai WHERE ten_theloai = 'Truyền thống');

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

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, thoi_luong, link_nghe, loi_bai_hat)
SELECT s.title, d.artist_id,
       (SELECT MIN(a.id) FROM album a WHERE a.nghesi_id = d.artist_id AND a.ten_album = s.album),
       t.id, s.seconds,
       CONCAT('https://www.youtube.com/embed/', s.video), s.lyrics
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

UPDATE baihat b
JOIN demo_artist d ON b.nghesi_id = d.artist_id
JOIN demo_song s ON s.artist = d.name AND s.title = b.ten_baihat
SET b.loi_bai_hat = s.lyrics
WHERE s.lyrics IS NOT NULL AND COALESCE(TRIM(b.loi_bai_hat), '') = '';

-- Giữ lời đã nhập, thay chuỗi giữ chỗ của bộ seed cũ bằng giới thiệu.
UPDATE baihat b
JOIN demo_artist d ON b.nghesi_id = d.artist_id
JOIN demo_intro i ON i.artist = d.name AND i.title = b.ten_baihat
SET b.loi_bai_hat = CONCAT('Giới thiệu:', CHAR(10), i.intro,
  CASE
    WHEN COALESCE(TRIM(b.loi_bai_hat), '') IN ('', 'Lời bài hát (mẫu)...', 'Loi bai hat (mau)...') THEN ''
    ELSE CONCAT(CHAR(10, 10), 'Lời bài hát:', CHAR(10), b.loi_bai_hat)
  END)
WHERE COALESCE(b.loi_bai_hat, '') NOT LIKE CONCAT('Giới thiệu:', CHAR(10), '%')
  AND COALESCE(OCTET_LENGTH(b.loi_bai_hat), 0) + OCTET_LENGTH(i.intro) < 65500;

COMMIT;

DROP TEMPORARY TABLE demo_intro, demo_song, demo_album, demo_artist;