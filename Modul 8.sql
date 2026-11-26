SELECT current_database();

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'buku'
ORDER BY ordinal_position;

-- Kasus 1: Anggota yang memiliki transaksi
SELECT a.id_anggota, a.nama,
       p.id_peminjaman, p.tanggal_peminjaman
FROM anggota AS a
INNER JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
ORDER BY a.nama;

-- Kasus 2: Semua anggota, termasuk yang belum meminjam
SELECT a.id_anggota, a.nama,
       p.id_peminjaman, p.tanggal_peminjaman
FROM anggota AS a
LEFT JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
ORDER BY a.nama;

-- Kasus 3: Rincian buku pada setiap transaksi
SELECT a.nama, p.id_peminjaman,
       b.judul, dp.jumlah
FROM anggota AS a
INNER JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
    ON p.id_peminjaman = dp.id_peminjaman
INNER JOIN buku AS b
    ON dp.id_buku = b.id_buku
ORDER BY p.id_peminjaman, b.judul;

SELECT a.id_anggota, a.nama,
       COUNT(p.id_peminjaman) AS jumlah_transaksi
FROM anggota AS a
LEFT JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
GROUP BY a.id_anggota, a.nama
ORDER BY a.id_anggota;

SELECT a.nama, p.tanggal_peminjaman, b.judul
FROM anggota AS a
INNER JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
INNER JOIN detail_pinjam AS dp
    ON p.id_peminjaman = dp.id_peminjaman
INNER JOIN buku AS b
    ON dp.id_buku = b.id_buku
WHERE p.tanggal_peminjaman = '2026-09-01'
ORDER BY b.judul;

SELECT a.nama, p.id_peminjaman,
       p.tanggal_peminjaman, p.status
FROM anggota AS a
RIGHT JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
ORDER BY p.id_peminjaman;

--PRAKTIKUM 2
-- Menghitung jumlah baris buku
SELECT COUNT(*) AS jumlah_judul_buku
FROM buku;

-- Menjumlahkan kuantitas pada detail peminjaman
SELECT SUM(jumlah) AS total_eksemplar_dipinjam
FROM detail_pinjam;

-- Menghitung rata-rata, nilai minimum, dan maksimum stok buku
SELECT AVG(stok) AS rata_rata_stok,
       MIN(stok) AS stok_terendah,
       MAX(stok) AS stok_tertinggi
FROM buku;

-- Menghitung jumlah data kategori yang memiliki nama
SELECT COUNT(nama_kategori) AS kategori_terisi
FROM kategori;

SELECT COUNT(*) AS jumlah_anggota
FROM anggota;

SELECT SUM(stok) AS total_stok
FROM buku;

SELECT MIN(harga) AS harga_termurah,
       MAX(harga) AS harga_termahal
FROM buku;

SELECT ROUND(AVG(stok), 2) AS rata_rata_stok
FROM buku;

--PRAKTIKUM 3
SELECT k.id_kategori, k.nama_kategori,
       COUNT(b.id_buku) AS jumlah_judul
FROM kategori AS k
LEFT JOIN buku AS b
    ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY jumlah_judul DESC;

SELECT k.nama_kategori,
       AVG(b.harga) AS rata_rata_harga
FROM kategori AS k
INNER JOIN buku AS b
    ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY rata_rata_harga DESC;

ALTER TABLE anggota ADD COLUMN program_studi VARCHAR(50);

UPDATE anggota SET program_studi = 'Teknik Informatika' WHERE id_anggota IN (1, 2);
UPDATE anggota SET program_studi = 'Sistem Informasi'   WHERE id_anggota IN (3, 4);
UPDATE anggota SET program_studi = 'Manajemen'          WHERE id_anggota IN (5, 6);

SELECT program_studi,
       COUNT(id_anggota) AS jumlah_anggota
FROM anggota
GROUP BY program_studi
ORDER BY jumlah_anggota DESC, program_studi;

SELECT k.id_kategori, k.nama_kategori,
       COALESCE(SUM(b.stok), 0) AS total_stok
FROM kategori AS k
LEFT JOIN buku AS b
    ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
ORDER BY k.id_kategori;

SELECT a.id_anggota, a.nama,
       COUNT(p.id_peminjaman) AS jumlah_transaksi
