-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 26, 2026 at 10:41 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_umkm`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`SFFS`@`localhost` PROCEDURE `KurangiStok` (IN `p_produk_id` INT, IN `p_jumlah` INT)   BEGIN
    UPDATE produk 
    SET stok = stok - p_jumlah 
    WHERE produk_id = p_produk_id;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `akun`
--

CREATE TABLE `akun` (
  `id` int(11) NOT NULL,
  `kode_akun` varchar(20) NOT NULL,
  `nama_akun` varchar(100) NOT NULL,
  `header_akun` int(11) NOT NULL COMMENT '1:Aset, 2:Liabilitas, 3:Ekuitas, 4:Pendapatan, 5:HPP, 6:Beban',
  `saldo_normal` enum('Debit','Kredit') NOT NULL DEFAULT 'Debit'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `akun`
--

INSERT INTO `akun` (`id`, `kode_akun`, `nama_akun`, `header_akun`, `saldo_normal`) VALUES
(1, '11100', 'Kas', 1, 'Debit'),
(2, '11200', 'Bank / E-Wallet', 1, 'Debit'),
(3, '11400', 'Persediaan Bahan Baku', 1, 'Debit'),
(4, '11500', 'Persediaan Produk Jadi', 1, 'Debit'),
(5, '11600', 'Perlengkapan', 1, 'Debit'),
(6, '12000', 'Aset Tetap (Kendaraan)', 1, 'Debit'),
(7, '12100', 'Aset Tetap (Peralatan)', 1, 'Debit'),
(8, '12900', 'Akumulasi Penyusutan', 1, 'Kredit'),
(9, '21100', 'Utang Usaha', 2, 'Kredit'),
(10, '21200', 'Utang Gaji', 2, 'Kredit'),
(11, '21300', 'Pendapatan Diterima di Muka', 2, 'Kredit'),
(12, '31000', 'Modal Pemilik', 3, 'Kredit'),
(13, '32000', 'Laba Ditahan', 3, 'Kredit'),
(14, '33000', 'Prive', 3, 'Debit'),
(15, '41000', 'Penjualan Dimsum', 4, 'Kredit'),
(17, '51000', 'Beban Pokok Penjualan (HPP)', 5, 'Debit'),
(18, '61000', 'Beban Gaji & Upah', 6, 'Debit'),
(19, '62000', 'Beban Iklan & Promosi', 6, 'Debit'),
(21, '64000', 'Beban Penyusutan', 6, 'Debit'),
(22, '65000', 'Beban Perlengkapan', 6, 'Debit'),
(23, '69000', 'Beban Lain-Lain', 6, 'Debit'),
(31, '21400', 'Utang Beban (Sewa/Listrik)', 2, 'Kredit'),
(32, '66000', 'Beban Sewa', 6, 'Debit'),
(33, '67000', 'Beban Listrik & Air', 6, 'Debit');

-- --------------------------------------------------------

--
-- Table structure for table `aset`
--

CREATE TABLE `aset` (
  `aset_id` int(11) NOT NULL,
  `kode_aset` varchar(50) NOT NULL,
  `nama_aset` varchar(255) NOT NULL,
  `merk` varchar(100) DEFAULT NULL,
  `kategori` varchar(50) NOT NULL,
  `lokasi` varchar(100) DEFAULT NULL,
  `tanggal_perolehan` date NOT NULL,
  `harga_perolehan` decimal(18,2) NOT NULL,
  `masa_manfaat` int(3) NOT NULL,
  `nilai_sisa` decimal(18,2) NOT NULL DEFAULT 0.00,
  `metode_penyusutan` varchar(50) NOT NULL DEFAULT 'Garis Lurus',
  `akumulasi_penyusutan` decimal(18,2) DEFAULT 0.00,
  `nilai_buku` decimal(18,2) DEFAULT 0.00,
  `status` enum('Aktif','Rusak','Dijual','Hilang') DEFAULT 'Aktif',
  `pic` varchar(100) DEFAULT NULL,
  `foto` varchar(255) DEFAULT 'default_aset.png',
  `catatan` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `aset`
--

INSERT INTO `aset` (`aset_id`, `kode_aset`, `nama_aset`, `merk`, `kategori`, `lokasi`, `tanggal_perolehan`, `harga_perolehan`, `masa_manfaat`, `nilai_sisa`, `metode_penyusutan`, `akumulasi_penyusutan`, `nilai_buku`, `status`, `pic`, `foto`, `catatan`, `created_at`, `updated_at`) VALUES
(6, 'AST001', 'Food Chopper', 'Philips', 'Elektronik', 'Dapur', '2023-10-18', 1200000.00, 4, 120000.00, 'Garis Lurus', 562500.00, 637500.00, 'Aktif', 'Raja Nabila Putri', 'default.png', '', '2025-11-26 16:43:49', '2025-12-05 12:58:44'),
(7, 'AST002', 'Kulkas', 'Polytron', 'Elektronik', 'Dapur', '2023-11-22', 2000000.00, 4, 200000.00, 'Garis Lurus', 900000.00, 1100000.00, 'Aktif', 'Raja Nabila Putri', 'default.png', '', '2025-11-26 16:47:26', '2025-12-05 12:58:44'),
(8, 'AST003', 'Hp', 'Samsung', 'Elektronik', 'Admin', '2025-01-02', 1600000.00, 4, 160000.00, 'Garis Lurus', 330000.00, 1270000.00, 'Aktif', 'Raja Nabila Putri', 'default.png', '', '2025-11-26 16:48:43', '2025-12-05 12:58:44'),
(9, 'AST004', 'HP 2', 'Samsung', 'Elektronik', 'Marketing', '2025-02-13', 1600000.00, 4, 160000.00, 'Garis Lurus', 270000.00, 1330000.00, 'Aktif', 'Rienda Syifa Amelia', 'default.png', '', '2025-11-26 16:49:35', '2025-12-05 12:58:44'),
(10, 'AST005', 'Printer Thermal Bluetooth', 'Iware', 'Elektronik', 'Admin', '2025-02-14', 300000.00, 4, 30000.00, 'Garis Lurus', 50625.00, 249375.00, 'Aktif', 'Siti Ferda Fatinah Sessu', 'default.png', '', '2025-11-26 16:51:05', '2025-12-05 12:58:44'),
(11, 'AST006', 'Kompor High Pressure', 'Rinnai', 'Peralatan', 'Dapur', '2023-11-01', 650000.00, 4, 65000.00, 'Garis Lurus', 304688.00, 345313.00, 'Aktif', 'Raja Nabila Putri', 'default.png', '', '2025-11-26 16:52:44', '2025-12-05 12:58:44'),
(12, 'AST007', 'Meja Stainless ', '-', 'Peralatan', 'Packing', '2023-07-26', 1100000.00, 4, 110000.00, 'Garis Lurus', 577500.00, 522500.00, 'Aktif', 'Andhika Youngki Pratama', 'default.png', '', '2025-11-26 16:56:44', '2025-12-05 12:58:44'),
(13, 'AST008', 'Panci Dandang 40cm', 'Orchid', 'Peralatan', 'Dapur', '2023-07-26', 400000.00, 4, 40000.00, 'Garis Lurus', 210000.00, 190000.00, 'Aktif', 'Raja Nabila Putri', 'default.png', '', '2025-11-26 16:57:55', '2025-12-05 12:58:44'),
(14, 'AST009', 'Rak Besi Siku', '-', 'Furniture', 'Packing', '2024-03-14', 600000.00, 4, 60000.00, 'Garis Lurus', 225000.00, 375000.00, 'Aktif', 'Tanri Indra', 'default.png', '', '2025-11-26 16:59:38', '2025-12-05 12:58:44'),
(15, 'AST010', 'motor operasional', 'Honda Beat Second', 'Kendaraan', 'toko', '2024-08-28', 8000000.00, 8, 800000.00, 'Garis Lurus', 1125000.00, 6875000.00, 'Aktif', 'Siti Ferda Fatinah Sessu', 'default.png', '', '2025-11-26 17:01:09', '2025-12-05 12:58:44');

-- --------------------------------------------------------

--
-- Table structure for table `bahan_baku`
--

CREATE TABLE `bahan_baku` (
  `bahan_id` int(11) NOT NULL,
  `kode_bahan` varchar(50) DEFAULT NULL,
  `nama_bahan` varchar(255) NOT NULL,
  `tipe_bahan` varchar(50) DEFAULT 'Kering',
  `kategori` varchar(100) DEFAULT NULL,
  `merk` varchar(100) DEFAULT NULL,
  `lokasi_penyimpanan` varchar(100) DEFAULT NULL,
  `supplier_id` varchar(50) DEFAULT NULL,
  `satuan` varchar(50) DEFAULT 'pcs',
  `isi_satuan` decimal(10,2) DEFAULT 1.00,
  `faktor_konversi` varchar(100) DEFAULT NULL,
  `harga_satuan` decimal(15,2) DEFAULT 0.00,
  `stok` decimal(10,2) DEFAULT 0.00,
  `status` enum('Aktif','Nonaktif') DEFAULT 'Aktif',
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `bahan_baku`
--

INSERT INTO `bahan_baku` (`bahan_id`, `kode_bahan`, `nama_bahan`, `tipe_bahan`, `kategori`, `merk`, `lokasi_penyimpanan`, `supplier_id`, `satuan`, `isi_satuan`, `faktor_konversi`, `harga_satuan`, `stok`, `status`, `created_at`, `updated_at`, `deleted_at`) VALUES
(4, 'BB001', 'Tabung Gas 3kg', 'Perlengkapan', 'ATK', '-', 'Dapur', 'PM004', 'Tabung', 1.00, '', 150000.00, 6.00, 'Aktif', '2025-11-26 17:06:03', '2025-12-06 14:20:23', NULL),
(5, 'BB002', 'Kuali', 'Perlengkapan', 'ATK', '-', 'Dapur', 'PM003', 'Unit', 1.00, '', 150000.00, 4.00, 'Aktif', '2025-11-26 17:06:46', '2025-12-06 14:21:46', NULL),
(6, 'BB003', 'Banner', 'Perlengkapan', 'ATK', '-', 'Toko', 'PM002', 'Pcs', 1.00, '', 100000.00, 3.00, 'Aktif', '2025-11-26 17:08:14', '2025-12-06 14:22:42', NULL),
(7, 'BB004', 'Daging Ayam Fillet', 'Olahan', 'Daging', '-', '', 'PM001', 'Kg', 8.00, '', 416000.00, 1.00, 'Aktif', '2025-11-26 17:28:41', '2025-12-06 14:23:03', NULL),
(8, 'BB005', 'Kulit Ayam', 'Olahan', 'Kulit', '', '', 'PM001', 'Kg', 2.00, '', 40000.00, 3.00, 'Aktif', '2025-11-26 17:30:12', '2025-12-06 13:24:54', NULL),
(9, 'BB006', 'Tepung Tapioka', 'Kering', 'Tepung', '', '', 'PM001', 'Kg', 2.00, '', 48000.00, 7.00, 'Aktif', '2025-11-26 17:31:14', '2025-12-06 14:23:24', NULL),
(10, 'BB007', 'Kulit Pangsit', 'Olahan', 'Kulit', '', '', 'PM001', 'Pack', 45.00, '', 13000.00, 11.00, 'Aktif', '2025-11-26 17:33:25', '2025-12-06 13:24:47', NULL),
(11, 'BB008', 'Saus Tiram', 'Basah', 'Saus', 'lee kum kee', '', 'PM001', 'Botol', 1.00, '', 45000.00, 3.00, 'Aktif', '2025-11-26 17:35:10', '2025-11-26 17:35:10', NULL),
(12, 'BB009', 'Minyak Wijen', 'Basah', 'Minyak', '', '', 'PM001', 'Ml', 600.00, '', 45000.00, 2.00, 'Aktif', '2025-11-26 17:36:00', '2025-12-06 13:24:47', NULL),
(13, 'BB010', 'Kecap Asin', 'Basah', 'Saus', 'ABC', '', 'PM001', 'Ml', 600.00, '', 18000.00, 3.00, 'Aktif', '2025-11-26 17:36:50', '2025-12-06 13:24:50', NULL),
(14, 'BB011', 'kaldu jamur', 'Olahan', 'Bumbu', 'totole', '', 'PM001', 'Gram', 400.00, '', 45000.00, 2.00, 'Aktif', '2025-11-26 17:37:45', '2025-11-26 17:37:45', NULL),
(15, 'BB012', 'Lada Putih', 'Kering', 'Bumbu', 'koepoe koepoe (besar)', '', 'PM001', 'Pack', 1.00, '', 30000.00, 2.00, 'Aktif', '2025-11-26 17:38:34', '2025-12-06 13:24:50', NULL),
(16, 'BB013', 'Mayones', 'Basah', 'Saus', 'mamayo', '', 'PM004', 'Kg', 1.00, '', 29000.00, 6.00, 'Aktif', '2025-11-26 17:40:02', '2025-11-26 17:40:02', NULL),
(17, 'BB014', 'Saus Sambal', 'Basah', 'Saus', 'Del monte', '', 'PM004', 'Kg', 1.00, '', 25000.00, 2.00, 'Aktif', '2025-11-26 17:40:51', '2025-11-26 17:40:51', NULL),
(18, 'BB015', 'Keju slice', 'Kering', 'Bumbu', '', '', 'PM004', 'Pack', 10.00, '', 12000.00, 13.00, 'Aktif', '2025-11-26 17:42:18', '2025-12-06 14:24:06', NULL),
(19, 'BB016', 'Mozarella', 'Kering', 'Bumbu', 'perfetto', '', 'PM004', 'Gram', 250.00, '', 35000.00, 2.00, 'Aktif', '2025-11-26 17:43:21', '2025-12-06 14:24:23', NULL),
(20, 'BB017', 'Nori/parsley', 'Kering', 'Bumbu', 'Aonori', '', 'PM004', 'Botol', 1.00, '', 15000.00, 2.00, 'Aktif', '2025-11-26 17:44:09', '2025-11-26 17:44:09', NULL),
(21, 'BB018', 'Minyak goreng', 'Basah', 'Minyak', 'Rose Brand', '', 'PM004', 'Liter', 2.00, '', 35000.00, 4.00, 'Aktif', '2025-11-26 17:44:58', '2025-12-06 13:24:50', NULL),
(22, 'BB019', 'Cabai Kering', 'Kering', 'Sayur', '', '', 'PM001', 'Gram', 250.00, '', 20000.00, 3.00, 'Aktif', '2025-11-26 17:45:39', '2025-12-06 14:24:37', NULL),
(23, 'BB020', 'Ebi Kering', 'Kering', 'Sayur', '', '', 'PM001', 'Gram', 100.00, '', 15000.00, 2.00, 'Aktif', '2025-11-26 17:46:11', '2025-11-26 17:46:11', NULL),
(24, 'BB021', 'Gas kaleng', 'Perlengkapan', 'Gas', 'Tokai', '', 'PM004', 'Botol', 1.00, '', 20000.00, 5.00, 'Aktif', '2025-11-26 17:47:35', '2025-12-06 13:24:41', NULL),
(25, 'BB022', 'Alufoil Tray', 'Perlengkapan', 'ATK', '', '', 'PM002', 'Pcs', 1.00, '', 1200.00, 802.00, 'Aktif', '2025-11-26 17:48:40', '2025-12-06 14:24:57', NULL),
(26, 'BB023', 'Sumpit', 'Perlengkapan', 'Kemasan', '', '', 'PM002', 'Pcs', 1.00, '', 300.00, 802.00, 'Aktif', '2025-11-26 17:49:31', '2025-12-06 14:25:18', NULL),
(27, 'BB024', 'Plastik Saus', 'Perlengkapan', 'Kemasan', '', '', 'PM002', 'Pack', 100.00, '', 5000.00, 19.00, 'Aktif', '2025-11-26 17:50:45', '2025-12-06 14:25:30', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `detail_pembelian`
--

CREATE TABLE `detail_pembelian` (
  `detail_pembelian_id` int(11) NOT NULL,
  `pembelian_id` int(11) NOT NULL,
  `bahan_id` int(11) NOT NULL,
  `jumlah_pesan` int(11) NOT NULL,
  `jumlah_diterima` int(11) NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `detail_penjualan`
--

CREATE TABLE `detail_penjualan` (
  `detail_penjualan_id` int(11) NOT NULL,
  `penjualan_id` int(11) NOT NULL,
  `produk_id` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_modal` decimal(15,2) NOT NULL,
  `harga_jual` decimal(15,2) NOT NULL,
  `subtotal` decimal(15,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `detail_penjualan`
--

INSERT INTO `detail_penjualan` (`detail_penjualan_id`, `penjualan_id`, `produk_id`, `jumlah`, `harga_modal`, `harga_jual`, `subtotal`) VALUES
(6, 13, 2, 1, 0.00, 33000.00, 33000.00),
(7, 14, 8, 1, 0.00, 35000.00, 35000.00),
(8, 15, 10, 1, 0.00, 27000.00, 27000.00),
(9, 16, 4, 3, 0.00, 28000.00, 84000.00),
(10, 17, 16, 1, 0.00, 24000.00, 24000.00),
(11, 17, 7, 3, 0.00, 24000.00, 72000.00),
(12, 18, 11, 2, 0.00, 38000.00, 76000.00),
(13, 18, 24, 1, 0.00, 3500.00, 3500.00),
(14, 19, 7, 5, 0.00, 24000.00, 120000.00),
(15, 21, 13, 1, 7350.00, 19000.00, 19000.00),
(16, 22, 1, 1, 10800.00, 24000.00, 24000.00),
(17, 23, 7, 1, 9950.00, 24000.00, 24000.00),
(18, 24, 13, 1, 7350.00, 19000.00, 19000.00),
(19, 27, 13, 1, 7350.00, 19000.00, 19000.00),
(20, 28, 7, 1, 9950.00, 24000.00, 24000.00),
(21, 28, 13, 7, 7350.00, 19000.00, 133000.00),
(22, 29, 8, 1, 15500.00, 35000.00, 35000.00),
(23, 31, 1, 1, 10800.00, 24000.00, 24000.00),
(24, 32, 14, 1, 11700.00, 27000.00, 27000.00),
(25, 33, 10, 1, 11625.00, 27000.00, 27000.00);

-- --------------------------------------------------------

--
-- Table structure for table `jurnal_umum`
--

CREATE TABLE `jurnal_umum` (
  `id_jurnal` int(11) NOT NULL,
  `id_transaksi` varchar(50) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `kode_akun` varchar(20) NOT NULL,
  `debit` decimal(15,2) DEFAULT 0.00,
  `kredit` decimal(15,2) DEFAULT 0.00,
  `keterangan` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `jurnal_umum`
--

INSERT INTO `jurnal_umum` (`id_jurnal`, `id_transaksi`, `tanggal`, `kode_akun`, `debit`, `kredit`, `keterangan`, `created_at`, `updated_at`) VALUES
(13, 'PJ-0002', '2025-11-26', '11100', 25000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0002', '2025-11-26 13:22:38', NULL),
(14, 'PJ-0002', '2025-11-26', '41000', 0.00, 25000.00, 'Pendapatan Penjualan: PJ-0002', '2025-11-26 13:22:38', NULL),
(15, 'PJ-0003', '2025-11-26', '11100', 25000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0003', '2025-11-26 13:24:21', NULL),
(16, 'PJ-0003', '2025-11-26', '41000', 0.00, 25000.00, 'Pendapatan Penjualan: PJ-0003', '2025-11-26 13:24:21', NULL),
(57, 'PJ-0001', '2025-11-26', '11100', 33000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0001', '2025-11-26 18:25:50', NULL),
(58, 'PJ-0001', '2025-11-26', '41000', 0.00, 33000.00, 'Pendapatan Penjualan: PJ-0001', '2025-11-26 18:25:50', NULL),
(59, 'PJ-0001', '2025-05-15', '11100', 33000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0001', '2025-11-26 18:26:34', NULL),
(60, 'PJ-0001', '2025-05-15', '41000', 0.00, 33000.00, 'Pendapatan Penjualan: PJ-0001', '2025-11-26 18:26:34', NULL),
(61, 'PJ-0002', '2025-05-19', '11100', 35000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0002', '2025-11-26 18:27:10', NULL),
(62, 'PJ-0002', '2025-05-19', '41000', 0.00, 35000.00, 'Pendapatan Penjualan: PJ-0002', '2025-11-26 18:27:10', NULL),
(63, 'PJ-0003', '2025-05-14', '11100', 27000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0003', '2025-11-26 18:27:41', NULL),
(64, 'PJ-0003', '2025-05-14', '41000', 0.00, 27000.00, 'Pendapatan Penjualan: PJ-0003', '2025-11-26 18:27:41', NULL),
(65, 'PJ-0004', '2025-11-26', '11100', 84000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0004', '2025-11-26 18:28:03', NULL),
(66, 'PJ-0004', '2025-11-26', '41000', 0.00, 84000.00, 'Pendapatan Penjualan: PJ-0004', '2025-11-26 18:28:03', NULL),
(67, 'PJ-0005', '2025-11-26', '11100', 96000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0005', '2025-11-26 18:28:45', NULL),
(68, 'PJ-0005', '2025-11-26', '41000', 0.00, 96000.00, 'Pendapatan Penjualan: PJ-0005', '2025-11-26 18:28:45', NULL),
(69, 'PJ-0006', '2025-11-26', '11100', 79500.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0006', '2025-11-26 18:29:08', NULL),
(70, 'PJ-0006', '2025-11-26', '41000', 0.00, 79500.00, 'Pendapatan Penjualan: PJ-0006', '2025-11-26 18:29:08', NULL),
(71, 'PJ-0007', '2025-11-26', '11100', 120000.00, 0.00, 'Penerimaan Kas Penjualan: PJ-0007', '2025-11-26 18:29:31', NULL),
(72, 'PJ-0007', '2025-11-26', '41000', 0.00, 120000.00, 'Pendapatan Penjualan: PJ-0007', '2025-11-26 18:29:31', NULL),
(75, 'PJ-0008', '2025-11-29', '11100', 19000.00, 0.00, 'Kas Penjualan PJ-0008', '2025-11-29 12:34:42', NULL),
(76, 'PJ-0008', '2025-11-29', '41000', 0.00, 19000.00, 'Pendapatan PJ-0008', '2025-11-29 12:34:42', NULL),
(77, 'PJ-0008', '2025-11-29', '51000', 7350.00, 0.00, 'HPP PJ-0008', '2025-11-29 12:34:42', NULL),
(78, 'PJ-0008', '2025-11-29', '11500', 0.00, 7350.00, 'Kurang Stok PJ-0008', '2025-11-29 12:34:42', NULL),
(79, 'PJ-0009', '2025-11-29', '11100', 24000.00, 0.00, 'Kas Penjualan PJ-0009', '2025-11-29 12:45:17', NULL),
(80, 'PJ-0009', '2025-11-29', '41000', 0.00, 24000.00, 'Pendapatan PJ-0009', '2025-11-29 12:45:17', NULL),
(81, 'PJ-0009', '2025-11-29', '51000', 10800.00, 0.00, 'HPP PJ-0009', '2025-11-29 12:45:17', NULL),
(82, 'PJ-0009', '2025-11-29', '11500', 0.00, 10800.00, 'Kurang Stok PJ-0009', '2025-11-29 12:45:17', NULL),
(83, 'PJ-0010', '2025-11-29', '11100', 24000.00, 0.00, 'Kas PJ-0010', '2025-11-29 13:06:12', NULL),
(84, 'PJ-0010', '2025-11-29', '41000', 0.00, 24000.00, 'Pendapatan PJ-0010', '2025-11-29 13:06:12', NULL),
(85, 'PJ-0010', '2025-11-29', '51000', 9950.00, 0.00, 'HPP PJ-0010', '2025-11-29 13:06:12', NULL),
(86, 'PJ-0010', '2025-11-29', '11500', 0.00, 9950.00, 'Kurang Stok PJ-0010', '2025-11-29 13:06:12', NULL),
(87, 'PJ-0011', '2025-11-29', '11100', 19000.00, 0.00, 'Kas PJ-0011', '2025-11-29 13:12:24', NULL),
(88, 'PJ-0011', '2025-11-29', '41000', 0.00, 19000.00, 'Pendapatan PJ-0011', '2025-11-29 13:12:24', NULL),
(89, 'PJ-0011', '2025-11-29', '51000', 7350.00, 0.00, 'HPP PJ-0011', '2025-11-29 13:12:24', NULL),
(90, 'PJ-0011', '2025-11-29', '11500', 0.00, 7350.00, 'Kurang Stok PJ-0011', '2025-11-29 13:12:24', NULL),
(93, 'PJ-0012', '2025-12-01', '11100', 19000.00, 0.00, 'Kas PJ-0012', '2025-12-01 04:56:06', NULL),
(94, 'PJ-0012', '2025-12-01', '41000', 0.00, 19000.00, 'Pendapatan PJ-0012', '2025-12-01 04:56:06', NULL),
(95, 'PJ-0012', '2025-12-01', '51000', 7350.00, 0.00, 'HPP PJ-0012', '2025-12-01 04:56:06', NULL),
(96, 'PJ-0012', '2025-12-01', '11500', 0.00, 7350.00, 'Kurang Stok PJ-0012', '2025-12-01 04:56:06', NULL),
(97, 'PJ-0013', '2025-12-01', '11100', 157000.00, 0.00, 'Kas PJ-0013', '2025-12-01 04:59:47', NULL),
(98, 'PJ-0013', '2025-12-01', '41000', 0.00, 157000.00, 'Pendapatan PJ-0013', '2025-12-01 04:59:47', NULL),
(99, 'PJ-0013', '2025-12-01', '51000', 61400.00, 0.00, 'HPP PJ-0013', '2025-12-01 04:59:47', NULL),
(100, 'PJ-0013', '2025-12-01', '11500', 0.00, 61400.00, 'Kurang Stok PJ-0013', '2025-12-01 04:59:47', NULL),
(103, 'PJ-0014', '2025-12-02', '11100', 35000.00, 0.00, 'Kas PJ-0014', '2025-12-02 14:44:00', NULL),
(104, 'PJ-0014', '2025-12-02', '41000', 0.00, 35000.00, 'Pendapatan PJ-0014', '2025-12-02 14:44:00', NULL),
(105, 'PJ-0014', '2025-12-02', '51000', 15500.00, 0.00, 'HPP PJ-0014', '2025-12-02 14:44:00', NULL),
(106, 'PJ-0014', '2025-12-02', '11500', 0.00, 15500.00, 'Kurang Stok PJ-0014', '2025-12-02 14:44:00', NULL),
(107, 'PJ-0015', '2025-12-02', '11100', 24000.00, 0.00, 'Kas PJ-0015', '2025-12-02 15:10:04', NULL),
(108, 'PJ-0015', '2025-12-02', '41000', 0.00, 24000.00, 'Pendapatan PJ-0015', '2025-12-02 15:10:04', NULL),
(109, 'PJ-0015', '2025-12-02', '51000', 10800.00, 0.00, 'HPP PJ-0015', '2025-12-02 15:10:04', NULL),
(110, 'PJ-0015', '2025-12-02', '11500', 0.00, 10800.00, 'Kurang Stok PJ-0015', '2025-12-02 15:10:04', NULL),
(111, 'PJ-0016', '2025-12-05', '11100', 27000.00, 0.00, 'Kas PJ-0016', '2025-12-05 08:10:25', NULL),
(112, 'PJ-0016', '2025-12-05', '41000', 0.00, 27000.00, 'Pendapatan PJ-0016', '2025-12-05 08:10:25', NULL),
(113, 'PJ-0016', '2025-12-05', '51000', 11700.00, 0.00, 'HPP PJ-0016', '2025-12-05 08:10:25', NULL),
(114, 'PJ-0016', '2025-12-05', '11500', 0.00, 11700.00, 'Kurang Stok PJ-0016', '2025-12-05 08:10:25', NULL),
(133, 'PJ-0017', '2025-12-09', '11100', 27000.00, 0.00, 'Kas PJ-0017', '2025-12-09 13:37:39', NULL),
(134, 'PJ-0017', '2025-12-09', '41000', 0.00, 27000.00, 'Pendapatan PJ-0017', '2025-12-09 13:37:39', NULL),
(135, 'PJ-0017', '2025-12-09', '51000', 11625.00, 0.00, 'HPP PJ-0017', '2025-12-09 13:37:39', NULL),
(136, 'PJ-0017', '2025-12-09', '11500', 0.00, 11625.00, 'Kurang Stok PJ-0017', '2025-12-09 13:37:39', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `kategori`
--

CREATE TABLE `kategori` (
  `kategori_id` int(11) NOT NULL,
  `nama_kategori` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `kategori`
--

INSERT INTO `kategori` (`kategori_id`, `nama_kategori`) VALUES
(1, 'Dimsum Ayam'),
(2, 'Dimsum Udang'),
(3, 'Chili Oil');

-- --------------------------------------------------------

--
-- Stand-in structure for view `laporan_keuangan`
-- (See below for the actual view)
--
CREATE TABLE `laporan_keuangan` (
`total_penjualan` decimal(37,2)
,`total_pengeluaran` decimal(35,2)
,`laba_rugi` decimal(38,2)
);

-- --------------------------------------------------------

--
-- Table structure for table `log_aktivitas`
--

CREATE TABLE `log_aktivitas` (
  `log_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `aktivitas` varchar(255) DEFAULT NULL,
  `waktu` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pegawai`
--

CREATE TABLE `pegawai` (
  `id` int(11) NOT NULL,
  `kode_pegawai` varchar(20) DEFAULT NULL,
  `nama` varchar(100) NOT NULL,
  `role` varchar(100) DEFAULT NULL,
  `gaji_pokok` decimal(15,2) NOT NULL DEFAULT 0.00,
  `no_telp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `jenis_kelamin` enum('Pria','Wanita') DEFAULT NULL,
  `tgl_gabung` date DEFAULT curdate(),
  `status` enum('Aktif','Cuti','Nonaktif') NOT NULL DEFAULT 'Aktif',
  `bank` varchar(50) DEFAULT NULL,
  `rekening` varchar(50) DEFAULT NULL,
  `foto` varchar(255) DEFAULT 'default.png',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pegawai`
--

INSERT INTO `pegawai` (`id`, `kode_pegawai`, `nama`, `role`, `gaji_pokok`, `no_telp`, `alamat`, `jenis_kelamin`, `tgl_gabung`, `status`, `bank`, `rekening`, `foto`, `created_at`, `updated_at`, `deleted_at`) VALUES
(10, 'PEG-001', 'Siti Ferda Fatinah Sessu', 'Admin', 3000000.00, '081200000010', 'Tiban ', 'Wanita', '2025-11-26', 'Aktif', 'BSI', '1234567810', 'default.png', '2025-11-26 16:03:59', '2026-12-26 16:40:41', NULL),
(11, 'PEG-002', 'Raja Nabila Putri', 'Karyawan Dapur / Produksi', 5000000.00, '081200000011', 'Bengkong', 'Wanita', '2025-11-26', 'Aktif', 'BNI', '1234567811', 'default.png', '2025-11-26 16:05:43', '2026-12-26 16:40:41', NULL),
(12, 'PEG-003', 'Andhika Youngki Pratama', 'Packing', 3000000.00, '081200000012', 'Baloi', 'Pria', '2025-11-26', 'Aktif', 'BNI', '1234567812', 'default.png', '2025-11-26 16:08:07', '2026-12-26 16:40:41', NULL),
(13, 'PEG-004', 'Tanri Indra', 'Packing', 3000000.00, '081200000013', 'Taman Baloi', 'Pria', '2025-11-26', 'Aktif', 'BCA', '1234567813', 'default.png', '2025-11-26 16:09:26', '2026-12-26 16:40:41', NULL),
(14, 'PEG-005', 'Rienda Syifa Amelia', 'Marketing', 2000000.00, '081200000014', 'Batam Center', 'Wanita', '2025-11-26', 'Aktif', 'BCA', '1234567814', 'default.png', '2025-11-26 16:10:46', '2026-12-26 16:40:41', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `pelanggan`
--

CREATE TABLE `pelanggan` (
  `pelanggan_id` int(11) NOT NULL,
  `kode_pelanggan` varchar(20) NOT NULL,
  `nama_pelanggan` varchar(100) NOT NULL,
  `tipe_pelanggan` enum('Umum','Langganan','Retail','Reseller') NOT NULL DEFAULT 'Umum',
  `no_hp` varchar(20) DEFAULT NULL,
  `alamat` text DEFAULT NULL,
  `status` enum('Aktif','Nonaktif') DEFAULT 'Aktif',
  `total_pembelian` decimal(15,2) DEFAULT 0.00,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pelanggan`
--

INSERT INTO `pelanggan` (`pelanggan_id`, `kode_pelanggan`, `nama_pelanggan`, `tipe_pelanggan`, `no_hp`, `alamat`, `status`, `total_pembelian`, `created_at`) VALUES
(5, 'CUST001', 'Andi', 'Umum', '0000000000', 'Tiban', 'Aktif', 0.00, '2025-11-27 01:22:17'),
(6, 'CUST002', 'Faid', 'Umum', '0000000010', 'Tiban', 'Aktif', 0.00, '2025-11-27 01:22:46'),
(7, 'CUST003', 'pat', 'Langganan', '010010101010', 'sekupang', 'Aktif', 0.00, '2025-11-27 01:23:16'),
(8, 'CUST004', 'bila', 'Umum', '0000000009', 'batu aji', 'Aktif', 0.00, '2025-11-27 01:23:36'),
(9, 'CUST005', 'youngs', 'Langganan', '0080000009', 'baloi', 'Aktif', 0.00, '2025-11-27 01:24:13'),
(10, 'CUST006', 'amel', 'Umum', '0007800909', 'batam center', 'Aktif', 0.00, '2025-11-27 01:24:52'),
(11, 'CUST007', 'indra', 'Umum', '0080064009', 'taman baloi', 'Aktif', 0.00, '2025-11-27 01:25:19'),
(12, 'CUST008', 'pinkat', 'Umum', '08003456000', 'Batu Aji', 'Aktif', 0.00, '2025-11-29 23:40:56'),
(13, 'CUST009', 'Raja', 'Umum', '082178563256', 'baloi', 'Aktif', 0.00, '2025-12-07 20:13:35'),
(14, 'CUST010', 'tes', 'Umum', '000000000', 'hjdwfgvawdytf', 'Aktif', 0.00, '2025-12-09 20:40:52');

-- --------------------------------------------------------

--
-- Table structure for table `pemasok`
--

CREATE TABLE `pemasok` (
  `pemasok_id` int(11) NOT NULL,
  `kode_pemasok` varchar(10) DEFAULT NULL,
  `nama_pemasok` varchar(150) NOT NULL,
  `kontak_person` varchar(100) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `kategori` varchar(100) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `status` enum('Aktif','Nonaktif') DEFAULT 'Aktif',
  `total_pembelian` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status_utang` enum('Lunas','Belum Lunas') DEFAULT 'Lunas',
  `total_barang` int(11) NOT NULL DEFAULT 0,
  `catatan` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pemasok`
--

INSERT INTO `pemasok` (`pemasok_id`, `kode_pemasok`, `nama_pemasok`, `kontak_person`, `alamat`, `no_telp`, `email`, `kategori`, `created_at`, `status`, `total_pembelian`, `status_utang`, `total_barang`, `catatan`) VALUES
(17, 'PM001', 'peryew', '001122334455', 'tiban', '001122334455', 'peryew@gmail.com', 'Bahan Baku', '2025-11-26 15:54:43', 'Aktif', 0.00, 'Lunas', 0, ''),
(18, 'PM002', 'dapoo', '087654321890', 'baloi', '087654321890', 'dapoo@gmail.com', 'Kemasan', '2025-11-26 18:44:23', 'Aktif', 0.00, 'Lunas', 0, ''),
(19, 'PM003', 'trany', '022222222222', 'Baloi', '022222222222', 'trantools@gmail.com', 'Peralatan', '2025-11-26 22:41:14', 'Aktif', 0.00, 'Lunas', 0, ''),
(20, 'PM004', 'andron', '024244242424', 'Bengkong', '024244242424', 'androndist@gmail.com', 'Distributor', '2025-11-26 22:41:53', 'Aktif', 0.00, 'Lunas', 0, '');

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `pembelian_id` int(11) NOT NULL,
  `kode_pembelian` varchar(20) DEFAULT NULL,
  `pemasok_id` int(11) DEFAULT NULL,
  `tanggal_pembelian` date DEFAULT curdate(),
  `total_harga` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_pesanan` int(11) NOT NULL DEFAULT 0,
  `total_diterima` int(11) NOT NULL DEFAULT 0,
  `status_pembelian` enum('Pending','Selesai') DEFAULT 'Pending',
  `status_pembayaran` enum('Lunas','Belum Lunas') NOT NULL DEFAULT 'Belum Lunas',
  `catatan` text DEFAULT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengaturan`
--

CREATE TABLE `pengaturan` (
  `id_pengaturan` int(11) NOT NULL,
  `nama_toko` varchar(100) DEFAULT NULL,
  `alamat` varchar(255) DEFAULT NULL,
  `no_telp` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `rekening` varchar(100) DEFAULT NULL,
  `metode_pembayaran` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pengeluaran`
--

CREATE TABLE `pengeluaran` (
  `pengeluaran_id` int(11) NOT NULL,
  `kode_pengeluaran` varchar(50) NOT NULL,
  `tanggal` date NOT NULL,
  `kategori` varchar(50) NOT NULL,
  `nama_pengeluaran` varchar(255) NOT NULL,
  `deskripsi` text DEFAULT NULL,
  `jumlah` decimal(10,2) DEFAULT NULL,
  `satuan` varchar(20) DEFAULT NULL,
  `durasi` varchar(50) DEFAULT NULL,
  `konversi_satuan` varchar(50) DEFAULT NULL,
  `harga_satuan` decimal(15,2) DEFAULT NULL,
  `total_pengeluaran` decimal(15,2) NOT NULL,
  `jumlah_dibayar` decimal(15,2) NOT NULL DEFAULT 0.00,
  `status` enum('Lunas','Belum Lunas') NOT NULL DEFAULT 'Lunas',
  `metode_pembayaran` varchar(50) NOT NULL,
  `bukti_pembayaran` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `pengeluaran`
--

INSERT INTO `pengeluaran` (`pengeluaran_id`, `kode_pengeluaran`, `tanggal`, `kategori`, `nama_pengeluaran`, `deskripsi`, `jumlah`, `satuan`, `durasi`, `konversi_satuan`, `harga_satuan`, `total_pengeluaran`, `jumlah_dibayar`, `status`, `metode_pembayaran`, `bukti_pembayaran`, `created_at`, `updated_at`) VALUES
(5, 'OUT-001', '2025-11-23', 'Listrik', 'listrik Toko', '', NULL, NULL, NULL, NULL, NULL, 300000.00, 300000.00, 'Lunas', 'Transfer', NULL, '2025-11-23 15:29:02', '2025-12-05 12:01:47'),
(6, 'OUT-002', '2025-11-23', 'Air', 'Air galon', '', 2.00, 'liter', NULL, NULL, 8000.00, 16000.00, 16000.00, 'Lunas', 'Cash', NULL, '2025-11-26 18:33:02', '2025-11-26 18:33:02'),
(7, 'OUT-003', '2025-11-24', 'Air', 'Air galon', '', 4.00, 'liter', NULL, NULL, 8000.00, 32000.00, 32000.00, 'Lunas', 'Cash', NULL, '2025-11-26 18:33:42', '2025-11-26 18:33:42'),
(8, 'OUT-004', '2025-11-26', 'Sewa', 'sewa stand', '', NULL, NULL, NULL, NULL, NULL, 200000.00, 200000.00, 'Lunas', 'Transfer', NULL, '2025-11-26 18:34:24', '2025-11-26 18:34:24'),
(9, 'OUT-005', '2025-11-26', 'Sewa', 'sewa meja', '', NULL, NULL, NULL, NULL, NULL, 100000.00, 100000.00, 'Lunas', 'Transfer', NULL, '2025-11-26 18:35:01', '2025-11-26 18:35:01'),
(10, 'OUT-006', '2025-11-26', 'Operasional', 'Internet', '', NULL, NULL, NULL, NULL, NULL, 300000.00, 300000.00, 'Lunas', 'Transfer', NULL, '2025-11-26 18:35:36', '2025-12-05 12:00:34'),
(11, 'OUT-007', '2025-11-26', 'Transportasi', 'ongkos pemasok ke toko', '', NULL, NULL, NULL, NULL, NULL, 40000.00, 40000.00, 'Lunas', 'Transfer', NULL, '2025-11-26 18:36:49', '2025-11-26 18:36:49');

-- --------------------------------------------------------

--
-- Table structure for table `penggajian`
--

CREATE TABLE `penggajian` (
  `id` int(11) NOT NULL,
  `pegawai_id` int(11) NOT NULL,
  `tanggal_gaji` date NOT NULL,
  `nominal` decimal(15,2) NOT NULL,
  `bonus` decimal(15,2) DEFAULT 0.00,
  `ke_rekening` varchar(100) DEFAULT NULL,
  `status_pembayaran` enum('Lunas','Belum Lunas','Pending') DEFAULT 'Pending',
  `bukti_transfer` varchar(255) DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penggajian`
--

INSERT INTO `penggajian` (`id`, `pegawai_id`, `tanggal_gaji`, `nominal`, `bonus`, `ke_rekening`, `status_pembayaran`, `bukti_transfer`, `catatan`, `created_at`) VALUES
(3, 10, '2025-11-26', 3000000.00, 2000000.00, 'BANK - 1234567810', 'Lunas', NULL, 'Nov + lembur', '2025-11-26 23:11:17'),
(4, 11, '2025-11-26', 5000000.00, 0.00, 'BANK - 1234567811', 'Lunas', NULL, '', '2025-11-26 23:11:31'),
(5, 12, '2025-11-26', 3000000.00, 0.00, 'BANK - 1234567812', 'Lunas', NULL, '', '2025-11-26 23:11:43'),
(6, 13, '2025-11-26', 3000000.00, 0.00, 'BANK - 1234567813', 'Lunas', NULL, '', '2025-11-26 23:11:49'),
(7, 14, '2025-11-26', 2000000.00, 0.00, 'BANK - 1234567814', 'Lunas', NULL, '', '2025-11-26 23:11:53');

-- --------------------------------------------------------

--
-- Table structure for table `penjualan`
--

CREATE TABLE `penjualan` (
  `penjualan_id` int(11) NOT NULL,
  `kode_penjualan` varchar(50) NOT NULL,
  `tanggal_penjualan` date NOT NULL,
  `total_belanja` decimal(15,2) NOT NULL DEFAULT 0.00,
  `biaya_ongkir` decimal(15,2) NOT NULL DEFAULT 0.00,
  `grand_total` decimal(15,2) NOT NULL DEFAULT 0.00,
  `pelanggan_id` int(11) DEFAULT NULL,
  `total_harga` decimal(15,2) DEFAULT NULL,
  `metode_bayar` varchar(50) DEFAULT 'Tunai',
  `status_pembayaran` enum('Lunas','Belum Lunas') DEFAULT NULL,
  `status_penjualan` enum('Pending','Selesai','Dibatalkan') DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `penjualan`
--

INSERT INTO `penjualan` (`penjualan_id`, `kode_penjualan`, `tanggal_penjualan`, `total_belanja`, `biaya_ongkir`, `grand_total`, `pelanggan_id`, `total_harga`, `metode_bayar`, `status_pembayaran`, `status_penjualan`, `catatan`, `created_at`, `updated_at`) VALUES
(13, 'PJ-0001', '2025-05-15', 33000.00, 0.00, 33000.00, 7, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-11-26 18:26:34', '2025-11-26 18:26:34'),
(14, 'PJ-0002', '2025-05-19', 35000.00, 0.00, 35000.00, 7, NULL, 'QRIS', 'Lunas', 'Selesai', NULL, '2025-11-26 18:27:10', '2025-11-26 18:27:10'),
(15, 'PJ-0003', '2025-05-14', 27000.00, 0.00, 27000.00, 8, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-11-26 18:27:41', '2025-11-26 18:27:41'),
(16, 'PJ-0004', '2025-11-26', 84000.00, 0.00, 84000.00, 5, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-11-26 18:28:03', '2025-11-26 18:28:03'),
(17, 'PJ-0005', '2025-11-26', 96000.00, 0.00, 96000.00, 10, NULL, 'QRIS', 'Lunas', 'Selesai', NULL, '2025-11-26 18:28:44', '2025-11-26 18:28:44'),
(18, 'PJ-0006', '2025-11-26', 79500.00, 0.00, 79500.00, 11, NULL, 'Transfer', 'Lunas', 'Selesai', NULL, '2025-11-26 18:29:08', '2025-11-26 18:29:08'),
(19, 'PJ-0007', '2025-11-26', 120000.00, 0.00, 120000.00, 9, NULL, 'QRIS', 'Lunas', 'Selesai', NULL, '2025-11-26 18:29:31', '2025-11-26 18:29:31'),
(21, 'PJ-0008', '2025-11-29', 19000.00, 0.00, 19000.00, 8, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-11-29 19:34:42', NULL),
(22, 'PJ-0009', '2025-11-29', 24000.00, 0.00, 24000.00, 10, NULL, 'Transfer', 'Lunas', 'Selesai', NULL, '2025-11-29 19:45:17', NULL),
(23, 'PJ-0010', '2025-11-29', 24000.00, 0.00, 24000.00, 11, NULL, 'Transfer', 'Lunas', 'Selesai', NULL, '2025-11-29 20:06:11', '2025-11-29 20:06:11'),
(24, 'PJ-0011', '2025-11-29', 19000.00, 0.00, 19000.00, 7, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-11-29 20:12:23', '2025-11-29 20:12:23'),
(27, 'PJ-0012', '2025-12-01', 19000.00, 0.00, 19000.00, 6, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-12-01 11:56:05', '2025-12-01 11:56:05'),
(28, 'PJ-0013', '2025-12-01', 157000.00, 0.00, 157000.00, 7, NULL, 'Transfer', 'Lunas', 'Selesai', NULL, '2025-12-01 11:59:46', '2025-12-01 11:59:46'),
(29, 'PJ-0014', '2025-12-02', 35000.00, 0.00, 35000.00, 8, NULL, 'Transfer', 'Lunas', 'Selesai', NULL, '2025-12-02 21:43:58', '2025-12-02 21:43:58'),
(31, 'PJ-0015', '2025-12-02', 24000.00, 0.00, 24000.00, 8, NULL, 'Transfer', 'Lunas', 'Selesai', NULL, '2025-12-02 22:10:02', '2025-12-02 22:10:02'),
(32, 'PJ-0016', '2025-12-05', 27000.00, 0.00, 27000.00, 8, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-12-05 15:10:24', '2025-12-05 15:10:24'),
(33, 'PJ-0017', '2025-12-09', 27000.00, 0.00, 27000.00, 7, NULL, 'Tunai', 'Lunas', 'Selesai', NULL, '2025-12-09 20:37:38', '2025-12-09 20:37:38');

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `produk_id` int(11) NOT NULL,
  `kode_produk` varchar(50) DEFAULT NULL,
  `kategori_id` int(11) DEFAULT NULL,
  `nama_produk` varchar(100) NOT NULL,
  `jenis` enum('Frozen','Goreng','Kukus','Lainnya') DEFAULT 'Lainnya',
  `harga` decimal(12,2) NOT NULL,
  `hpp_per_unit` decimal(12,2) DEFAULT 0.00,
  `stok` int(11) DEFAULT 0,
  `status` enum('Aktif','Nonaktif') DEFAULT 'Aktif',
  `sistem` enum('Ready','PO') DEFAULT 'Ready',
  `satuan_produk` int(11) DEFAULT NULL,
  `isi_per_pack` int(11) DEFAULT 1,
  `catatan` varchar(100) DEFAULT NULL,
  `foto_produk` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`produk_id`, `kode_produk`, `kategori_id`, `nama_produk`, `jenis`, `harga`, `hpp_per_unit`, `stok`, `status`, `sistem`, `satuan_produk`, `isi_per_pack`, `catatan`, `foto_produk`, `deskripsi`, `created_at`, `updated_at`, `deleted_at`) VALUES
(1, 'PRKS001', 1, 'Dimsum Mentai Cheese (Paket A)', 'Kukus', 24000.00, 10800.00, 48, 'Aktif', 'Ready', 4, 4, 'Free Chili Oil', '1764169271_fb18139584ec9783ee2b.jpg', '', '2025-11-26 14:56:40', '2025-11-26 15:01:11', NULL),
(2, 'PRKS002', 1, 'Dimsum Mentai Cheese (Paket B)', 'Kukus', 33000.00, 15400.00, 49, 'Aktif', 'Ready', 4, 6, 'Free Chili Oil', '1764169321_c670a8ff52588d528bc6.jpg', '', '2025-11-26 14:57:41', '2025-11-26 18:26:34', NULL),
(3, 'PRKS003', 1, 'Dimsum Mentai Cheese (Paket Family)', 'Kukus', 104000.00, 50100.00, 0, 'Aktif', 'PO', 1, 20, 'Free Chili Oil', '1764169352_07a671b6c5d4532ce0c6.jpg', '', '2025-11-26 14:59:23', '2025-11-26 15:02:32', NULL),
(4, 'PRKS004', 1, 'Dimsum Mentai Spicy Cheese (Paket A)', 'Kukus', 28000.00, 11300.00, 47, 'Aktif', 'Ready', 4, 4, 'Free Chili Oil', '1764169444_2c92c8150ca4faa724e3.jpg', '', '2025-11-26 15:04:04', '2025-11-29 16:28:48', NULL),
(5, 'PRKS005', 1, 'Dimsum Mentai Spicy Cheese (Paket B)', 'Kukus', 37000.00, 16150.00, 25, 'Aktif', 'Ready', 4, 6, 'Free Chili Oil', '1764169539_4cec37ec7531ac78aa29.jpg', '', '2025-11-26 15:05:39', '2025-11-26 15:05:39', NULL),
(6, 'PRKS006', 1, 'Dimsum Mentai Spicy Cheese (Paket Family)', 'Kukus', 124000.00, 52600.00, 0, 'Aktif', 'PO', 1, 20, 'Free Chili Oil', '1764169611_48938d238f8008567c58.jpg', '', '2025-11-26 15:06:51', '2025-11-26 15:06:51', NULL),
(7, 'PRKS007', 1, 'Dimsum Mentai (Paket A)', 'Kukus', 24000.00, 9950.00, 93, 'Aktif', 'Ready', 4, 5, 'Free Chili Oil', '1764169723_484c2bf29c7e63ec9ba7.jpg', '', '2025-11-26 15:08:43', '2025-11-26 18:29:31', NULL),
(8, 'PRKS008', 1, 'Dimsum Mentai (Paket B)', 'Kukus', 35000.00, 15500.00, 48, 'Aktif', 'Ready', 4, 8, 'Free Chili Oil', '1764169815_a0b9466d79e5b006cde9.jpg', '', '2025-11-26 15:10:15', '2025-11-26 18:27:10', NULL),
(9, 'PRKS009', 1, 'Dimsum Mentai (Paket Family)', 'Kukus', 84000.00, 37600.00, 0, 'Aktif', 'PO', 1, 20, 'Free Chili Oil', '1764169885_15ec398d44c30385836d.jpg', '', '2025-11-26 15:11:25', '2025-11-26 15:11:25', NULL),
(10, 'PRKS010', 1, 'Dimsum Mix All (Paket A)', 'Kukus', 27000.00, 11625.00, 18, 'Aktif', 'Ready', 4, 5, 'Free Chili Oil', '1764170151_2ca771bcf430313b00f2.jpg', '', '2025-11-26 15:15:51', '2025-11-26 18:27:41', NULL),
(11, 'PRKS011', 1, 'Dimsum Mix All (Paket B)', 'Kukus', 38000.00, 17425.00, 18, 'Aktif', 'Ready', 4, 8, 'Free Chili Oil', '1764170232_661f993ece646eb3c355.jpg', '', '2025-11-26 15:17:12', '2025-11-26 18:29:08', NULL),
(12, 'PRKS012', 1, 'Dimsum Mix All (Paket Family)', 'Kukus', 104000.00, 44500.00, 0, 'Aktif', 'PO', 1, 20, 'Free Chili Oil', '1764170286_c9c614ba6f6e68c53779.jpg', '', '2025-11-26 15:18:06', '2025-11-26 15:18:06', NULL),
(13, 'PRKS013', 1, 'Dimsum Original (Paket A)', 'Kukus', 19000.00, 7350.00, 90, 'Aktif', 'Ready', 4, 5, 'Free Chili Oil', '1764170389_1bfe37a82d9e339f5578.jpg', '', '2025-11-26 15:19:49', '2025-11-26 15:19:49', NULL),
(14, 'PRKS014', 1, 'Dimsum Original (Paket B)', 'Kukus', 27000.00, 11700.00, 19, 'Aktif', 'Ready', 4, 8, 'Free Chili Oil', '1764170453_4e04fbfa330dc39ebd0d.jpg', '', '2025-11-26 15:20:53', '2025-11-26 15:20:53', NULL),
(15, 'PRKS015', 1, 'Dimsum Original (Paket Family)', 'Kukus', 64000.00, 28000.00, 0, 'Aktif', 'PO', 1, 20, 'Free Chili Oil', '1764170517_ff814f8606bae706d956.jpg', '', '2025-11-26 15:21:57', '2025-11-26 15:21:57', NULL),
(16, 'PRKS016', 1, 'Dimsum Moza (Paket A)', 'Kukus', 24000.00, 10600.00, 19, 'Aktif', 'Ready', 4, 4, 'Free Chili Oil', '1764170597_2fff1340e3bc1a4f9c1f.jpg', '', '2025-11-26 15:23:17', '2025-11-26 18:28:45', NULL),
(17, 'PRKS017', 1, 'Dimsum Moza (Paket B)', 'Kukus', 33000.00, 15150.00, 0, 'Aktif', 'PO', 4, 6, 'Free Chili Oil', '1764170668_36dbaae0616d90a659ef.jpg', '', '2025-11-26 15:24:28', '2025-11-26 15:24:28', NULL),
(18, 'PRKS023', 1, 'Dimsum Moza (Paket Family)', 'Kukus', 104000.00, 49300.00, 0, 'Aktif', 'PO', 1, 20, 'Free Chili Oil', '1764170814_7ed1a616fe6afa99d2aa.jpg', '', '2025-11-26 15:26:54', '2025-12-01 14:17:39', NULL),
(19, 'PRKS018', 1, 'Dimsum Original (add-on)', 'Kukus', 4000.00, 1250.00, 100, 'Aktif', 'Ready', 3, 1, 'Tidak dapat Chili Oil', '1764171083_d8da4c4c56c9d9454548.jpg', '', '2025-11-26 15:31:23', '2025-11-26 15:31:23', NULL),
(20, 'PRKS019', 1, 'Dimsum Mentai (Add-on)', 'Kukus', 5000.00, 1700.00, 100, 'Aktif', 'Ready', 3, 1, 'Tidak dapat Chili Oil', '1764171192_843aaee5c3a7a08ac7bf.jpg', '', '2025-11-26 15:33:12', '2025-11-26 15:39:33', NULL),
(21, 'PRKS020', 1, 'Dimsum Mentai Cheese (Add-on)', 'Kukus', 7000.00, 2325.00, 100, 'Aktif', 'Ready', 3, 1, 'Tidak dapat Chili Oil', '1764171294_0f12fa736aa92c7caa0f.jpg', '', '2025-11-26 15:34:54', '2025-11-26 15:39:11', NULL),
(22, 'PRKS021', 1, 'Dimsum Mentai Spicy Cheese (Add-on)', 'Kukus', 7000.00, 2500.00, 100, 'Aktif', 'Ready', 3, 1, 'Tidak dapat Chili Oil', '1764171345_9b4556d406258be95434.jpg', '', '2025-11-26 15:35:45', '2025-11-26 15:35:45', NULL),
(23, 'PRKS022', 1, 'Dimsum Moza (Add-on)', 'Kukus', 7000.00, 2300.00, 0, 'Aktif', 'PO', 3, 1, 'Tidak dapat Chili Oil', '1764171400_107677aff704993ccea9.jpg', '', '2025-11-26 15:36:40', '2025-11-26 15:36:40', NULL),
(24, 'PRSS001', 3, 'Chili Oil (Add-on)', '', 3500.00, 1000.00, 4999, 'Aktif', 'Ready', 2, 1, '', 'default.png', '', '2025-11-26 15:38:49', '2025-11-26 18:29:08', NULL),
(25, 'PRFR001', 2, 'gvegdte', 'Frozen', 54.00, 23.00, 7, 'Aktif', 'Ready', 3, 1, '', 'default.png', '', '2025-12-07 15:00:28', '2025-12-07 15:00:39', '2025-12-07 15:00:39');

-- --------------------------------------------------------

--
-- Table structure for table `satuan`
--

CREATE TABLE `satuan` (
  `satuan_id` int(11) NOT NULL,
  `nama_satuan` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `satuan`
--

INSERT INTO `satuan` (`satuan_id`, `nama_satuan`) VALUES
(1, 'Tier'),
(2, 'Pack'),
(3, 'Pcs'),
(4, 'Porsi');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('owner','admin') NOT NULL DEFAULT 'admin',
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `foto_profil` varchar(255) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `password`, `role`, `name`, `email`, `phone`, `foto_profil`, `created_at`) VALUES
(1, '$2y$10$F9XAEXm6fdwZthPyJHHW9.oAM2oy/cE4JFlq4rpl19jbk8vOAEkte', 'owner', 'Selvia', 'owner@dapoyumya.com', '081200000001', '1763899370_f23dd838f82d652a95b5.jpg', '2025-11-10 22:49:21'),
(2, '$2y$10$F9XAEXm6fdwZthPyJHHW9.oAM2oy/cE4JFlq4rpl19jbk8vOAEkte', 'admin', 'sffs', 'admin@test.com', '081200000002', '1763908056_6fe0aa5118a6bf7654d1.jpeg', '2025-11-10 23:22:02');

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `label` varchar(50) NOT NULL COMMENT 'Contoh: Kantor, Gudang, Rumah',
  `recipient_name` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `full_address` text NOT NULL,
  `description` text DEFAULT NULL,
  `is_primary` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_payments`
--

CREATE TABLE `user_payments` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `category` varchar(50) DEFAULT 'Bank',
  `bank_name` varchar(100) NOT NULL,
  `account_number` varchar(50) NOT NULL,
  `account_holder` varchar(100) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_payments`
--

INSERT INTO `user_payments` (`id`, `user_id`, `category`, `bank_name`, `account_number`, `account_holder`, `created_at`, `updated_at`) VALUES
(1, 1, 'Bank', 'Bank Jago Syariah ', '1234567890', 'SELVIA NOLVIANI', '2025-11-23 19:43:21', '2026-12-26 16:40:41');

-- --------------------------------------------------------

--
-- Structure for view `laporan_keuangan`
--
DROP TABLE IF EXISTS `laporan_keuangan`;

CREATE ALGORITHM=UNDEFINED DEFINER=`SFFS`@`localhost` SQL SECURITY DEFINER VIEW `laporan_keuangan`  AS SELECT (select ifnull(sum(`penjualan`.`total_harga`),0) from `penjualan`) AS `total_penjualan`, (select ifnull(sum(`pengeluaran`.`jumlah`),0) from `pengeluaran`) + (select ifnull(sum(`pembelian`.`total_harga`),0) from `pembelian`) AS `total_pengeluaran`, (select ifnull(sum(`penjualan`.`total_harga`),0) from `penjualan`) - ((select ifnull(sum(`pengeluaran`.`jumlah`),0) from `pengeluaran`) + (select ifnull(sum(`pembelian`.`total_harga`),0) from `pembelian`)) AS `laba_rugi` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `akun`
--
ALTER TABLE `akun`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `idx_kode_akun` (`kode_akun`);

--
-- Indexes for table `aset`
--
ALTER TABLE `aset`
  ADD PRIMARY KEY (`aset_id`),
  ADD UNIQUE KEY `kode_aset` (`kode_aset`);

--
-- Indexes for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD PRIMARY KEY (`bahan_id`);

--
-- Indexes for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD PRIMARY KEY (`detail_pembelian_id`),
  ADD KEY `idx_pembelian` (`pembelian_id`),
  ADD KEY `idx_bahan` (`bahan_id`);

--
-- Indexes for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD PRIMARY KEY (`detail_penjualan_id`),
  ADD KEY `idx_penjualan` (`penjualan_id`),
  ADD KEY `idx_produk` (`produk_id`);

--
-- Indexes for table `jurnal_umum`
--
ALTER TABLE `jurnal_umum`
  ADD PRIMARY KEY (`id_jurnal`),
  ADD KEY `idx_kode_akun` (`kode_akun`),
  ADD KEY `idx_tgl` (`tanggal`);

--
-- Indexes for table `kategori`
--
ALTER TABLE `kategori`
  ADD PRIMARY KEY (`kategori_id`);

--
-- Indexes for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `fk_log_user` (`user_id`);

--
-- Indexes for table `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `kode_pegawai` (`kode_pegawai`);

--
-- Indexes for table `pelanggan`
--
ALTER TABLE `pelanggan`
  ADD PRIMARY KEY (`pelanggan_id`),
  ADD UNIQUE KEY `kode_pelanggan` (`kode_pelanggan`);

--
-- Indexes for table `pemasok`
--
ALTER TABLE `pemasok`
  ADD PRIMARY KEY (`pemasok_id`);

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`pembelian_id`),
  ADD KEY `pemasok_id` (`pemasok_id`);

--
-- Indexes for table `pengaturan`
--
ALTER TABLE `pengaturan`
  ADD PRIMARY KEY (`id_pengaturan`);

--
-- Indexes for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD PRIMARY KEY (`pengeluaran_id`),
  ADD UNIQUE KEY `kode_pengeluaran` (`kode_pengeluaran`);

--
-- Indexes for table `penggajian`
--
ALTER TABLE `penggajian`
  ADD PRIMARY KEY (`id`),
  ADD KEY `pegawai_id` (`pegawai_id`);

--
-- Indexes for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`penjualan_id`),
  ADD UNIQUE KEY `kode_penjualan` (`kode_penjualan`),
  ADD KEY `fk_new_jual_pelanggan` (`pelanggan_id`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`produk_id`),
  ADD UNIQUE KEY `kode_produk` (`kode_produk`),
  ADD KEY `kategori_id` (`kategori_id`),
  ADD KEY `fk_produk_satuan_v25` (`satuan_produk`);

--
-- Indexes for table `satuan`
--
ALTER TABLE `satuan`
  ADD PRIMARY KEY (`satuan_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email_unique` (`email`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_address` (`user_id`);

--
-- Indexes for table `user_payments`
--
ALTER TABLE `user_payments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_payment` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `akun`
--
ALTER TABLE `akun`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `aset`
--
ALTER TABLE `aset`
  MODIFY `aset_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  MODIFY `bahan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  MODIFY `detail_pembelian_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  MODIFY `detail_penjualan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `jurnal_umum`
--
ALTER TABLE `jurnal_umum`
  MODIFY `id_jurnal` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=137;

--
-- AUTO_INCREMENT for table `kategori`
--
ALTER TABLE `kategori`
  MODIFY `kategori_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  MODIFY `log_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `pelanggan`
--
ALTER TABLE `pelanggan`
  MODIFY `pelanggan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `pemasok`
--
ALTER TABLE `pemasok`
  MODIFY `pemasok_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `pembelian`
--
ALTER TABLE `pembelian`
  MODIFY `pembelian_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `pengaturan`
--
ALTER TABLE `pengaturan`
  MODIFY `id_pengaturan` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  MODIFY `pengeluaran_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `penggajian`
--
ALTER TABLE `penggajian`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `penjualan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `produk_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `satuan`
--
ALTER TABLE `satuan`
  MODIFY `satuan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_payments`
--
ALTER TABLE `user_payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD CONSTRAINT `fk_new_det_beli_bahan` FOREIGN KEY (`bahan_id`) REFERENCES `bahan_baku` (`bahan_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_new_det_beli_header` FOREIGN KEY (`pembelian_id`) REFERENCES `pembelian` (`pembelian_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `detail_penjualan`
--
ALTER TABLE `detail_penjualan`
  ADD CONSTRAINT `fk_new_det_jual_header` FOREIGN KEY (`penjualan_id`) REFERENCES `penjualan` (`penjualan_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_new_det_jual_produk` FOREIGN KEY (`produk_id`) REFERENCES `produk` (`produk_id`) ON UPDATE CASCADE;

--
-- Constraints for table `jurnal_umum`
--
ALTER TABLE `jurnal_umum`
  ADD CONSTRAINT `fk_jurnal_akun` FOREIGN KEY (`kode_akun`) REFERENCES `akun` (`kode_akun`) ON UPDATE CASCADE;

--
-- Constraints for table `log_aktivitas`
--
ALTER TABLE `log_aktivitas`
  ADD CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD CONSTRAINT `fk_new_beli_pemasok` FOREIGN KEY (`pemasok_id`) REFERENCES `pemasok` (`pemasok_id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`pemasok_id`) REFERENCES `pemasok` (`pemasok_id`) ON DELETE SET NULL;

--
-- Constraints for table `penggajian`
--
ALTER TABLE `penggajian`
  ADD CONSTRAINT `penggajian_ibfk_1` FOREIGN KEY (`pegawai_id`) REFERENCES `pegawai` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD CONSTRAINT `fk_new_jual_pelanggan` FOREIGN KEY (`pelanggan_id`) REFERENCES `pelanggan` (`pelanggan_id`) ON UPDATE CASCADE;

--
-- Constraints for table `produk`
--
ALTER TABLE `produk`
  ADD CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`kategori_id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_produk_satuan_v25` FOREIGN KEY (`satuan_produk`) REFERENCES `satuan` (`satuan_id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD CONSTRAINT `fk_user_addresses_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `user_payments`
--
ALTER TABLE `user_payments`
  ADD CONSTRAINT `fk_user_payments_users` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
