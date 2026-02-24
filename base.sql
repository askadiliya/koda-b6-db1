DROP TABLE IF EXISTS peminjaman CASCADE;
DROP TABLE IF EXISTS buku CASCADE;
DROP TABLE IF EXISTS peminjam CASCADE;
DROP TABLE IF EXISTS petugas CASCADE;
DROP TABLE IF EXISTS rak_buku CASCADE;
DROP TABLE IF EXISTS kategori CASCADE;


CREATE TABLE kategori (
    id_kategori SERIAL PRIMARY KEY,
    nama_kategori VARCHAR(100) NOT NULL
);

INSERT INTO kategori (nama_kategori) VALUES
('Teknologi'),
('Novel'),
('Komik'),
('Sejarah'),
('Agama'),
('Pendidikan'),
('Bisnis'),
('Sains'),
('Kesehatan'),
('Motivasi');


CREATE TABLE rak_buku (
    id_rak SERIAL PRIMARY KEY,
    nama_rak VARCHAR(100) NOT NULL,
    lokasi_rak VARCHAR(150) NOT NULL
);
INSERT INTO rak_buku (nama_rak, lokasi_rak) VALUES
('Rak A1', 'Lantai 1 - Ruang Utama'),
('Rak A2', 'Lantai 1 - Ruang Utama'),
('Rak B1', 'Lantai 1 - Ruang Bacaan'),
('Rak B2', 'Lantai 1 - Ruang Bacaan'),
('Rak C1', 'Lantai 2 - Ruang Referensi'),
('Rak C2', 'Lantai 2 - Ruang Referensi'),
('Rak D1', 'Lantai 2 - Ruang Anak'),
('Rak D2', 'Lantai 2 - Ruang Anak'),
('Rak E1', 'Lantai 3 - Ruang Arsip'),
('Rak E2', 'Lantai 3 - Ruang Arsip');


CREATE TABLE petugas (
    id_petugas SERIAL PRIMARY KEY,
    nama_petugas VARCHAR(100) NOT NULL
);

INSERT INTO petugas (nama_petugas) VALUES
('Ahmad Fauzi'),
('Siti Nurhaliza'),
('Budi Santoso'),
('Rina Wulandari'),
('Dedi Pratama'),
('Ayu Lestari'),
('Rizky Ramadhan'),
('Maya Sari'),
('Hendra Wijaya'),
('Nina Oktaviani');

CREATE TABLE peminjam (
    id_peminjam SERIAL PRIMARY KEY,
    nama_peminjam VARCHAR(100) NOT NULL,
    alamat TEXT NOT NULL,
    no_hp VARCHAR(15) NOT NULL
);

INSERT INTO peminjam (nama_peminjam, alamat, no_hp) VALUES
('Diliyan Perkasa', 'Jl. Merdeka No. 10, Jakarta', '081234567890'),
('Andi Saputra', 'Jl. Sudirman No. 21, Bandung', '082345678901'),
('Rina Putri', 'Jl. Diponegoro No. 5, Surabaya', '083456789012'),
('Budi Hartono', 'Jl. Gatot Subroto No. 7, Medan', '084567890123'),
('Siti Aisyah', 'Jl. Ahmad Yani No. 15, Semarang', '085678901234'),
('Rahmat Hidayat', 'Jl. Pahlawan No. 8, Makassar', '086789012345'),
('Dewi Lestari', 'Jl. Imam Bonjol No. 12, Yogyakarta', '087890123456'),
('Fajar Nugroho', 'Jl. Cendrawasih No. 3, Palembang', '088901234567'),
('Nina Wulandari', 'Jl. Mawar No. 9, Malang', '089012345678'),
('Hendra Gunawan', 'Jl. Kenanga No. 14, Bekasi', '081345678999');


CREATE TABLE buku (
    id_buku SERIAL PRIMARY KEY,
    id_kategori INT NOT NULL,
    id_rak INT NOT NULL,
    judul VARCHAR(200) NOT NULL,
    pengarang VARCHAR(150) NOT NULL,
    penerbit VARCHAR(150) NOT NULL,
    tahun_terbit INT NOT NULL,
    stok INT NOT NULL,

    CONSTRAINT fk_kategori
        FOREIGN KEY (id_kategori)
        REFERENCES kategori(id_kategori)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_rak
        FOREIGN KEY (id_rak)
        REFERENCES rak_buku(id_rak)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO buku (
    id_kategori, id_rak,
    judul, pengarang, penerbit,
    tahun_terbit, stok
) VALUES
(1, 1, 'Belajar PostgreSQL Dasar', 'Andi Saputra', 'Informatika Press', 2022, 5),
(2, 2, 'Novel Senja di Ufuk Timur', 'Dewi Lestari', 'Gramedia', 2020, 10),
(3, 3, 'Komik Naruto Volume 1', 'Masashi Kishimoto', 'Elex Media', 2015, 7),
(4, 4, 'Sejarah Dunia Modern', 'Hendra Wijaya', 'Pustaka Ilmu', 2018, 4),
(5, 5, 'Fiqih Ibadah Lengkap', 'Ahmad Fauzi', 'Penerbit Muslim', 2019, 6),
(6, 6, 'Matematika SMA Kelas 12', 'Rina Wulandari', 'Erlangga', 2021, 12),
(7, 7, 'Strategi Bisnis UMKM', 'Budi Santoso', 'Bisnis Media', 2023, 8),
(8, 8, 'Fisika Dasar untuk Pemula', 'Maya Sari', 'Science Book', 2020, 9),
(9, 9, 'Panduan Hidup Sehat', 'Nina Oktaviani', 'Healthy Press', 2022, 3),
(10, 10, 'Motivasi Sukses Anak Muda', 'Rizky Ramadhan', 'Inspirasi Media', 2024, 15);


CREATE TABLE peminjaman (
    id_peminjaman SERIAL PRIMARY KEY,
    id_buku INT NOT NULL,
    id_peminjam INT NOT NULL,
    id_petugas INT NOT NULL,
    tanggal_pinjam DATE NOT NULL,
    tanggal_kembali DATE,
    status VARCHAR(50) NOT NULL,

    CONSTRAINT fk_buku
        FOREIGN KEY (id_buku)
        REFERENCES buku(id_buku)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_peminjam
        FOREIGN KEY (id_peminjam)
        REFERENCES peminjam(id_peminjam)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_petugas
        FOREIGN KEY (id_petugas)
        REFERENCES petugas(id_petugas)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO peminjaman (
    id_buku, id_peminjam, id_petugas,
    tanggal_pinjam, tanggal_kembali, status
) VALUES
(1, 1, 1, '2026-02-01', '2026-02-10', 'Dipinjam'),
(3, 2, 3, '2026-02-05', '2026-02-15', 'Dipinjam'),
(5, 3, 5, '2026-02-03', '2026-02-12', 'Dipinjam'),
(7, 4, 7, '2026-02-06', '2026-02-16', 'Dipinjam'),
(9, 5, 9, '2026-02-08', '2026-02-18', 'Dipinjam');

SELECT 
    p.id_peminjaman,
    b.judul,
    pm.nama_peminjam,
    pt.nama_petugas,
    p.tanggal_pinjam,
    p.tanggal_kembali,
    p.status
FROM peminjaman p
JOIN buku b ON p.id_buku = b.id_buku
JOIN peminjam pm ON p.id_peminjam = pm.id_peminjam
JOIN petugas pt ON p.id_petugas = pt.id_petugas;