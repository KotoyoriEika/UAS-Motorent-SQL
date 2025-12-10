-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: mororent
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tabel_detail_transaksi`
--

DROP TABLE IF EXISTS `tabel_detail_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tabel_detail_transaksi` (
  `ID_Transaksi` char(5) NOT NULL,
  `ID_Fasilitas` char(5) NOT NULL,
  `Plat_Motor` char(10) NOT NULL,
  PRIMARY KEY (`ID_Transaksi`,`ID_Fasilitas`,`Plat_Motor`),
  KEY `ID_Fasilitas_Detail_ke_Fasilitas_idx` (`ID_Fasilitas`),
  KEY `Plat_Motor_Detail_ke_Motor_idx` (`Plat_Motor`),
  CONSTRAINT `ID_Transaksi_Detail_Ke_Transaksi` FOREIGN KEY (`ID_Transaksi`) REFERENCES `tabel_transaksi` (`ID_Transaksi`),
  CONSTRAINT `Plat_Motor_Detail_ke_Motor` FOREIGN KEY (`Plat_Motor`) REFERENCES `tabel_motor` (`Plat_Motor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabel_detail_transaksi`
--

LOCK TABLES `tabel_detail_transaksi` WRITE;
/*!40000 ALTER TABLE `tabel_detail_transaksi` DISABLE KEYS */;
INSERT INTO `tabel_detail_transaksi` VALUES ('T001','F1','B1234XYZ'),('T001','F3','B1234XYZ'),('T002','F1','D9876ABC'),('T003','F1','E4321LMN'),('T003','F1','FI84234LK'),('T004','F1','F7654OPQ'),('T005','F3','DK48423LL'),('T006','F3','FI84234LK'),('T007','F2','B1234XYZ');
/*!40000 ALTER TABLE `tabel_detail_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tabel_fasilitas`
--

DROP TABLE IF EXISTS `tabel_fasilitas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tabel_fasilitas` (
  `ID_Fasilitas` char(5) NOT NULL,
  `Nama_Fasilitas` varchar(50) DEFAULT NULL,
  `Harga_Fasilitas` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Fasilitas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabel_fasilitas`
--

