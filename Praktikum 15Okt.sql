CREATE TABLE penjualan_awal (
 id_transaksi VARCHAR(10),
 nama_pelanggan VARCHAR(100),
 alamat VARCHAR(150),
 id_produk VARCHAR(10),
 nama_produk VARCHAR(100),
 harga NUMERIC(12,2),
 jumlah INTEGER
);

INSERT INTO penjualan_awal
(id_transaksi, nama_pelanggan, alamat,
id_produk, nama_produk, harga, jumlah)
VALUES
('T001','Andi','Jakarta','P001','Laptop',7000000,1),
('T001','Andi','Jakarta','P002','Mouse',150000,2),
('T002','Budi','Tangerang','P003','Keyboard',250000,1),
('T003','Citra','Bekasi','P001','Laptop',7000000,1),
('T003','Citra','Bekasi','P002','Mouse',150000,1),
('T004','Dinda','Depok','P004','Monitor',2000000,2),
('T005','Eko','Bogor','P005','Printer',1800000,1);

SELECT * FROM penjualan_awal

CREATE TABLE pelanggan (
    id_pelanggan VARCHAR(10) PRIMARY KEY,
    nama_pelanggan VARCHAR(100) NOT NULL,
    alamat VARCHAR(150)
);

INSERT INTO pelanggan (id_pelanggan, nama_pelanggan, alamat)
VALUES
    ('C001', 'Andi', 'Jakarta'),
    ('C002', 'Budi', 'Tangerang'),
    ('C003', 'Citra', 'Bekasi'),
    ('C004', 'Dinda', 'Depok'),
    ('C005', 'Eko', 'Bogor');

SELECT * FROM pelanggan

CREATE TABLE produk ( 
id_produk VARCHAR(10) PRIMARY KEY, 
nama_produk VARCHAR(100) NOT NULL, 
harga NUMERIC(12,2) NOT NULL 
);

INSERT INTO produk 
(id_produk, nama_produk, harga) 
VALUES 
('P001', 'Laptop', 7000000), 
('P002', 'Mouse', 150000), 
('P003', 'Keyboard', 250000), 
('P004', 'Monitor', 2000000), 
('P005', 'Printer', 1800000); 

SELECT * FROM produk; 

CREATE TABLE transaksi ( 
id_transaksi VARCHAR(10) PRIMARY KEY, 
id_pelanggan VARCHAR(10) NOT NULL, 
tanggal_transaksi DATE NOT NULL, 
CONSTRAINT fk_pelanggan
FOREIGN KEY (id_pelanggan) 
REFERENCES pelanggan(id_pelanggan) 
); 

INSERT INTO transaksi 
(id_transaksi, id_pelanggan, tanggal_transaksi) 
VALUES 
('T001', 'C001', '2026-10-01'), 
('T002', 'C002', '2026-10-02'), 
('T003', 'C003', '2026-10-03'), 
('T004', 'C004', '2026-10-04'), 
('T005', 'C005', '2026-10-05'); 

CREATE TABLE detail_transaksi ( 
    id_transaksi VARCHAR(10), 
    id_produk VARCHAR(10), 
    jumlah INTEGER NOT NULL, 
 
    CONSTRAINT pk_detail_transaksi 
    PRIMARY KEY (id_transaksi, id_produk), 
 
    CONSTRAINT fk_transaksi 
    FOREIGN KEY (id_transaksi) 
    REFERENCES transaksi(id_transaksi), 
 
    CONSTRAINT fk_produk 
    FOREIGN KEY (id_produk) 
    REFERENCES produk(id_produk), 
 
    CONSTRAINT cek_jumlah 
    CHECK (jumlah > 0) 
);

INSERT INTO detail_transaksi 
(id_transaksi, id_produk, jumlah) 
VALUES 
('T001', 'P001', 1), 
('T001', 'P002', 2), 
('T002', 'P003', 1), 
('T003', 'P001', 1), 
('T003', 'P002', 1), 
('T004', 'P004', 2), 
('T005', 'P005', 1); 

SELECT * FROM penjualan_awal;
SELECT * FROM pelanggan;
SELECT * FROM produk; 
SELECT * FROM transaksi;
SELECT
    t.id_transaksi,
    p.nama_pelanggan,
    t.tanggal_transaksi
FROM transaksi t
JOIN pelanggan p
    ON t.id_pelanggan = p.id_pelanggan
ORDER BY t.id_transaksi;
SELECT * FROM detail_transaksi 
ORDER BY id_transaksi, id_produk;
SELECT 
    d.id_transaksi, 
    p.nama_produk, 
    p.harga, 
    d.jumlah, 
    (p.harga * d.jumlah) AS subtotal 
FROM detail_transaksi d 
JOIN produk p 
ON d.id_produk = p.id_produk 
ORDER BY d.id_transaksi, p.nama_produk;
SELECT 
    t.id_transaksi, 
    t.tanggal_transaksi, 
    p.nama_pelanggan, 
    p.alamat, 
    pr.nama_produk, 
    pr.harga, 
    d.jumlah, 
    (pr.harga * d.jumlah) AS subtotal 
FROM transaksi t
JOIN pelanggan p 
ON t.id_pelanggan = p.id_pelanggan 
JOIN detail_transaksi d 
ON t.id_transaksi = d.id_transaksi 
JOIN produk pr 
ON d.id_produk = pr.id_produk 
ORDER BY t.id_transaksi, pr.nama_produk; 
SELECT 
p.nama_pelanggan, 
SUM(pr.harga * d.jumlah) AS total_pembelian 
FROM pelanggan p 
JOIN transaksi t 
ON p.id_pelanggan = t.id_pelanggan 
JOIN detail_transaksi d 
ON t.id_transaksi = d.id_transaksi 
JOIN produk pr 
ON d.id_produk = pr.id_produk 
GROUP BY p.id_pelanggan, p.nama_pelanggan 
ORDER BY total_pembelian DESC; 