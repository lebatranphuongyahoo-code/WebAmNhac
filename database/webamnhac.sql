-- =====================================================================
--  CSDL: webamnhac  (Website gioi thieu am nhac - Cong nghe web)
--  Import: phpMyAdmin -> tab Import, hoac: mysql -h127.0.0.1 -P3307 -uroot < webamnhac.sql
--  File nay tu DROP + CREATE lai database => chay lai bat cu luc nao cung duoc.
--  Mat khau mau luu dang SHA-256 (khong luu chu thuong).
--  Phan quyen: guest = chua dang nhap (khong co dong trong bang) | role 1 = admin | role 2 = user
-- =====================================================================
DROP DATABASE IF EXISTS webamnhac;
CREATE DATABASE webamnhac CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE webamnhac;

-- 1) Vai tro ----------------------------------------------------------
CREATE TABLE role (
  id_role   INT          NOT NULL PRIMARY KEY,
  name_role VARCHAR(50)  NOT NULL
) ENGINE=InnoDB;

-- 2) Nguoi dung -------------------------------------------------------
CREATE TABLE user (
  id         INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  username   VARCHAR(50)  NOT NULL UNIQUE,
  password   VARCHAR(64)  NOT NULL,              -- SHA-256 dang hex (64 ky tu)
  email      VARCHAR(100) NOT NULL UNIQUE,
  fullname   VARCHAR(100),
  role       INT          NOT NULL DEFAULT 2,
  created_at DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_user_role FOREIGN KEY (role) REFERENCES role(id_role)
) ENGINE=InnoDB;

-- 3) The loai ---------------------------------------------------------
CREATE TABLE theloai (
  id          INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  ten_theloai VARCHAR(100) NOT NULL UNIQUE,
  mo_ta       VARCHAR(255)
) ENGINE=InnoDB;

-- 4) Nghe si ----------------------------------------------------------
CREATE TABLE nghesi (
  id        INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  ten_nghesi VARCHAR(100) NOT NULL,
  quoc_gia  VARCHAR(50),
  tieu_su   TEXT,
  anh       VARCHAR(255)                       -- ten file anh trong /assets/img/
) ENGINE=InnoDB;

-- 5) Album ------------------------------------------------------------
CREATE TABLE album (
  id            INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  ten_album     VARCHAR(150) NOT NULL,
  nghesi_id     INT          NOT NULL,
  nam_phat_hanh INT,
  anh_bia       VARCHAR(255),
  CONSTRAINT fk_album_nghesi FOREIGN KEY (nghesi_id) REFERENCES nghesi(id)
) ENGINE=InnoDB;

-- 6) Bai hat (bang trung tam) ----------------------------------------
CREATE TABLE baihat (
  id          INT          NOT NULL AUTO_INCREMENT PRIMARY KEY,
  ten_baihat  VARCHAR(150) NOT NULL,
  nghesi_id   INT          NOT NULL,
  album_id    INT          NULL,
  theloai_id  INT          NOT NULL,
  nam_sang_tac INT,
  thoi_luong  INT,                              -- giay
  loi_bai_hat TEXT,
  link_nghe   VARCHAR(255),                     -- link YouTube nhung (embed)
  luot_nghe   INT          NOT NULL DEFAULT 0,
  created_at  DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_bh_nghesi  FOREIGN KEY (nghesi_id)  REFERENCES nghesi(id),
  CONSTRAINT fk_bh_album   FOREIGN KEY (album_id)   REFERENCES album(id)   ON DELETE SET NULL,
  CONSTRAINT fk_bh_theloai FOREIGN KEY (theloai_id) REFERENCES theloai(id)
) ENGINE=InnoDB;

-- 7) Yeu thich (user luu bai hat) ------------------------------------
CREATE TABLE yeuthich (
  user_id    INT NOT NULL,
  baihat_id  INT NOT NULL,
  ngay_them  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (user_id, baihat_id),
  CONSTRAINT fk_yt_user   FOREIGN KEY (user_id)   REFERENCES user(id)   ON DELETE CASCADE,
  CONSTRAINT fk_yt_baihat FOREIGN KEY (baihat_id) REFERENCES baihat(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- =====================  DU LIEU MAU  =================================
INSERT INTO role VALUES (1,'admin'),(2,'user');

-- Tai khoan test:  admin / 123456   va   user1 / 111111
INSERT INTO user (username,password,email,fullname,role) VALUES
 ('admin', SHA2('123456',256), 'admin@webamnhac.vn', 'Quan tri vien', 1),
 ('user1', SHA2('111111',256), 'user1@webamnhac.vn', 'Nguoi dung mau', 2);

INSERT INTO theloai (ten_theloai, mo_ta) VALUES
 ('Pop',        'Nhac pop dai chung'),
 ('Ballad',     'Nhac tinh cam, nhe nhang'),
 ('Rap',        'Rap / Hip-hop'),
 ('Rock',       'Nhac rock'),
 ('EDM',        'Nhac dien tu'),
 ('Indie',      'Nhac doc lap');

INSERT INTO nghesi (ten_nghesi, quoc_gia, tieu_su, anh) VALUES
 ('Son Tung M-TP', 'Viet Nam', 'Ca si, nhac si noi tieng cua nhac pop Viet.', 'sontung.jpg'),
 ('Den Vau',       'Viet Nam', 'Rapper Viet Nam, tac gia nhieu ban hit.',      'denvau.jpg'),
 ('Hoang Thuy Linh','Viet Nam','Ca si pha tron pop va chat lieu dan gian.',    'htl.jpg'),
 ('Ed Sheeran',    'Anh',      'Ca si - nhac si nguoi Anh.',                   'edsheeran.jpg'),
 ('Coldplay',      'Anh',      'Ban nhac rock/pop noi tieng the gioi.',        'coldplay.jpg');

INSERT INTO album (ten_album, nghesi_id, nam_phat_hanh, anh_bia) VALUES
 ('m-tp M-TP',  1, 2017, 'mtp.jpg'),
 ('Divide',     4, 2017, 'divide.jpg'),
 ('Parachutes', 5, 2000, 'parachutes.jpg');

INSERT INTO baihat (ten_baihat, nghesi_id, album_id, theloai_id, nam_sang_tac, thoi_luong, loi_bai_hat, link_nghe, luot_nghe) VALUES
 ('Lac Troi',          1, 1,    1, 2017, 270, 'Loi bai hat (mau)...', 'https://www.youtube.com/embed/Llw9Q6akRo4', 120),
 ('Hay Trao Cho Anh',  1, NULL, 1, 2019, 245, 'Loi bai hat (mau)...', 'https://www.youtube.com/embed/knW7-x7Y7RE', 300),
 ('Mang Tien Ve Cho Me',2, NULL,3, 2019, 255, 'Loi bai hat (mau)...', 'https://www.youtube.com/embed/UVbv-PJXm14', 210),
 ('See You Again (mau)',3, NULL,6, 2020, 230, 'Loi bai hat (mau)...', NULL, 15),
 ('Shape of You',      4, 2,    1, 2017, 234, 'Loi bai hat (mau)...', 'https://www.youtube.com/embed/JGwWNGJdvx8', 999),
 ('Yellow',            5, 3,    4, 2000, 267, 'Loi bai hat (mau)...', 'https://www.youtube.com/embed/yKNxeF4KMsY', 450);

INSERT INTO yeuthich (user_id, baihat_id) VALUES (2,1),(2,5);
