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

CREATE TABLE