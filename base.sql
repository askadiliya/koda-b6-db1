CREATE TABLE "kategori" (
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
SELECT nama_kategori FROM kategori;




CREATE TABLE "rak_buku" (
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
SELECT nama_rak, lokasi_rak FROM rak_buku;



CREATE TABLE "petugas" (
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
SELECT nama_petugas FROM petugas;


CREATE TABLE "peminjam" (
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
SELECT nama_peminjam, alamat, no_hp FROM peminjam;



CREATE TABLE "buku" (
    id_buku SERIAL PRIMARY KEY,
    id_kategori INT NOT NULL,
    id_rak INT NOT NULL,
    id_petugas INT NOT NULL,
    id_peminjam INT NULL,
    judul VARCHAR(200) NOT NULL,
    pengarang VARCHAR(150) NOT NULL,
    penerbit VARCHAR(150) NOT NULL,
    tahun_terbit INT NOT NULL,
    stok INT NOT NULL,
    tanggal_pinjam DATE NULL,
    tanggal_kembali DATE NULL,
    status VARCHAR(50) NOT NULL
);
INSERT INTO buku (
    id_kategori, id_rak, id_petugas, id_peminjam,
    judul, pengarang, penerbit, tahun_terbit,
    stok, tanggal_pinjam, tanggal_kembali, status
) VALUES
(1, 1, 1, 1, 'Belajar PostgreSQL Dasar', 'Andi Saputra', 'Informatika Press', 2022, 5, '2026-02-01', '2026-02-10', 'Dipinjam'),
(2, 2, 2, NULL, 'Novel Senja di Ufuk Timur', 'Dewi Lestari', 'Gramedia', 2020, 10, NULL, NULL, 'Tersedia'),
(3, 3, 3, 2, 'Komik Naruto Volume 1', 'Masashi Kishimoto', 'Elex Media', 2015, 7, '2026-02-05', '2026-02-15', 'Dipinjam'),
(4, 4, 4, NULL, 'Sejarah Dunia Modern', 'Hendra Wijaya', 'Pustaka Ilmu', 2018, 4, NULL, NULL, 'Tersedia'),
(5, 5, 5, 3, 'Fiqih Ibadah Lengkap', 'Ahmad Fauzi', 'Penerbit Muslim', 2019, 6, '2026-02-03', '2026-02-12', 'Dipinjam'),
(6, 6, 6, NULL, 'Matematika SMA Kelas 12', 'Rina Wulandari', 'Erlangga', 2021, 12, NULL, NULL, 'Tersedia'),
(7, 7, 7, 4, 'Strategi Bisnis UMKM', 'Budi Santoso', 'Bisnis Media', 2023, 8, '2026-02-06', '2026-02-16', 'Dipinjam'),
(8, 8, 8, NULL, 'Fisika Dasar untuk Pemula', 'Maya Sari', 'Science Book', 2020, 9, NULL, NULL, 'Tersedia'),
(9, 9, 9, 5, 'Panduan Hidup Sehat', 'Nina Oktaviani', 'Healthy Press', 2022, 3, '2026-02-08', '2026-02-18', 'Dipinjam'),
(10, 10, 10, NULL, 'Motivasi Sukses Anak Muda', 'Rizky Ramadhan', 'Inspirasi Media', 2024, 15, NULL, NULL, 'Tersedia');
SELECT judul, pengarang, tahun_terbit FROM buku;





