-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Jan 2026 pada 12.09
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `tambang_db`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `cadangan`
--

CREATE TABLE `cadangan` (
  `kd_cad` varchar(20) NOT NULL,
  `nm_kpl` varchar(100) DEFAULT NULL,
  `bulan` varchar(20) DEFAULT NULL,
  `tahun` varchar(10) DEFAULT NULL,
  `no_iup` varchar(50) DEFAULT NULL,
  `laut` varchar(100) DEFAULT NULL,
  `luas` varchar(100) DEFAULT NULL,
  `ddh` varchar(50) DEFAULT NULL,
  `idh` varchar(50) DEFAULT NULL,
  `tdh` varchar(50) DEFAULT NULL,
  `pdh` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `cadangan`
--

INSERT INTO `cadangan` (`kd_cad`, `nm_kpl`, `bulan`, `tahun`, `no_iup`, `laut`, `luas`, `ddh`, `idh`, `tdh`, `pdh`) VALUES
('CAD001', 'KIP Timah 1', 'Januari', '2026', 'IUP-001', 'Laut Jawa', '500 Ha', '1500', '1200', '2700', '3000'),
('CAD002', 'KIP Berdikari', 'Februari', '2026', 'IUP-002', 'Selat Karimata', '350 Ha', '1100', '900', '2000', '2200'),
('CAD003', 'Dredger Pioneer', 'Maret', '2026', 'IUP-003', 'Laut Natuna', '600 Ha', '1800', '1400', '3200', '3500');

-- --------------------------------------------------------

--
-- Struktur dari tabel `iup`
--

CREATE TABLE `iup` (
  `no_iup` varchar(50) NOT NULL,
  `lokasi` varchar(255) DEFAULT NULL,
  `no_sk` varchar(100) DEFAULT NULL,
  `tgl_berlaku` varchar(50) DEFAULT NULL,
  `no_sert` varchar(100) DEFAULT NULL,
  `ket` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `iup`
--

INSERT INTO `iup` (`no_iup`, `lokasi`, `no_sk`, `tgl_berlaku`, `no_sert`, `ket`) VALUES
('IUP-001', 'Bangka Belitung', 'SK-100/TM/2023', '2033-01-01', 'SERT-5001', 'Berlaku Aktif'),
('IUP-002', 'Kalimantan Selatan', 'SK-105/TM/2024', '2034-05-12', 'SERT-5002', 'Berlaku Aktif'),
('IUP-003', 'Sulawesi Tenggara', 'SK-201/TM/2025', '2035-11-20', 'SERT-5003', 'Dalam Perpanjangan');

-- --------------------------------------------------------

--
-- Struktur dari tabel `kapal`
--

CREATE TABLE `kapal` (
  `nm_kpl` varchar(100) NOT NULL,
  `instansi` varchar(100) DEFAULT NULL,
  `dlm_gali` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `kapal`
--

INSERT INTO `kapal` (`nm_kpl`, `instansi`, `dlm_gali`) VALUES
('Dredger Pioneer', 'Dinas ESDM', '30 Meter'),
('KIP Berdikari', 'PT. Tambang Jaya', '18 Meter'),
('KIP Timah 1', 'PT. Timah Tbk', '25 Meter');

-- --------------------------------------------------------

--
-- Struktur dari tabel `realisasi`
--

CREATE TABLE `realisasi` (
  `kd_real` varchar(20) NOT NULL,
  `kd_cad` varchar(20) DEFAULT NULL,
  `dsb` varchar(50) DEFAULT NULL,
  `isb` varchar(50) DEFAULT NULL,
  `tsb` varchar(50) DEFAULT NULL,
  `psb` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `realisasi`
--

INSERT INTO `realisasi` (`kd_real`, `kd_cad`, `dsb`, `isb`, `tsb`, `psb`) VALUES
('REAL001', 'CAD001', '1450', '1150', '2600', '2900'),
('REAL002', 'CAD002', '1050', '850', '1900', '2150'),
('REAL003', 'CAD003', '1750', '1350', '3100', '3400');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `cadangan`
--
ALTER TABLE `cadangan`
  ADD PRIMARY KEY (`kd_cad`);

--
-- Indeks untuk tabel `iup`
--
ALTER TABLE `iup`
  ADD PRIMARY KEY (`no_iup`);

--
-- Indeks untuk tabel `kapal`
--
ALTER TABLE `kapal`
  ADD PRIMARY KEY (`nm_kpl`);

--
-- Indeks untuk tabel `realisasi`
--
ALTER TABLE `realisasi`
  ADD PRIMARY KEY (`kd_real`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
