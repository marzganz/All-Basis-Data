CREATE TABLE anggota(
	id_anggota SERIAL PRIMARY KEY,
	nama VARCHAR(100),
	alamat TEXT,
	no_telp VARCHAR(20),
	tanggal_daftar DATE
);

SELECT *
FROM anggota;

INSERT INTO anggota (id_anggota, nama, alamat, no_telp, tanggal_daftar)
VALUES
('001', 'Bonifasius', 'Kota Sutera Cluster Britania Rajeg', '081292814316', '2026-09-24'),
('002', 'Pangga', 'Sepatan Timur', '085226058374', '2026-09-24'),
('003', 'Rian', 'Pasar Kemis Tangerang', '081311223344', '2026-09-24'),
('004', 'Siti', 'Cikupa Tangerang', '085712345678', '2026-09-24'),
('005', 'Budi', 'Balaraja Tangerang', '082198765432', '2026-09-24');

SELECT *
FROM peminjaman;

CREATE TABLE peminjaman(
	id_peminjaman SERIAL PRIMARY KEY,
	id_anggota INT REFERENCES anggota(id_anggota),
	tanggal_peminjaman DATE,
	tanggal_kembali DATE,
	status VARCHAR(20)
);

INSERT INTO peminjaman (id_anggota, tanggal_peminjaman, tanggal_kembali, status)
VALUES
(1, '2026-09-01', '2026-09-08', 'Dipinjam'),
(2, '2026-09-05', '2026-09-12', 'Dikembalikan'),
(3, '2026-09-10', '2026-09-17', 'Dipinjam'),
(4, '2026-09-15', '2026-09-22', 'Dipinjam'),
(5, '2026-09-20', '2026-09-27', 'Dikembalikan');

CREATE TABLE Detail_Pinjam(
	id_detail SERIAL PRIMARY KEY,
	id_peminjaman INT REFERENCES peminjaman(id_peminjaman),
	id_buku INT REFERENCES buku(id_buku),
	jumlah INT
);

INSERT INTO detail_pinjam 
(id_peminjaman, id_buku, jumlah)
VALUES
(1, 1, 1),
(1, 2, 1),
(2, 3, 1),
(3, 4, 1),
(4, 1, 1),
(5, 5, 1);

CREATE TABLE buku (
    id_buku SERIAL PRIMARY KEY,
    judul VARCHAR(150),
    isbn VARCHAR(30),
    tahun_terbit INT,
    penerbit VARCHAR(100),
    stok INT,
    id_kategori INT REFERENCES kategori(id_kategori)
);

INSERT INTO buku 
(judul, isbn, tahun_terbit, penerbit, stok, id_kategori)
VALUES
('Pemrograman C++ Dasar', '978-001', 2024, 'Informatika Press', 5, 3),
('Belajar PostgreSQL', '978-002', 2025, 'Andi Publisher', 4, 3),
('Laskar Pelangi', '978-003', 2005, 'Bentang Pustaka', 3, 1),
('Dasar-Dasar Pendidikan', '978-004', 2023, 'Gramedia', 6, 4),
('Sejarah Indonesia', '978-005', 2022, 'Erlangga', 2, 5);

CREATE TABLE kategori (
    id_kategori SERIAL PRIMARY KEY,
    nama_kategori VARCHAR(50)
);

INSERT INTO kategori (nama_kategori)
VALUES
('Fiksi'),
('Non-Fiksi'),
('Teknologi'),
('Pendidikan'),
('Sejarah');

CREATE TABLE penulis (
    id_penulis SERIAL PRIMARY KEY,
    nama_penulis VARCHAR(100)
);

INSERT INTO penulis (nama_penulis)
VALUES
('Budi Raharjo'),
('Andi Pratama'),
('Andrea Hirata'),
('Ki Hajar Dewantara'),
('Slamet Muljana');

CREATE TABLE buku_penulis (
    id_buku INT REFERENCES buku(id_buku),
    id_penulis INT REFERENCES penulis(id_penulis),
    PRIMARY KEY (id_buku, id_penulis)
);

INSERT INTO buku_penulis (id_buku, id_penulis)
VALUES
(1, 1),
(2, 2),
(3, 3),
(4, 4),
(5, 5);

SELECT
    tc.table_name AS tabel,
    kcu.column_name AS foreign_key,
    ccu.table_name AS tabel_referensi,
    ccu.column_name AS kolom_referensi
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
    ON tc.constraint_name = kcu.constraint_name
    AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
    ON ccu.constraint_name = tc.constraint_name
    AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
AND tc.table_schema = 'public'
ORDER BY tc.table_name;

SELECT 
	anggota.nama,
	peminjaman.tanggal_peminjaman
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota;

SELECT
	anggota.nama,
	peminjaman.tanggal_peminjaman,
	buku.judul
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota 
INNER JOIN detail_pinjam
	ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
	ON detail_pinjam.id_buku = buku.id_buku;

SELECT
	anggota.nama AS nama_anggota,
	buku.judul AS judul_buku,
	peminjaman.tanggal_peminjaman,
	detail_pinjam.jumlah
FROM anggota
INNER JOIN peminjaman
	ON anggota.id_anggota = peminjaman.id_anggota 
INNER JOIN detail_pinjam
	ON peminjaman.id_peminjaman = detail_pinjam.id_peminjaman
INNER JOIN buku
	ON detail_pinjam.id_buku = buku.id_buku;