CREATE TABLE mahasiswa (
    nim VARCHAR(15) PRIMARY KEY,
    nama_mahasiswa VARCHAR(100),
    program_studi VARCHAR(100),
    angkatan INTEGER,
    email VARCHAR(100)
);

INSERT INTO mahasiswa
(nim, nama_mahasiswa, program_studi, angkatan, email)
VALUES
('2201001', 'Andi Saputra', 'Informatika', 2022, 'andi@gmail.com'),
('2201002', 'Budi Santoso', 'Sistem Informasi', 2022, 'budi@gmail.com'),
('2301001', 'Citra Lestari', 'Manajemen', 2023, 'citra@gmail.com'),
('2301002', 'Dewi Anggraini', 'Akuntansi', 2023, 'dewi@gmail.com'),
('2301003', 'Eko Pratama', 'Informatika', 2023, 'eko@gmail.com'),
('2401001', 'Fitri Amelia', 'Sistem Informasi', 2024, 'fitri@gmail.com'),
('2401002', 'Gilang Ramadhan', 'Manajemen', 2024, 'gilang@gmail.com'),
('2401003', 'Hana Putri', 'Akuntansi', 2024, 'hana@gmail.com'),
('2501001', 'Irfan Maulana', 'Informatika', 2025, 'irfan@gmail.com'),
('2501002', 'Joko Firmansyah', 'Sistem Informasi', 2025, 'joko@gmail.com');

ALTER TABLE mahasiswa
ADD COLUMN no_telepon VARCHAR(15),
ADD COLUMN alamat VARCHAR(150);

SELECT *
FROM mahasiswa;

UPDATE mahasiswa
SET program_studi = 'Teknik Informatika'
WHERE nim = '2201001';

UPDATE mahasiswa
SET alamat = 'Jl. Merdeka No. 10, Jakarta'
WHERE nim = '2201001';
UPDATE mahasiswa
SET alamat = 'Jl. Sudirman No. 25, Bandung'
WHERE nim = '2201002';

UPDATE mahasiswa
SET email = 'citra.lestari@gmail.com'
WHERE nim = '2301001';

SELECT * FROM mahasiswa;

DELETE FROM mahasiswa
WHERE nim = '2201001';
DELETE FROM mahasiswa
WHERE nim = '2201002';

SELECT * FROM mahasiswa;

CREATE TABLE mahasiswa_backup_latihan (
    nim VARCHAR(15) PRIMARY KEY,
    nama_mahasiswa VARCHAR(100),
    program_studi VARCHAR(100),
    angkatan INTEGER,
    email VARCHAR(100)
);

INSERT INTO mahasiswa_backup_latihan
(nim, nama_mahasiswa, program_studi, angkatan, email)
VALUES
('TEST001', 'Mahasiswa Percobaan 1', 'Informatika', 2024, 'test1@gmail.com'),
('TEST002', 'Mahasiswa Percobaan 2', 'Sistem Informasi', 2025, 'test2@gmail.com');

SELECT * FROM mahasiswa_backup_latihan;

DROP TABLE mahasiswa_backup_latihan;