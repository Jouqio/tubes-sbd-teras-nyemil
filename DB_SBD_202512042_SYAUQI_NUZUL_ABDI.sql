
/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `db_teras_nyemil` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `db_teras_nyemil`;
DROP TABLE IF EXISTS `barang`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `barang` (
  `kode_barang` char(5) NOT NULL,
  `nama_barang` varchar(60) NOT NULL,
  `kategori` varchar(20) NOT NULL,
  `satuan` varchar(15) NOT NULL,
  PRIMARY KEY (`kode_barang`),
  UNIQUE KEY `nama_barang` (`nama_barang`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `barang` WRITE;
/*!40000 ALTER TABLE `barang` DISABLE KEYS */;
INSERT INTO `barang` VALUES
('BR001','Crispy SS 28G','Camilan','Pak'),
('BR002','Hollow Stik 28G','Camilan','Pak'),
('BR003','Chupa Chups 270G','Camilan','Toples'),
('BR004','Chocolatos Drink','Minuman','Renteng'),
('BR005','Mie Gelas Pedas','Mie & Bumbu','Renteng'),
('BR006','Choki Choki isi 20','Camilan','Kotak'),
('BR007','Gorio/GoPotato/Cookies','Camilan','Pak'),
('BR008','Beng Beng Maxx 384G','Camilan','Kotak'),
('BR009','Marimas/Chocorio','Minuman','Renteng'),
('BR010','Roma Wafello','Camilan','Pcs'),
('BR011','So Yumie','Camilan','Renteng'),
('BR012','Jetz 18G','Camilan','Renteng'),
('BR013','Mi Goreng Jumbo','Mie & Bumbu','Renteng'),
('BR014','Pop Ice Semua Rasa','Minuman','Renteng'),
('BR015','Chocolatos Keju isi 24','Camilan','Kotak'),
('BR016','Indocafe Maxtea 150','Minuman','Renteng'),
('BR017','Pilus','Camilan','Pak'),
('BR018','Garuda Rosta 11 Bawang','Camilan','Renteng'),
('BR019','Taro 17G BBQ','Camilan','Renteng'),
('BR020','Royal Palmia','Bahan Kue','Pcs'),
('BR021','Palmia Sachet','Bahan Kue','Sachet'),
('BR022','Tepung Cakra Kembar Ekonomis','Bahan Kue','Pcs'),
('BR023','Enak Pouch 260GR','Bahan Kue','Pouch'),
('BR024','Masako Rasa Sapi','Mie & Bumbu','Renteng'),
('BR025','Sosis So Nice Aja','Camilan','Toples'),
('BR026','Tepung Beras Rosebrand 500G','Bahan Kue','Bungkus'),
('BR027','Lazery 500G Bulat','Camilan','Toples'),
('BR028','Chiki Ball Coklat 16G','Camilan','Renteng'),
('BR029','Garuda Crunchy Bee 18G','Camilan','Renteng'),
('BR030','Ketagi 20G','Camilan','Pak'),
('BR031','Qtela 20 BBQ','Camilan','Renteng'),
('BR032','Superstar 300G+25G','Camilan','Kotak'),
('BR033','Chocolatos V isi 24','Camilan','Kotak'),
('BR034','Nice 360G','Camilan','Pak'),
('BR035','FF BKM Pouch 535GR','Camilan','Pouch'),
('BR036','Milo 22G','Minuman','Renteng'),
('BR037','Milkita Bubble isi 30','Camilan','Pak'),
('BR038','Dilan Sandwich','Camilan','Pak'),
('BR039','Gery Malkist All Flavour','Camilan','Renteng'),
('BR040','Hello Panda 10 Stroberi','Camilan','Pak'),
('BR041','Krisbee French Fries','Camilan','Renteng'),
('BR042','Makroni/Seblak Bulan Sabit','Camilan','Pak'),
('BR043','Soba Mie 15G','Mie & Bumbu','Renteng'),
('BR044','Charm Night Wing 29cm','Lainnya','Bungkus'),
('BR045','Choco Bol 20x7G','Camilan','Kotak'),
('BR046','Twistko 9G','Camilan','Renteng'),
('BR047','Chupa Chups 9G isi 30','Camilan','Toples'),
('BR048','Boribori Keju 8.6G','Camilan','Renteng'),
('BR049','Mola Kuaci Kupas 10G','Camilan','Renteng'),
('BR050','Beng-Beng Drink','Minuman','Renteng'),
('BR051','Cup Star 16oz isi 50','Kemasan','Pak'),
('BR052','Lid Cup 16oz','Kemasan','Pak'),
('BR053','Chocolatos Dark isi 24','Camilan','Kotak'),
('BR054','Fruta Gummybird','Camilan','Kotak'),
('BR055','Beng-Beng 400G','Camilan','Kotak'),
('BR056','Simas Royal 200G','Bahan Kue','Pcs'),
('BR057','Tepung Ketan Rosebrand 500G','Bahan Kue','Bungkus'),
('BR058','Besaku Bawang P 1000','Camilan','Pouch'),
('BR059','Ovaltine 22G','Minuman','Renteng'),
('BR060','Simas Palmia 200G','Bahan Kue','Bungkus'),
('BR061','Tepung Cakra Kembar Premium 1KG','Bahan Kue','Bungkus'),
('BR062','Tepung Segitiga Biru 1KG','Bahan Kue','Bungkus');
/*!40000 ALTER TABLE `barang` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `detail_pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_pembelian` (
  `no_pembelian` char(6) NOT NULL,
  `kode_barang` char(5) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(10,2) NOT NULL,
  PRIMARY KEY (`no_pembelian`,`kode_barang`),
  KEY `kode_barang` (`kode_barang`),
  CONSTRAINT `detail_pembelian_ibfk_1` FOREIGN KEY (`no_pembelian`) REFERENCES `pembelian` (`no_pembelian`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detail_pembelian_ibfk_2` FOREIGN KEY (`kode_barang`) REFERENCES `barang` (`kode_barang`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `detail_pembelian` WRITE;
/*!40000 ALTER TABLE `detail_pembelian` DISABLE KEYS */;
INSERT INTO `detail_pembelian` VALUES
('PB-001','BR001',1,20000.00),
('PB-001','BR002',1,20000.00),
('PB-001','BR003',1,25000.00),
('PB-001','BR004',1,21000.00),
('PB-001','BR005',2,9000.00),
('PB-001','BR006',1,18000.00),
('PB-001','BR007',1,10000.00),
('PB-001','BR008',1,43000.00),
('PB-001','BR009',2,3500.00),
('PB-001','BR010',1,9000.00),
('PB-001','BR011',1,9000.00),
('PB-001','BR012',1,17500.00),
('PB-001','BR013',1,10000.00),
('PB-001','BR014',1,12000.00),
('PB-001','BR015',1,21000.00),
('PB-001','BR016',1,25000.00),
('PB-001','BR017',1,9000.00),
('PB-001','BR018',2,9000.00),
('PB-001','BR019',1,19000.00),
('PB-002','BR020',4,10000.00),
('PB-002','BR021',1,8000.00),
('PB-002','BR022',2,14000.00),
('PB-002','BR023',1,9000.00),
('PB-002','BR024',1,5500.00),
('PB-003','BR003',1,25000.00),
('PB-003','BR025',1,20000.00),
('PB-003','BR026',1,10500.00),
('PB-003','BR027',1,35000.00),
('PB-004','BR017',3,9000.00),
('PB-004','BR018',1,9000.00),
('PB-004','BR028',1,17500.00),
('PB-004','BR029',2,18000.00),
('PB-004','BR030',1,21000.00),
('PB-004','BR031',1,19000.00),
('PB-004','BR032',1,22000.00),
('PB-004','BR033',2,21000.00),
('PB-004','BR034',1,7500.00),
('PB-004','BR035',1,20000.00),
('PB-004','BR036',1,19000.00),
('PB-004','BR037',1,25000.00),
('PB-005','BR014',3,12000.00),
('PB-005','BR016',1,25000.00),
('PB-005','BR038',1,18000.00),
('PB-005','BR039',1,9000.00),
('PB-005','BR040',2,9000.00),
('PB-005','BR041',1,9000.00),
('PB-005','BR042',1,20000.00),
('PB-005','BR043',3,10000.00),
('PB-005','BR044',1,18500.00),
('PB-005','BR045',1,17000.00),
('PB-005','BR046',1,10000.00),
('PB-005','BR047',2,24750.00),
('PB-005','BR048',1,9000.00),
('PB-005','BR049',1,16000.00),
('PB-005','BR050',1,22500.00),
('PB-006','BR051',1,28000.00),
('PB-006','BR052',1,8000.00),
('PB-007','BR017',3,9000.00),
('PB-007','BR018',2,9000.00),
('PB-007','BR032',1,22000.00),
('PB-007','BR036',1,19000.00),
('PB-007','BR053',1,21000.00),
('PB-007','BR054',1,17500.00),
('PB-007','BR055',1,38000.00),
('PB-007','BR056',1,9500.00),
('PB-007','BR057',1,23000.00),
('PB-007','BR058',1,23000.00),
('PB-007','BR059',1,19000.00),
('PB-008','BR026',1,11000.00),
('PB-008','BR043',2,10000.00),
('PB-008','BR056',3,9000.00),
('PB-008','BR060',1,7000.00),
('PB-008','BR061',1,17000.00),
('PB-008','BR062',1,16500.00);
/*!40000 ALTER TABLE `detail_pembelian` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `detail_penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_penjualan` (
  `no_penjualan` char(6) NOT NULL,
  `kode_produk` char(4) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga_satuan` decimal(10,2) NOT NULL,
  PRIMARY KEY (`no_penjualan`,`kode_produk`),
  KEY `kode_produk` (`kode_produk`),
  CONSTRAINT `detail_penjualan_ibfk_1` FOREIGN KEY (`no_penjualan`) REFERENCES `penjualan` (`no_penjualan`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `detail_penjualan_ibfk_2` FOREIGN KEY (`kode_produk`) REFERENCES `produk` (`kode_produk`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `detail_penjualan` WRITE;
/*!40000 ALTER TABLE `detail_penjualan` DISABLE KEYS */;
INSERT INTO `detail_penjualan` VALUES
('TN-001','PR01',2,17500.00),
('TN-002','PR02',1,45000.00),
('TN-003','PR01',2,35000.00),
('TN-004','PR02',1,45000.00),
('TN-004','PR03',2,50000.00),
('TN-005','PR04',1,145000.00),
('TN-006','PR01',3,35000.00),
('TN-007','PR06',1,5000.00),
('TN-008','PR05',1,45000.00),
('TN-009','PR05',1,45000.00),
('TN-010','PR07',1,5000.00),
('TN-010','PR08',1,1000.00),
('TN-010','PR09',1,1000.00),
('TN-011','PR10',2,2500.00),
('TN-012','PR06',1,5000.00),
('TN-013','PR06',1,5000.00),
('TN-013','PR11',1,2500.00);
/*!40000 ALTER TABLE `detail_penjualan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pelanggan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pelanggan` (
  `id_pelanggan` char(4) NOT NULL,
  `nama_pelanggan` varchar(50) NOT NULL,
  PRIMARY KEY (`id_pelanggan`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pelanggan` WRITE;
/*!40000 ALTER TABLE `pelanggan` DISABLE KEYS */;
INSERT INTO `pelanggan` VALUES
('PL01','Kak Isal (Rsud)'),
('PL02','Ustadzah Ulfah'),
('PL03','Teteh Ani Liyana'),
('PL04','Maknya Wildan 6A'),
('PL05','Ummiknya Inaya'),
('PL06','Mba Dwi Rsud'),
('PL07','Azkiya'),
('PL08','Ibunya Shihan'),
('PL09','Rian Marini Rsud'),
('PL10','Zaki'),
('PL11','Uwais'),
('PL12','Syauqi'),
('PL13','Rumy');
/*!40000 ALTER TABLE `pelanggan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `pembelian`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembelian` (
  `no_pembelian` char(6) NOT NULL,
  `no_nota_supplier` varchar(30) NOT NULL,
  `tanggal` datetime NOT NULL,
  `id_supplier` char(4) NOT NULL,
  `uang_bayar` decimal(10,2) NOT NULL,
  PRIMARY KEY (`no_pembelian`),
  UNIQUE KEY `id_supplier` (`id_supplier`,`no_nota_supplier`),
  CONSTRAINT `pembelian_ibfk_1` FOREIGN KEY (`id_supplier`) REFERENCES `supplier` (`id_supplier`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `pembelian` WRITE;
/*!40000 ALTER TABLE `pembelian` DISABLE KEYS */;
INSERT INTO `pembelian` VALUES
('PB-001','999172','2026-10-29 08:51:00','SP01',331500.00),
('PB-002','142246/K3K/UTM/1126','2026-11-12 11:05:28','SP02',91500.00),
('PB-003','1006973','2026-11-16 08:10:00','SP01',90500.00),
('PB-004','1010206','2026-11-23 07:13:00','SP01',265000.00),
('PB-005','1013128','2026-11-30 07:40:00','SP01',307500.00),
('PB-006','7878/JL/UTM/1226','2026-12-05 09:47:53','SP03',36000.00),
('PB-007','1020715','2026-12-16 07:25:00','SP01',237000.00),
('PB-008','1021169','2026-12-17 06:58:00','SP01',100500.00);
/*!40000 ALTER TABLE `pembelian` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `penjualan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `penjualan` (
  `no_penjualan` char(6) NOT NULL,
  `tanggal` date NOT NULL,
  `id_pelanggan` char(4) NOT NULL,
  `cara_pesan` enum('WA','Langsung') NOT NULL,
  `status_bayar` enum('Lunas','Belum') NOT NULL DEFAULT 'Belum',
  `metode_bayar` varchar(20) DEFAULT NULL,
  `ongkir` decimal(10,2) NOT NULL DEFAULT 0.00,
  `keterangan` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`no_penjualan`),
  KEY `id_pelanggan` (`id_pelanggan`),
  CONSTRAINT `penjualan_ibfk_1` FOREIGN KEY (`id_pelanggan`) REFERENCES `pelanggan` (`id_pelanggan`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `penjualan` WRITE;
/*!40000 ALTER TABLE `penjualan` DISABLE KEYS */;
INSERT INTO `penjualan` VALUES
('TN-001','2026-09-09','PL01','WA','Lunas','Transfer BRI',0.00,NULL),
('TN-002','2026-09-16','PL02','WA','Lunas','Transfer BRI',0.00,NULL),
('TN-003','2026-10-20','PL03','WA','Lunas','Transfer BRI',0.00,'Diantar 22-10-2026'),
('TN-004','2026-11-17','PL04','WA','Lunas',NULL,5000.00,'Diantar ke rumah, isi 10 pcs per box'),
('TN-005','2026-11-17','PL05','WA','Lunas','Transfer BRI',0.00,'Paket 3 box bolen isi mix'),
('TN-006','2026-11-18','PL06','WA','Lunas',NULL,0.00,'PO, diantar ke RS 20-11-2026'),
('TN-007','2026-12-12','PL07','Langsung','Lunas','Tunai',0.00,NULL),
('TN-008','2026-12-13','PL08','WA','Lunas','Transfer BRI',0.00,NULL),
('TN-009','2026-12-15','PL09','WA','Lunas',NULL,5000.00,NULL),
('TN-010','2026-12-18','PL10','Langsung','Lunas','Tunai',0.00,NULL),
('TN-011','2026-12-20','PL11','Langsung','Lunas','Tunai',0.00,NULL),
('TN-012','2026-12-20','PL12','Langsung','Lunas','Tunai',0.00,NULL),
('TN-013','2026-12-20','PL13','Langsung','Lunas','Tunai',0.00,NULL);
/*!40000 ALTER TABLE `penjualan` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `produk` (
  `kode_produk` char(4) NOT NULL,
  `nama_produk` varchar(50) NOT NULL,
  `kategori` varchar(30) NOT NULL,
  `satuan` varchar(15) NOT NULL,
  `harga_jual` decimal(10,2) NOT NULL,
  `kode_barang` char(5) DEFAULT NULL,
  PRIMARY KEY (`kode_produk`),
  UNIQUE KEY `nama_produk` (`nama_produk`),
  KEY `kode_barang` (`kode_barang`),
  CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`kode_barang`) REFERENCES `barang` (`kode_barang`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES
('PR01','Peyek Seroja Kacang Tanah','Peyek (buatan sendiri)','Bungkus',35000.00,NULL),
('PR02','Bolen Pisang Coklat','Bolen (buatan sendiri)','Box',45000.00,NULL),
('PR03','Bolen Pisang Coklat Keju','Bolen (buatan sendiri)','Box',50000.00,NULL),
('PR04','Bolen Mix isi 3 Box','Bolen (buatan sendiri)','Paket',145000.00,NULL),
('PR05','Bolen Coklat','Bolen (buatan sendiri)','Box',45000.00,NULL),
('PR06','Pop Ice Rasa Mangga','Minuman','Cup',5000.00,'BR014'),
('PR07','Pop Ice Rasa Coklat','Minuman','Cup',5000.00,'BR014'),
('PR08','Pilus','Camilan Eceran','Bungkus',1000.00,'BR017'),
('PR09','Wafello','Camilan Eceran','Bungkus',1000.00,'BR010'),
('PR10','Hollow Stik','Camilan Eceran','Bungkus',2500.00,'BR002'),
('PR11','Beng-Beng','Camilan Eceran','Bungkus',2500.00,NULL);
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;
DROP TABLE IF EXISTS `supplier`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `supplier` (
  `id_supplier` char(4) NOT NULL,
  `nama_supplier` varchar(50) NOT NULL,
  `jenis_usaha` varchar(30) DEFAULT NULL,
  `alamat` varchar(100) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`id_supplier`),
  UNIQUE KEY `nama_supplier` (`nama_supplier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

LOCK TABLES `supplier` WRITE;
/*!40000 ALTER TABLE `supplier` DISABLE KEYS */;
INSERT INTO `supplier` VALUES
('SP01','Toko Cakrawala','Retail & Grosir','Jl. Ir. Juanda Psr. Rawa Indah, Bontang','081346416660'),
('SP02','Bahan Kue 77','Toko Bahan Kue','Jl. Ir. H. Juanda, Bontang',NULL),
('SP03','Sentra Jaya','Toko Plastik & Kemasan','Jl. H.M. Ardans Pisangan, Bontang','081347051518'),
('SP04','Toko Simpang Emas','Toko Kelontong',NULL,NULL);
/*!40000 ALTER TABLE `supplier` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

