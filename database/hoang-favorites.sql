-- =====================================================================
-- File rieng cua Hoang (TV2): ca si / bai hat yeu thich.
-- Chay SAU khi da import database/webamnhac.sql.
-- Co the chay lai nhieu lan: chi them neu chua co, KhONG xoa du lieu cu.
-- Bai nao co chữ "(mẫu)" thi doi ten thanh bai ban thich nha.
-- =====================================================================
USE webamnhac;

-- 1) Nghe si -----------------------------------------------------------
INSERT INTO nghesi (ten_nghesi, quoc_gia, tieu_su, anh)
SELECT 'Thùy Chi', 'Việt Nam', 'Ca sĩ nhạc nhẹ Việt Nam, giọng hát trong trẻo.', NULL
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM nghesi WHERE ten_nghesi = 'Thùy Chi');

-- Son Tung da co san trong webamnhac.sql ten la 'Son Tung M-TP' => khong them trung.
INSERT INTO nghesi (ten_nghesi, quoc_gia, tieu_su, anh)
SELECT 'Sơn Tùng', 'Việt Nam', 'Ca sĩ, nhạc sĩ pop Việt Nam.', NULL
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM nghesi WHERE ten_nghesi IN ('Sơn Tùng', 'Son Tung M-TP'));

INSERT INTO nghesi (ten_nghesi, quoc_gia, tieu_su, anh)
SELECT 'Min', 'Việt Nam', 'Ca sĩ Việt Nam.', NULL
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM nghesi WHERE ten_nghesi = 'Min');

INSERT INTO nghesi (ten_nghesi, quoc_gia, tieu_su, anh)
SELECT 'Lamoon', 'Việt Nam', 'Ca sĩ Việt Nam.', NULL
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM nghesi WHERE ten_nghesi = 'Lamoon');

-- 2) Bai hat -----------------------------------------------------------
INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac,
                    thoi_luong, loi_bai_hat, link_nghe, luot_nghe)
SELECT 'Con Còng Nằm Ngủ',
       (SELECT id FROM nghesi WHERE ten_nghesi = 'Thùy Chi'), NULL,
       (SELECT id FROM theloai WHERE ten_theloai = 'Ballad'),
       2014, 240, 'Lời bài hát (mẫu)...', NULL, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM baihat WHERE ten_baihat = 'Con Còng Nằm Ngủ');

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac,
                    thoi_luong, loi_bai_hat, link_nghe, luot_nghe)
SELECT 'Và Em Có Anh (mẫu)',
       (SELECT id FROM nghesi WHERE ten_nghesi = 'Thùy Chi'), NULL,
       (SELECT id FROM theloai WHERE ten_theloai = 'Pop'),
       2015, 230, 'Lời bài hát (mẫu)...', NULL, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM baihat WHERE ten_baihat = 'Và Em Có Anh (mẫu)');

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac,
                    thoi_luong, loi_bai_hat, link_nghe, luot_nghe)
SELECT 'Chạy Ngay Đi',
       (SELECT id FROM nghesi WHERE ten_nghesi IN ('Sơn Tùng', 'Son Tung M-TP') ORDER BY id LIMIT 1), NULL,
       (SELECT id FROM theloai WHERE ten_theloai = 'Pop'),
       2017, 205, 'Lời bài hát (mẫu)...', NULL, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM baihat WHERE ten_baihat = 'Chạy Ngay Đi');

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac,
                    thoi_luong, loi_bai_hat, link_nghe, luot_nghe)
SELECT 'Chúng Ta Không Thuộc Về Nhau',
       (SELECT id FROM nghesi WHERE ten_nghesi IN ('Sơn Tùng', 'Son Tung M-TP') ORDER BY id LIMIT 1), NULL,
       (SELECT id FROM theloai WHERE ten_theloai = 'Ballad'),
       2018, 250, 'Lời bài hát (mẫu)...', NULL, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM baihat WHERE ten_baihat = 'Chúng Ta Không Thuộc Về Nhau');

-- Hai bai duoi la mau: ban doi ten thanh bai Min / Lamoon ma ban thich nha.
INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac,
                    thoi_luong, loi_bai_hat, link_nghe, luot_nghe)
SELECT 'Bài hát Min (mẫu)',
       (SELECT id FROM nghesi WHERE ten_nghesi = 'Min'), NULL,
       (SELECT id FROM theloai WHERE ten_theloai = 'Ballad'),
       2020, 220, 'Lời bài hát (mẫu)...', NULL, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM baihat WHERE ten_baihat = 'Bài hát Min (mẫu)');

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac,
                    thoi_luong, loi_bai_hat, link_nghe, luot_nghe)
SELECT 'Bài hát Lamoon (mẫu)',
       (SELECT id FROM nghesi WHERE ten_nghesi = 'Lamoon'), NULL,
       (SELECT id FROM theloai WHERE ten_theloai = 'Pop'),
       2021, 215, 'Lời bài hát (mẫu)...', NULL, 0
FROM DUAL
WHERE NOT EXISTS (SELECT 1 FROM baihat WHERE ten_baihat = 'Bài hát Lamoon (mẫu)');

-- 3) Kiem tra nhanh ----------------------------------------------------
SELECT b.ten_baihat, n.ten_nghesi, t.ten_theloai
FROM baihat b
JOIN nghesi n ON n.id = b.nghesi_id
JOIN theloai t ON t.id = b.theloai_id
WHERE n.ten_nghesi IN ('Thùy Chi', 'Sơn Tùng', 'Son Tung M-TP', 'Min', 'Lamoon')
ORDER BY b.id DESC;
