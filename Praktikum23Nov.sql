CREATE TABLE kategori (
  id_kategori   SERIAL PRIMARY KEY,
  nama_kategori VARCHAR(50) NOT NULL
);

CREATE TABLE anggota (
  id_anggota   SERIAL PRIMARY KEY,
  nama_anggota VARCHAR(100) NOT NULL,
  prodi        VARCHAR(50)
);

CREATE TABLE buku (
  id_buku     SERIAL PRIMARY KEY,
  judul_buku  VARCHAR(150) NOT NULL,
  id_kategori INT REFERENCES kategori(id_kategori),
  stok        INT DEFAULT 0,
  harga       NUMERIC(10,2)
);

CREATE TABLE peminjaman (
  id_peminjaman  SERIAL PRIMARY KEY,
  id_anggota     INT REFERENCES anggota(id_anggota),
  tanggal_pinjam DATE NOT NULL
);

CREATE TABLE detail_pinjam (
  id_detail     SERIAL PRIMARY KEY,
  id_peminjaman INT REFERENCES peminjaman(id_peminjaman),
  id_buku       INT REFERENCES buku(id_buku),
  jumlah        INT NOT NULL
);

INSERT INTO kategori (nama_kategori) VALUES
('Pemrograman'),
('Basis Data'),
('Jaringan'),
('Fiksi'),
('Sejarah');

INSERT INTO anggota (nama_anggota, prodi) VALUES
('Andi',  'Teknik Informatika'),
('Budi',  'Teknik Informatika'),
('Citra', 'Sistem Informasi'),
('Dewi',  'Sistem Informasi'),
('Eko',   'Teknik Informatika');

INSERT INTO buku (judul_buku, id_kategori, stok, harga) VALUES
('Dasar Python',       1, 5, 85000),
('Java Lanjut',        1, 3, 120000),
('Web dengan PHP',     1, 2, 95000),
('Algoritma',          1, 4, 110000),
('Konsep Basis Data',  2, 6, 100000),
('PostgreSQL Praktis', 2, 0, 130000),
('Jaringan Komputer',  3, 3, 90000),
('Novel Laskar',       4, 7, 60000);

INSERT INTO peminjaman (id_anggota, tanggal_pinjam) VALUES
(1, '2026-11-01'),
(1, '2026-11-05'),
(1, '2026-11-10'),
(2, '2026-11-02'),
(2, '2026-11-08'),
(3, '2026-11-03'),
(4, '2026-11-04');

INSERT INTO detail_pinjam (id_peminjaman, id_buku, jumlah) VALUES
(1, 1, 1),
(1, 2, 1),
(1, 5, 1),
(2, 3, 2),
(3, 4, 1),
(4, 5, 1),
(5, 7, 1),
(6, 8, 2),
(7, 1, 1);

SELECT current_database(); 

SELECT table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
ORDER BY table_name; 

SELECT column_name, data_type 
FROM information_schema.columns 
WHERE table_name = 'buku' 
ORDER BY ordinal_position; 

//PRAKTIKUM 1
SELECT a.id_anggota, a.nama_anggota,
       p.id_peminjaman, p.tanggal_pinjam
FROM anggota AS a
INNER JOIN peminjaman AS p
  ON a.id_anggota = p.id_anggota
ORDER BY a.nama_anggota;

SELECT a.id_anggota, a.nama_anggota,
       p.id_peminjaman, p.tanggal_pinjam
FROM anggota AS a
LEFT JOIN peminjaman AS p
  ON a.id_anggota = p.id_anggota
ORDER BY a.nama_anggota;

SELECT a.nama_anggota, p.id_peminjaman,
       b.judul_buku, dp.jumlah
FROM anggota AS a
JOIN peminjaman AS p
  ON a.id_anggota = p.id_anggota
JOIN detail_pinjam AS dp
  ON p.id_peminjaman = dp.id_peminjaman
JOIN buku AS b
  ON dp.id_buku = b.id_buku
ORDER BY p.id_peminjaman;

//PRAKTIKUM 2
SELECT COUNT(*) AS jumlah_judul_buku
FROM buku;

SELECT SUM(jumlah) AS total_eksemplar_dipinjam
FROM detail_pinjam;

SELECT AVG(harga) AS rata_rata_harga,
       MIN(harga) AS harga_terendah,
       MAX(harga) AS harga_tertinggi
FROM buku;

SELECT COUNT(nama_kategori) AS kategori_terisi
FROM kategori;

//PRAKTIKUM 3
SELECT k.id_kategori,
 k.nama_kategori,
 COUNT(b.id_buku) AS jumlah_judul
FROM kategori AS k
LEFT JOIN buku AS b
 ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY jumlah_judul DESC;

SELECT k.nama_kategori,
 AVG(b.harga) AS rata_rata_harga
FROM kategori AS k
JOIN buku AS b
 ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY rata_rata_harga DESC;

//PRAKTIKUM 4
SELECT k.id_kategori,
 k.nama_kategori,
 COUNT(b.id_buku) AS jumlah_judul
FROM kategori AS k
JOIN buku AS b
 ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
HAVING COUNT(b.id_buku) > 3
ORDER BY jumlah_judul DESC;

SELECT k.nama_kategori,
 COUNT(b.id_buku) AS jumlah_buku_tersedia
FROM kategori AS k
JOIN buku AS b
 ON k.id_kategori = b.id_kategori
WHERE b.stok > 0
GROUP BY k.id_kategori, k.nama_kategori
HAVING COUNT(b.id_buku) >= 2;

//PRAKTIKUM 5
SELECT id_buku, judul_buku, harga
FROM buku
WHERE harga > (
 SELECT AVG(harga)
 FROM buku
)
ORDER BY harga DESC;

SELECT a.id_anggota, a.nama_anggota
FROM anggota AS a
WHERE a.id_anggota IN (
 SELECT p.id_anggota
 FROM peminjaman AS p
);

SELECT a.id_anggota, a.nama_anggota
FROM anggota AS a
WHERE NOT EXISTS (
 SELECT 1
 FROM peminjaman AS p
 WHERE p.id_anggota = a.id_anggota
);