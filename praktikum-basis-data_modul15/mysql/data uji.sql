-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 14, 2026 at 02:58 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `praktikum_modul11`
--

-- --------------------------------------------------------

--
-- Table structure for table `bantuan_objek`
--

CREATE TABLE `bantuan_objek` (
  `id_bantuan` varchar(10) NOT NULL,
  `nama_bantuan` varchar(150) NOT NULL,
  `jenis_bantuan` varchar(50) NOT NULL,
  `tenggat_waktu` date NOT NULL,
  `atribut_khusus` json NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `bantuan_objek`
--

INSERT INTO `bantuan_objek` (`id_bantuan`, `nama_bantuan`, `jenis_bantuan`, `tenggat_waktu`, `atribut_khusus`) VALUES
('PB001', 'Beasiswa Prestasi Akademik PNM', 'Beasiswa Prestasi', '2026-11-30', '{\"target\": \"Mahasiswa berprestasi\", \"kategori\": \"Akademik\", \"persyaratan\": [\"KTM\", \"Transkrip Nilai\"]}'),
('PB002', 'Bantuan Biaya UKT Semester Genap', 'Bantuan Pendidikan', '2026-12-15', '{\"target\": \"Mahasiswa yang membutuhkan bantuan biaya pendidikan\", \"periode\": \"Semester Genap\", \"persyaratan\": [\"KTM\", \"Kartu Keluarga\"]}'),
('PB003', 'Bantuan Biaya Hidup Mahasiswa', 'Bantuan Ekonomi', '2026-12-20', '{\"target\": \"Mahasiswa dengan kondisi ekonomi kurang mampu\", \"prioritas\": \"Mahasiswa dengan kondisi ekonomi kurang mampu\", \"persyaratan\": [\"KTM\", \"Kartu Keluarga\", \"Surat Keterangan Penghasilan Orang Tua\", \"Surat Keterangan Tidak Mampu\"]}');

-- --------------------------------------------------------

--
-- Table structure for table `berkas_pendaftaran`
--

CREATE TABLE `berkas_pendaftaran` (
  `id_berkas` varchar(10) NOT NULL,
  `id_pendaftaran` varchar(10) NOT NULL,
  `nama_berkas` varchar(100) NOT NULL,
  `file_berkas` varchar(255) DEFAULT NULL,
  `tanggal_upload` datetime DEFAULT NULL,
  `status_verifikasi` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `berkas_pendaftaran`
--

INSERT INTO `berkas_pendaftaran` (`id_berkas`, `id_pendaftaran`, `nama_berkas`, `file_berkas`, `tanggal_upload`, `status_verifikasi`) VALUES
('B001', 'P001', 'Kartu Tanda Mahasiswa', 'ktm_akbar.pdf', '2026-10-01 00:00:00', 'Terverifikasi'),
('B002', 'P001', 'Kartu Keluarga', 'kk_akbar.pdf', '2026-10-01 00:00:00', 'Terverifikasi'),
('B003', 'P002', 'Kartu Tanda Mahasiswa', 'ktm_annisa.pdf', '2026-10-02 00:00:00', 'Menunggu'),
('B004', 'P002', 'Kartu Keluarga', 'kk_annisa.pdf', '2026-10-02 00:00:00', 'Menunggu'),
('B005', 'P003', 'Kartu Tanda Mahasiswa', 'ktm_nazril.pdf', '2026-10-05 00:00:00', 'Menunggu'),
('B006', 'P003', 'Kartu Keluarga', 'kk_nazril.pdf', '2026-10-05 00:00:00', 'Menunggu');

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `id_kategori` varchar(10) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL,
  `deskripsi` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`id_kategori`, `nama_kategori`, `deskripsi`) VALUES
('K001', 'Beasiswa Prestasi', 'Bantuan untuk mahasiswa berprestasi'),
('K002', 'Bantuan Ekonomi', 'Bantuan untuk mahasiswa yang membutuhkan'),
('K003', 'Bantuan Pendidikan', 'Bantuan untuk menunjang biaya pendidikan');

-- --------------------------------------------------------

--
-- Table structure for table `mahasiswa`
--

CREATE TABLE `mahasiswa` (
  `id_mahasiswa` varchar(10) NOT NULL,
  `nim` varchar(20) NOT NULL,
  `nama_mahasiswa` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `mahasiswa`
--

INSERT INTO `mahasiswa` (`id_mahasiswa`, `nim`, `nama_mahasiswa`) VALUES
('M001', '264311033', 'Akbar Putra Pratama'),
('M002', '264311036', 'Annisa Nimasturna'),
('M003', '264311052', 'Nazril Desta');

-- --------------------------------------------------------

--
-- Table structure for table `pendaftaran`
--

CREATE TABLE `pendaftaran` (
  `id_pendaftaran` varchar(10) NOT NULL,
  `id_mahasiswa` varchar(10) NOT NULL,
  `id_program` varchar(10) NOT NULL,
  `tanggal_daftar` datetime DEFAULT NULL,
  `status_pengajuan` varchar(30) NOT NULL,
  `catatan_verifikasi` text,
  `tanggal_verifikasi` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pendaftaran`
--

INSERT INTO `pendaftaran` (`id_pendaftaran`, `id_mahasiswa`, `id_program`, `tanggal_daftar`, `status_pengajuan`, `catatan_verifikasi`, `tanggal_verifikasi`) VALUES
('P001', 'M001', 'PB001', '2026-10-01 00:00:00', 'Diterima', NULL, NULL),
('P002', 'M002', 'PB001', '2026-10-02 00:00:00', 'Dalam Verifikasi', NULL, NULL),
('P003', 'M003', 'PB002', '2026-10-05 00:00:00', 'Diterima', 'Dokumen telah diverifikasi', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `program_bantuan`
--

CREATE TABLE `program_bantuan` (
  `id_program` varchar(10) NOT NULL,
  `nama_program` varchar(150) NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `tenggat_waktu` date NOT NULL,
  `spesifikasi` json NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `program_bantuan`
--

INSERT INTO `program_bantuan` (`id_program`, `nama_program`, `kategori`, `tenggat_waktu`, `spesifikasi`) VALUES
('PB001', 'Beasiswa Prestasi Akademik PNM', 'Beasiswa', '2026-11-30', '{\"jenis\": \"Beasiswa Prestasi\", \"target\": \"Mahasiswa berprestasi\", \"kategori\": \"Akademik\", \"persyaratan\": [\"KTM\", \"Transkrip Nilai\"]}'),
('PB002', 'Bantuan Biaya UKT Semester Genap', 'Bantuan', '2026-12-15', '{\"jenis\": \"Bantuan Pendidikan\", \"target\": \"Mahasiswa yang membutuhkan bantuan biaya pendidikan\", \"periode\": \"Semester Ganjil\", \"persyaratan\": [\"KTM\", \"Kartu Keluarga\"]}'),
('PB003', 'Bantuan Biaya Hidup Mahasiswa', 'Bantuan Ekonomi', '2026-12-20', '{\"jenis\": \"Bantuan Ekonomi\", \"target\": \"Mahasiswa dengan kondisi ekonomi kurang mampu\", \"prioritas\": \"Mahasiswa dengan kondisi ekonomi kurang mampu\", \"persyaratan\": [\"KTM\", \"Kartu Keluarga\", \"Surat Keterangan Penghasilan Orang Tua\", \"Surat Keterangan Tidak Mampu\"]}');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bantuan_objek`
--
ALTER TABLE `bantuan_objek`
  ADD PRIMARY KEY (`id_bantuan`);

--
-- Indexes for table `berkas_pendaftaran`
--
ALTER TABLE `berkas_pendaftaran`
  ADD PRIMARY KEY (`id_berkas`),
  ADD KEY `fk_berkas_pendaftaran` (`id_pendaftaran`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`id_kategori`);

--
-- Indexes for table `mahasiswa`
--
ALTER TABLE `mahasiswa`
  ADD PRIMARY KEY (`id_mahasiswa`),
  ADD UNIQUE KEY `nim` (`nim`);

--
-- Indexes for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD PRIMARY KEY (`id_pendaftaran`),
  ADD KEY `fk_pendaftaran_mahasiswa` (`id_mahasiswa`),
  ADD KEY `fk_pendaftaran_program` (`id_program`),
  ADD KEY `idx_pendaftaran_status` (`status_pengajuan`);

--
-- Indexes for table `program_bantuan`
--
ALTER TABLE `program_bantuan`
  ADD PRIMARY KEY (`id_program`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `berkas_pendaftaran`
--
ALTER TABLE `berkas_pendaftaran`
  ADD CONSTRAINT `fk_berkas_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `pendaftaran`
--
ALTER TABLE `pendaftaran`
  ADD CONSTRAINT `fk_pendaftaran_mahasiswa` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pendaftaran_program` FOREIGN KEY (`id_program`) REFERENCES `program_bantuan` (`id_program`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;