FROM anggota AS a
LEFT JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
GROUP BY a.id_anggota, a.nama
ORDER BY a.id_anggota;

-- PRAKTIKUM 4
-- Kategori yang memiliki lebih dari tiga judul buku
SELECT k.id_kategori, k.nama_kategori,
       COUNT(b.id_buku) AS jumlah_judul
FROM kategori AS k
INNER JOIN buku AS b
    ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
HAVING COUNT(b.id_buku) > 3
ORDER BY jumlah_judul DESC;

-- Contoh penggunaan WHERE sebelum GROUP BY
SELECT k.nama_kategori,
       COUNT(b.id_buku) AS jumlah_buku_tersedia
FROM kategori AS k
INNER JOIN buku AS b
    ON k.id_kategori = b.id_kategori
WHERE b.stok > 0
GROUP BY k.id_kategori, k.nama_kategori
HAVING COUNT(b.id_buku) >= 2;

INSERT INTO buku (id_buku, judul, isbn, tahun_terbit, penerbit, stok, id_kategori, harga)
VALUES
    (6, 'Basis Data Lanjut', '978-006', 2024, 'Informatika Press', 4, 3, 80000),
    (7, 'Jaringan Komputer', '978-007', 2022, 'Erlangga', 5, 3, 85000);

INSERT INTO buku (id_buku, judul, isbn, tahun_terbit, penerbit, stok, id_kategori, harga)
VALUES
    (8, 'Algoritma dan Struktur Data', '978-008', 2023, 'Andi Publisher', 3, 3, 90000);

SELECT k.id_kategori, k.nama_kategori,
       COUNT(b.id_buku) AS jumlah_judul
FROM kategori AS k
INNER JOIN buku AS b
    ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
HAVING COUNT(b.id_buku) >= 5
ORDER BY jumlah_judul DESC;

INSERT INTO peminjaman (id_peminjaman, id_anggota, tanggal_peminjaman, tanggal_kembali, status)
VALUES
    (6, 1, '2026-09-22', '2026-09-29', 'Dipinjam'),
    (7, 1, '2026-09-25', '2026-10-02', 'Dipinjam');

SELECT a.id_anggota, a.nama,
       COUNT(p.id_peminjaman) AS jumlah_transaksi
FROM anggota AS a
INNER JOIN peminjaman AS p
    ON a.id_anggota = p.id_anggota
GROUP BY a.id_anggota, a.nama
HAVING COUNT(p.id_peminjaman) > 2
ORDER BY jumlah_transaksi DESC;

SELECT k.nama_kategori,
       ROUND(AVG(b.harga), 2) AS rata_rata_harga
FROM kategori AS k
INNER JOIN buku AS b
    ON k.id_kategori = b.id_kategori
GROUP BY k.id_kategori, k.nama_kategori
HAVING AVG(b.harga) > 75000
ORDER BY rata_rata_harga DESC;

-- PRAKTIKUM 5
-- Buku dengan harga di atas rata-rata seluruh buku
SELECT id_buku, judul, harga
FROM buku
WHERE harga > (
    SELECT AVG(harga)
    FROM buku
)
ORDER BY harga DESC;

-- Anggota yang pernah melakukan peminjaman: IN
SELECT a.id_anggota, a.nama
FROM anggota AS a
WHERE a.id_anggota IN (
    SELECT p.id_anggota
    FROM peminjaman AS p
);

-- Anggota yang belum pernah meminjam: NOT EXISTS
SELECT a.id_anggota, a.nama
FROM anggota AS a
WHERE NOT EXISTS (
    SELECT 1
    FROM peminjaman AS p
    WHERE p.id_anggota = a.id_anggota
);

SELECT id_buku, judul, harga
FROM buku
WHERE harga < (
    SELECT AVG(harga)
    FROM buku
)
ORDER BY harga ASC;

SELECT a.id_anggota, a.nama
FROM anggota AS a
WHERE EXISTS (
    SELECT 1
    FROM peminjaman AS p
    WHERE p.id_anggota = a.id_anggota
);

SELECT k.id_kategori, k.nama_kategori
FROM kategori AS k
WHERE EXISTS (
    SELECT 1
    FROM buku AS b
    WHERE b.id_kategori = k.id_kategori
)
ORDER BY k.id_kategori;