LOCK TABLES `tabel_fasilitas` WRITE;
/*!40000 ALTER TABLE `tabel_fasilitas` DISABLE KEYS */;
INSERT INTO `tabel_fasilitas` VALUES ('F0','Tidak ada fasilitas',0.00),('F1','Helm',5000.00),('F2','Jas Hujan',4000.00),('F3','Masker',3000.00);
/*!40000 ALTER TABLE `tabel_fasilitas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tabel_kategori`
--

DROP TABLE IF EXISTS `tabel_kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tabel_kategori` (
  `ID_Kategori` varchar(5) NOT NULL,
  `Kategori_Penyewa` varchar(20) DEFAULT NULL,
  `Diskon` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`ID_Kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabel_kategori`
--

LOCK TABLES `tabel_kategori` WRITE;
/*!40000 ALTER TABLE `tabel_kategori` DISABLE KEYS */;
INSERT INTO `tabel_kategori` VALUES ('M001','Mahasiswa','10'),('M002','Mahasiswa','10'),('U001','Umum','0'),('U002','Umum','0');
/*!40000 ALTER TABLE `tabel_kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tabel_motor`
--

DROP TABLE IF EXISTS `tabel_motor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tabel_motor` (
  `Plat_Motor` char(10) NOT NULL,
  `Merk_Motor` varchar(30) DEFAULT NULL,
  `Harga_Sewa_Harian` decimal(10,2) DEFAULT NULL,
  `Status_Motor` varchar(20) DEFAULT 'Kembali',
  PRIMARY KEY (`Plat_Motor`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabel_motor`
--

LOCK TABLES `tabel_motor` WRITE;
/*!40000 ALTER TABLE `tabel_motor` DISABLE KEYS */;
INSERT INTO `tabel_motor` VALUES ('B1234ABC','Suzuki',75000.00,'Kembali'),('B1234XYZ','Honda Vario',80000.00,'Kembali'),('B7777AB','Yamaha',85000.00,'Kembali'),('D9876ABC','Nmaxx',70000.00,'Kembali'),('DK48423LL','Honda Scoopy',85000.00,'Kembali'),('E4321LMN','Suzuki Nex',145000.00,'Kembali'),('F7654OPQ','Honda Beat',65000.00,'Kembali'),('FI84234LK','Yamaha Mio',70000.00,'Kembali');
/*!40000 ALTER TABLE `tabel_motor` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tabel_pelanggan`
--

DROP TABLE IF EXISTS `tabel_pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tabel_pelanggan` (
  `ID_Pelanggan` varchar(5) NOT NULL,
  `ID_Kategori` varchar(5) DEFAULT NULL,
  `Nama_Pelanggan` varchar(50) DEFAULT NULL,
  `No_KTP` char(16) DEFAULT NULL,
  `No_HP` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`ID_Pelanggan`),
  KEY `Pelanggan ke Kategori_idx` (`ID_Kategori`),
  CONSTRAINT `fk_Pelanggan_ke_Kategori` FOREIGN KEY (`ID_Kategori`) REFERENCES `tabel_kategori` (`ID_Kategori`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabel_pelanggan`
--

LOCK TABLES `tabel_pelanggan` WRITE;
/*!40000 ALTER TABLE `tabel_pelanggan` DISABLE KEYS */;
INSERT INTO `tabel_pelanggan` VALUES ('P001','U001','Andi Pratama','32711208060001','08123456789'),('P002','M001','Budi Santoso','32711104120003','08114919324'),('P003','M002','Citra Lestari','31983106780004','01849193742'),('P004','U002','Dedi Gunawan','31671909890005','08560112233'),('P005','U001','Aria','21223342111232','081233442354');
/*!40000 ALTER TABLE `tabel_pelanggan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tabel_transaksi`
--

DROP TABLE IF EXISTS `tabel_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tabel_transaksi` (
  `ID_Transaksi` char(5) NOT NULL,
  `ID_Pelanggan` varchar(5) DEFAULT NULL,
  `Tanggal_Sewa` date DEFAULT NULL,
  `Tanggal_Kembali` date DEFAULT NULL,
  `Lama_Sewa` int(11) DEFAULT NULL,
  `Metode_Pembayaran` varchar(20) DEFAULT NULL,
  `Total_Bayar` decimal(12,2) DEFAULT NULL,
  `Status_Motor` varchar(20) DEFAULT NULL,
  `Jumlah_Fasilitas_Dibeli` int(11) DEFAULT NULL,
  `Subtotal_Fasilitas` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`ID_Transaksi`),
  KEY `Transaksi (Pelanggan) ke Pelanggan_idx` (`ID_Pelanggan`),
  CONSTRAINT `fk_Transaksi_(Pelanggan)_ke_Pelanggan` FOREIGN KEY (`ID_Pelanggan`) REFERENCES `tabel_pelanggan` (`ID_Pelanggan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tabel_transaksi`
--

LOCK TABLES `tabel_transaksi` WRITE;
/*!40000 ALTER TABLE `tabel_transaksi` DISABLE KEYS */;
INSERT INTO `tabel_transaksi` VALUES ('T001','P001','2025-05-07','2025-05-09',2,'Cash',168000.00,'Kembali',2,8000.00),('T002','P002','2025-05-08','2025-05-10',2,'Bank',131000.00,'Kembali',1,4000.00),('T003','P003','2025-06-11','2025-06-13',2,'Bank',156000.00,'Kembali',1,3000.00),('T004','P004','2025-06-12','2025-06-13',1,'Cash',129000.00,'Kembali',1,5000.00),('T005','P002','2025-06-15','2025-06-17',2,'Bank',156000.00,'Kembali',1,3000.00),('T006','P003','2025-07-22','2025-07-25',3,'Cash',129000.00,'Kembali',1,4000.00),('T007','P001','2025-08-18','2025-08-20',2,'Bank',244000.00,'Disewa',1,4000.00);
/*!40000 ALTER TABLE `tabel_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_laporan_transaksi`
--

DROP TABLE IF EXISTS `v_laporan_transaksi`;
/*!50001 DROP VIEW IF EXISTS `v_laporan_transaksi`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_laporan_transaksi` AS SELECT 
 1 AS `ID_Transaksi`,
 1 AS `Nama_Pelanggan`,
 1 AS `Motor_Disewa`,
 1 AS `Tanggal_Sewa`,
 1 AS `Tanggal_Kembali`,
 1 AS `Lama_Sewa`,
 1 AS `Metode_Pembayaran`,
 1 AS `Total_Bayar`,
 1 AS `Status_Motor`,
 1 AS `Jumlah_Fasilitas_Dibeli`,
 1 AS `Subtotal_Fasilitas`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `v_laporan_transaksi`
--

/*!50001 DROP VIEW IF EXISTS `v_laporan_transaksi`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_laporan_transaksi` AS select `t`.`ID_Transaksi` AS `ID_Transaksi`,`p`.`Nama_Pelanggan` AS `Nama_Pelanggan`,group_concat(distinct `m`.`Merk_Motor` separator ', ') AS `Motor_Disewa`,`t`.`Tanggal_Sewa` AS `Tanggal_Sewa`,`t`.`Tanggal_Kembali` AS `Tanggal_Kembali`,`t`.`Lama_Sewa` AS `Lama_Sewa`,`t`.`Metode_Pembayaran` AS `Metode_Pembayaran`,`t`.`Total_Bayar` AS `Total_Bayar`,`t`.`Status_Motor` AS `Status_Motor`,`t`.`Jumlah_Fasilitas_Dibeli` AS `Jumlah_Fasilitas_Dibeli`,`t`.`Subtotal_Fasilitas` AS `Subtotal_Fasilitas` from (((`tabel_transaksi` `t` join `tabel_pelanggan` `p` on(`p`.`ID_Pelanggan` = `t`.`ID_Pelanggan`)) left join `tabel_detail_transaksi` `dt` on(`dt`.`ID_Transaksi` = `t`.`ID_Transaksi`)) left join `tabel_motor` `m` on(`m`.`Plat_Motor` = `dt`.`Plat_Motor`)) group by `t`.`ID_Transaksi` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-10 22:20:28
