-- MySQL dump 10.13  Distrib 5.5.45, for Linux (x86_64)
--
-- Host: localhost    Database: izywebho_chinhuat
-- ------------------------------------------------------
-- Server version	5.5.45-cll-lve

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `tb_customer`
--

DROP TABLE IF EXISTS `tb_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_customer` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `username` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `tgllogin` date NOT NULL,
  `grupuser` varchar(25) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `password` varchar(120) NOT NULL,
  `alamat` varchar(120) NOT NULL,
  `telpon` varchar(20) NOT NULL,
  `hp` varchar(25) NOT NULL,
  `ym` varchar(120) NOT NULL,
  `kabupaten` varchar(120) NOT NULL,
  `kota` varchar(120) NOT NULL,
  `kecamatan` varchar(120) NOT NULL,
  `kodepos` varchar(15) NOT NULL,
  `negara` varchar(120) NOT NULL,
  `tempatlahir` varchar(120) NOT NULL,
  `tgllahir` varchar(12) NOT NULL,
  `sex` varchar(8) NOT NULL,
  `ktp` varchar(120) NOT NULL,
  `tgldaftar` date NOT NULL,
  `tglaktivasi` date NOT NULL,
  `tglvalidasi` date NOT NULL,
  `aktivasi` int(1) NOT NULL,
  `status` varchar(3) NOT NULL,
  `donatur` int(12) NOT NULL,
  `validasi` int(1) NOT NULL,
  `images` varchar(120) NOT NULL,
  `profile` int(11) NOT NULL,
  `top` int(2) NOT NULL,
  `token` varchar(120) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `email` (`email`),
  KEY `nama` (`nama`),
  KEY `email_2` (`email`),
  KEY `email_3` (`email`),
  KEY `nama_2` (`nama`),
  KEY `email_4` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_customer`
--

LOCK TABLES `tb_customer` WRITE;
/*!40000 ALTER TABLE `tb_customer` DISABLE KEYS */;
INSERT INTO `tb_customer` (`id`, `username`, `email`, `tgllogin`, `grupuser`, `nama`, `password`, `alamat`, `telpon`, `hp`, `ym`, `kabupaten`, `kota`, `kecamatan`, `kodepos`, `negara`, `tempatlahir`, `tgllahir`, `sex`, `ktp`, `tgldaftar`, `tglaktivasi`, `tglvalidasi`, `aktivasi`, `status`, `donatur`, `validasi`, `images`, `profile`, `top`, `token`) VALUES (7,'hendri_aa@yahoo.com','hendri_aa@yahoo.com','2015-05-12','1','Hendri','0000000','Jl. Prof Hm Yamin SH. No. 295A','08126093877','','','','Medan','','202326','','','','','','2015-02-26','0000-00-00','0000-00-00',0,'',0,0,'',0,0,'3g4rm7c1k69m5o0idierhpl0q6'),(8,'it@mjsolusindo.com','it@mjsolusindo.com','2015-03-05','1','Ali Bangun Gea','123456','Tembung','08566020716','','','','Deli Serdang','','20371','','','','','','2015-03-05','0000-00-00','0000-00-00',0,'',0,0,'',0,0,'clarq4ldjrm8cfjvflm29e3b95'),(9,'mirza_ppl@yahoo.com','mirza_ppl@yahoo.com','0000-00-00','1','mirza','2014oceanlaundry','jl. peutua bayeun dusun III gampong matang seulimeng kecamatan langsa barat','08126918711','','','','langsa','','24413','','','','','','2015-04-19','0000-00-00','0000-00-00',0,'',0,0,'',0,0,''),(10,'martinus_tj@yahoo.com','martinus_tj@yahoo.com','0000-00-00','1','Martinus Tjendana','felicia2106','Jl. Kpt Jumhana Gg Intan No. 77 A / 11 H','0811645663','','','','Medan','','20216','','','','','','2015-04-27','0000-00-00','0000-00-00',0,'',0,0,'',0,0,''),(11,'gotalupega@gmail.com','gotalupega@gmail.com','2015-05-10','1','Maulana Miftahul Jannah','313354354','Jl. Pemuda Persil No. 01 Rawamangun','+6285710484480','','','','Jakarta Timur','','13220','','','','','','2015-05-10','0000-00-00','0000-00-00',0,'',0,0,'',0,0,''),(12,'yohhendry@outlook.com','yohhendry@outlook.com','2015-06-01','1','Hendry','pandaren','jl. warni no. 26','082164392249','','','','medan','','20236','','','','','','2015-06-01','0000-00-00','0000-00-00',0,'',0,0,'',0,0,''),(13,'wahyu.suryanto@gmail.com','wahyu.suryanto@gmail.com','2015-06-16','1','wahyu suryanto','wirosableng212','ISC CSO Graha Merah Putih Jl. Japati No.1 Lt. 4','0811233332','','','','BANDUNG','','40133','','','','','','2015-06-14','0000-00-00','0000-00-00',0,'',0,0,'',0,0,'26lj6kvdn768se1b4ravr5u4l4'),(63,'febriandiantagra@gmail.co.eu','febriandiantagra@gmail.co.eu','0000-00-00','','Febri','000000','Arabic St. ','+07-86653335','','','','Singapore','','346-4776','','','','','','0000-00-00','0000-00-00','0000-00-00',0,'',0,0,'',0,0,'ncfa71c8uherjtcc07n7ut8i95'),(64,'benyaminginting@gmail.com','benyaminginting@gmail.com','0000-00-00','','Benyamin','000000','Medan Baru','085322332121','','','','Medan','','20122','','','','','','0000-00-00','0000-00-00','0000-00-00',0,'',0,0,'',0,0,'26lj6kvdn768se1b4ravr5u4l4');
/*!40000 ALTER TABLE `tb_customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_detailtrans`
--

DROP TABLE IF EXISTS `tb_detailtrans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_detailtrans` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `nofak` varchar(20) NOT NULL,
  `email` varchar(160) NOT NULL,
  `qty` int(5) NOT NULL,
  `barang` varchar(80) NOT NULL,
  `harga` double NOT NULL,
  `disc` double NOT NULL,
  `disc_perc` float NOT NULL,
  `totalharga` double NOT NULL,
  `info` text NOT NULL,
  KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=164 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_detailtrans`
--

LOCK TABLES `tb_detailtrans` WRITE;
/*!40000 ALTER TABLE `tb_detailtrans` DISABLE KEYS */;
INSERT INTO `tb_detailtrans` (`id`, `nofak`, `email`, `qty`, `barang`, `harga`, `disc`, `disc_perc`, `totalharga`, `info`) VALUES (157,'FKT189','gotalupega@gmail.com',4,'96',420000,0,0,0,'{\"color\":\"\",\"size\":\"\",\"weight\":\"\"}'),(159,'FKT191','wahyu.suryanto@gmail.com',10,'106',4500,0,0,0,'{\"color\":\"\",\"size\":\"\",\"weight\":\"\"}'),(160,'FKT192','it@mjsolusindo.com',1,'85',20000,0,0,20000,'{\"product_id\":\"85\",\"basketsession\":\"t5hnn1hjbddrh337bduc8udce4\",\"product_price\":\"20000\",\"info\":\"\",\"atribut_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"atribut2_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"name\":\"Bayam Maestro\",\"qty\":\"10\",\"merek\":\"\",\"simple\":\"\",\"price\":\"20000\",\"spesial\":\"0\",\"images\":\"..\\/images\\/products\\/Seed\\/20150303150051-1.jpg\",\"alias\":\"Bayam-Maestro\",\"disc\":\"0\",\"atribut\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"atribut2\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"berat\":\"0.1\",\"category_id\":\"20\",\"category_name\":\"Accessories\",\"category_alias\":\"Accessories\",\"qty_item\":\"1\",\"totalberat_item\":0.1,\"diskon_item\":0,\"totalharga_item\":20000}'),(161,'FKT192','it@mjsolusindo.com',2,'107',230000,0,0,460000,'{\"product_id\":\"107\",\"basketsession\":\"t5hnn1hjbddrh337bduc8udce4\",\"product_price\":\"230000\",\"info\":\"\",\"atribut_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"atribut2_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"name\":\"PH Meter 2 Digit + Backlight\",\"qty\":\"10\",\"merek\":\"\",\"simple\":\"\",\"price\":\"230000\",\"spesial\":\"0\",\"images\":\"..\\/images\\/products\\/Gardening_Tools\\/PH_meter_Backlight.jpg\",\"alias\":\"PH-Meter-2-Digit-Backlight\",\"disc\":\"0\",\"atribut\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"atribut2\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"berat\":\"0.13\",\"category_id\":\"20\",\"category_name\":\"Accessories\",\"category_alias\":\"Accessories\",\"qty_item\":\"2\",\"totalberat_item\":0.26,\"diskon_item\":0,\"totalharga_item\":460000}'),(162,'FKT193','wahyu.suryanto@gmail.com',1,'85',20000,0,0,20000,'{\"product_id\":\"85\",\"basketsession\":\"26lj6kvdn768se1b4ravr5u4l4\",\"product_price\":\"20000\",\"info\":\"\",\"atribut_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"atribut2_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"name\":\"Bayam Maestro\",\"qty\":\"10\",\"merek\":\"\",\"simple\":\"\",\"price\":\"20000\",\"spesial\":\"0\",\"images\":\"..\\/images\\/products\\/Seed\\/20150303150051-1.jpg\",\"alias\":\"Bayam-Maestro\",\"disc\":\"0\",\"atribut\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"atribut2\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"berat\":\"0.1\",\"category_id\":\"20\",\"category_name\":\"Accessories\",\"category_alias\":\"Accessories\",\"qty_item\":\"1\",\"totalberat_item\":0.1,\"diskon_item\":0,\"totalharga_item\":20000}'),(163,'FKT193','wahyu.suryanto@gmail.com',1,'107',230000,0,0,230000,'{\"product_id\":\"107\",\"basketsession\":\"26lj6kvdn768se1b4ravr5u4l4\",\"product_price\":\"230000\",\"info\":\"\",\"atribut_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"atribut2_cart\":\"{\\\"name\\\":\\\"\\\",\\\"value\\\":\\\"\\\"}\",\"name\":\"PH Meter 2 Digit + Backlight\",\"qty\":\"10\",\"merek\":\"\",\"simple\":\"\",\"price\":\"230000\",\"spesial\":\"0\",\"images\":\"..\\/images\\/products\\/Gardening_Tools\\/PH_meter_Backlight.jpg\",\"alias\":\"PH-Meter-2-Digit-Backlight\",\"disc\":\"0\",\"atribut\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"atribut2\":\"{\\\"name\\\":\\\"\\\",\\\"data\\\":\\\"\\\"}\",\"berat\":\"0.13\",\"category_id\":\"20\",\"category_name\":\"Accessories\",\"category_alias\":\"Accessories\",\"qty_item\":\"1\",\"totalberat_item\":0.13,\"diskon_item\":0,\"totalharga_item\":230000}');
/*!40000 ALTER TABLE `tb_detailtrans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_grupuser`
--

DROP TABLE IF EXISTS `tb_grupuser`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_grupuser` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `grupuser` varchar(25) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_grupuser`
--

LOCK TABLES `tb_grupuser` WRITE;
/*!40000 ALTER TABLE `tb_grupuser` DISABLE KEYS */;
INSERT INTO `tb_grupuser` (`id`, `grupuser`) VALUES (1,'MIS'),(2,'USERS'),(3,'developer');
/*!40000 ALTER TABLE `tb_grupuser` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_jurnal_item`
--

DROP TABLE IF EXISTS `tb_jurnal_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_jurnal_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kode_item` varchar(20) NOT NULL,
  `alias` varchar(50) NOT NULL,
  `kodekategori` varchar(10) NOT NULL,
  `nama_item` varchar(200) NOT NULL,
  `keterangan` text NOT NULL,
  `jenis` tinyint(1) NOT NULL COMMENT '0=debit,1=kredit',
  `updateby` varchar(100) NOT NULL,
  `insertby` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kode_item` (`kode_item`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_jurnal_item`
--

LOCK TABLES `tb_jurnal_item` WRITE;
/*!40000 ALTER TABLE `tb_jurnal_item` DISABLE KEYS */;
INSERT INTO `tb_jurnal_item` (`id`, `kode_item`, `alias`, `kodekategori`, `nama_item`, `keterangan`, `jenis`, `updateby`, `insertby`) VALUES (1,'BYR001','BYR001A001','A001','Bayar Parkir medan','test',1,'{\"by\":\"admin\",\"on\":\"2015-11-10 0:07:04\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}'),(2,'Pb','PbA001','A001','Pembayaran Invoice','Penerimaan uang ',0,'{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}'),(3,'BY002','BY002A002','A002','Bayar Parkir B','test',1,'{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}'),(5,'M01','M01A003','A003','Penarikan tunai ','asd',1,'{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}'),(6,'asd','asdA003','A003','Pemasukan dana','asd',0,'{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}'),(7,'GJ','GJA003','A003','Bayar Gaji Karyawan kantor','Bayar Gaji Karyawan kantor',1,'{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 15:54:10\"}'),(8,'PLS','PLSA003','A003','Pulsa HP Kantor','Untuk pencatatan pembelian pulsa hp kantor, baik untuk no.xl dan simpati',1,'{\"by\":\"admin\",\"on\":\"2015-11-06 17:59:16\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 17:59:16\"}'),(9,'PIU','PIUA002','A002','Penerimaan Uang Jasa Pengiriman Barang','Penerimaan Uang Jasa Pengiriman Barang',0,'{\"by\":\"admin\",\"on\":\"2015-11-07 17:20:57\"}','{\"by\":\"admin\",\"on\":\"2015-11-07 17:20:57\"}');
/*!40000 ALTER TABLE `tb_jurnal_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_jurnal_kategori_item`
--

DROP TABLE IF EXISTS `tb_jurnal_kategori_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_jurnal_kategori_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `kodekategori` varchar(10) NOT NULL,
  `namakategori` varchar(200) NOT NULL,
  `keterangan` varchar(200) NOT NULL,
  `insertby` varchar(100) NOT NULL,
  `updateby` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kodekategori` (`kodekategori`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COMMENT='isinya kategori 1, 2, 3, (truk, container, operasional)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_jurnal_kategori_item`
--

LOCK TABLES `tb_jurnal_kategori_item` WRITE;
/*!40000 ALTER TABLE `tb_jurnal_kategori_item` DISABLE KEYS */;
INSERT INTO `tb_jurnal_kategori_item` (`id`, `kodekategori`, `namakategori`, `keterangan`, `insertby`, `updateby`) VALUES (1,'A001','Kategori Truk','Segala sesuatu yang berhubungan dengan truk','{\"by\":\"admin\",\"on\":\"2015-11-02 17:32:11\"}','{\"by\":\"admin\",\"on\":\"2015-11-02 17:32:11\"}'),(2,'A002','Kategori kontainer','Segala sesuatu yang berhubungan dengan kontainer','{\"by\":\"admin\",\"on\":\"2015-11-02 17:32:11\"}','{\"by\":\"admin\",\"on\":\"2015-11-02 17:32:11\"}'),(3,'A003','Kategori operasional kantor','Segala sesuatu tentang pembiayaan operasional kantor','{\"by\":\"admin\",\"on\":\"2015-11-02 17:32:11\"}','{\"by\":\"admin\",\"on\":\"2015-11-02 17:32:11\"}');
/*!40000 ALTER TABLE `tb_jurnal_kategori_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_jurnal_saldo`
--

DROP TABLE IF EXISTS `tb_jurnal_saldo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_jurnal_saldo` (
  `id` int(11) NOT NULL,
  `kodesaldo` varchar(50) NOT NULL,
  `tanggal` date NOT NULL,
  `kodekategori` varchar(10) NOT NULL,
  `total` double NOT NULL COMMENT 'isinya nominal uang'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_jurnal_saldo`
--

LOCK TABLES `tb_jurnal_saldo` WRITE;
/*!40000 ALTER TABLE `tb_jurnal_saldo` DISABLE KEYS */;
/*!40000 ALTER TABLE `tb_jurnal_saldo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_jurnal_transaksi`
--

DROP TABLE IF EXISTS `tb_jurnal_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_jurnal_transaksi` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `kodetransaksi` varchar(100) NOT NULL,
  `kodekategori` varchar(10) NOT NULL,
  `kode_item` varchar(20) NOT NULL,
  `namatransaksi` varchar(200) NOT NULL,
  `jenis` tinyint(1) NOT NULL COMMENT '0=debit, 1=kredit',
  `jumlah` double NOT NULL COMMENT 'ini nilai uangnya',
  `keterangan` varchar(200) NOT NULL,
  `noref` varchar(100) NOT NULL,
  `updateby` varchar(100) NOT NULL,
  `insertby` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kodetransaksi` (`kodetransaksi`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_jurnal_transaksi`
--

LOCK TABLES `tb_jurnal_transaksi` WRITE;
/*!40000 ALTER TABLE `tb_jurnal_transaksi` DISABLE KEYS */;
INSERT INTO `tb_jurnal_transaksi` (`id`, `tanggal`, `kodetransaksi`, `kodekategori`, `kode_item`, `namatransaksi`, `jenis`, `jumlah`, `keterangan`, `noref`, `updateby`, `insertby`) VALUES (6,'2015-11-02','001/XI/15','A003','asd','Pemasukan dana',0,2500000,'Kas masuk dari bos untuk bulan november 2015','','{\"by\":\"admin\",\"on\":\"2015-11-06 18:02:47\"}','{\"by\":\"admin\",\"on\":\"2015-11-06 17:57:45\"}');
/*!40000 ALTER TABLE `tb_jurnal_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_otorisasi_admin`
--

DROP TABLE IF EXISTS `tb_otorisasi_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_otorisasi_admin` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `idgrupuser` int(11) NOT NULL,
  `idmodul` int(11) NOT NULL,
  `is_can_view` tinyint(1) NOT NULL,
  `is_can_insert` tinyint(1) NOT NULL,
  `is_can_update` tinyint(1) NOT NULL,
  `is_can_delete` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=596 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_otorisasi_admin`
--

LOCK TABLES `tb_otorisasi_admin` WRITE;
/*!40000 ALTER TABLE `tb_otorisasi_admin` DISABLE KEYS */;
INSERT INTO `tb_otorisasi_admin` (`id`, `idgrupuser`, `idmodul`, `is_can_view`, `is_can_insert`, `is_can_update`, `is_can_delete`) VALUES (426,1,79,1,0,0,0),(427,1,82,1,0,0,0),(428,1,83,1,0,0,0),(429,1,101,1,1,1,1),(430,1,85,1,1,1,1),(431,1,86,1,1,1,1),(432,1,89,1,1,1,1),(433,1,90,1,1,1,1),(434,1,91,1,1,1,1),(435,1,87,1,1,1,1),(436,1,92,1,1,1,1),(437,1,93,1,1,1,1),(438,1,94,1,1,1,1),(439,1,98,1,1,1,1),(440,1,99,1,1,1,1),(441,1,100,1,1,1,1),(442,1,95,1,1,1,1),(443,1,96,1,0,0,0),(444,1,88,1,1,1,1),(445,1,97,1,1,1,1),(466,3,79,1,0,0,0),(467,3,82,1,0,0,0),(468,3,83,1,0,0,0),(469,3,101,1,1,1,1),(470,3,102,1,1,1,1),(471,3,85,1,1,1,1),(472,3,86,1,1,1,1),(473,3,89,1,1,1,1),(474,3,90,1,1,1,1),(475,3,91,1,1,1,1),(476,3,87,1,1,1,1),(477,3,92,1,1,1,1),(478,3,93,1,1,1,1),(479,3,94,1,1,1,1),(480,3,98,1,1,1,1),(481,3,99,1,1,1,1),(482,3,100,1,1,1,1),(483,3,95,1,1,1,1),(484,3,96,1,0,0,0),(485,3,88,1,1,1,1),(486,3,97,1,1,1,1),(579,2,79,1,0,0,0),(580,2,82,1,0,0,0),(581,2,83,0,0,0,0),(582,2,101,1,1,1,1),(583,2,102,1,1,1,1),(584,2,103,1,1,1,1),(585,2,85,0,1,1,1),(586,2,86,0,1,1,1),(587,2,89,1,1,1,1),(588,2,90,0,1,1,1),(589,2,91,0,1,1,1),(590,2,104,1,0,0,0),(591,2,105,1,0,0,0),(592,2,95,0,1,1,1),(593,2,96,0,0,0,0),(594,2,88,0,1,1,1),(595,2,97,0,1,1,1);
/*!40000 ALTER TABLE `tb_otorisasi_admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_otorisasi_groupmenu`
--

DROP TABLE IF EXISTS `tb_otorisasi_groupmenu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_otorisasi_groupmenu` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nama` varchar(200) NOT NULL,
  `icon` varchar(200) NOT NULL,
  `urut` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_otorisasi_groupmenu`
--

LOCK TABLES `tb_otorisasi_groupmenu` WRITE;
/*!40000 ALTER TABLE `tb_otorisasi_groupmenu` DISABLE KEYS */;
INSERT INTO `tb_otorisasi_groupmenu` (`id`, `nama`, `icon`, `urut`) VALUES (1,'Settings','icon-cog',1),(2,'Master Data','icon-list',2),(3,'Transaksi','fa-briefcase',3),(4,'Laporan','fa-newspaper-o',4),(5,'Otorisasi','icon-user',5);
/*!40000 ALTER TABLE `tb_otorisasi_groupmenu` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_otorisasi_module_item`
--

DROP TABLE IF EXISTS `tb_otorisasi_module_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_otorisasi_module_item` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `groupmenu` varchar(50) NOT NULL,
  `menu` varchar(80) NOT NULL,
  `module` varchar(50) DEFAULT NULL,
  `deskripsi` varchar(200) DEFAULT NULL,
  `parent` int(1) NOT NULL,
  `is_menu` tinyint(1) NOT NULL,
  `single_module` tinyint(1) NOT NULL,
  `urut` int(11) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=106 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_otorisasi_module_item`
--

LOCK TABLES `tb_otorisasi_module_item` WRITE;
/*!40000 ALTER TABLE `tb_otorisasi_module_item` DISABLE KEYS */;
INSERT INTO `tb_otorisasi_module_item` (`id`, `groupmenu`, `menu`, `module`, `deskripsi`, `parent`, `is_menu`, `single_module`, `urut`) VALUES (78,'Produk','Data Kategori Produk','catproduct','Data Kategori Produk',0,1,0,1),(79,'Settings','Dashboard','dashboard','Halaman utama program backend',0,1,1,1),(82,'Settings','Account Setting','profile','Untuk mengubah password akun',0,1,1,2),(83,'Settings','Setting Perusahaan','setting','Untuk melihat dan mengubah pengaturan website',0,1,1,3),(84,'Produk','Data Produk','product','Untuk manajemen data produk',0,1,0,2),(85,'Transaksi','Data Customer','customer','data pelanggan ',0,1,0,1),(86,'Transaksi','Data Payment','payment','Manipulasi data metode pembayaran - rekening',0,1,0,2),(87,'Halaman','Data Banner','banner','',0,1,0,1),(88,'Otorisasi','Data User','user','Data user',0,1,0,2),(89,'Transaksi','Data Transaksi','transaction','Manipulasi data transaksi',0,1,0,3),(90,'Transaksi','Data Kurir','courier','Manipulasi Data kurir / vendor pengiriman Barang',0,1,0,4),(91,'Transaksi','Data Tarif Kurir','courierrate','Manipulasi Data tarif kurir pengiriman barang',0,1,0,5),(92,'Halaman','Data Page','page','Manipulasi data page/halaman',0,1,0,2),(93,'Halaman','Data Artikel','article','Manipulasi data artikel',0,1,0,3),(94,'Halaman','Data FAQ','faq','Manipulasi data faq',0,1,0,4),(95,'Otorisasi','Data Group User','groupuser','Manipulasi data grup user',0,1,0,1),(96,'Otorisasi','Pengaturan Otorisasi','auth','Untuk mengubah otorisasi pengguna terhadap modul program yang disediakan',0,1,1,2),(97,'Otorisasi','Data Modul','moduleitem','Manipulasi data modul item program',0,1,0,4),(98,'Halaman','Data Kategori Konten','catcontent','modul kategori artikel',0,1,0,4),(99,'Halaman','Data Kategori Galeri','catgallery','Manipulasi data kategori gallery',0,1,0,7),(100,'Halaman','Data Galeri','gallery','Manipulasi data gallery',0,1,0,8),(101,'Master Data','Kategori Item Jurnal','kategoriitem','Data kategori item jurnal, seperti ',0,1,0,1),(102,'Master Data','Item Jurnal','itemjurnal','Item jurnal kas',0,1,0,2),(103,'Transaksi','Transaksi Jurnal','transaksijurnal','Owh yeaghh',0,1,0,1),(104,'Laporan','Lap. Trans. Jurnal','laptransjurnal','Laporan Transaksi Jurnal',0,1,1,1),(105,'Laporan','Lap. Trans. Per Kategori','laptransperkategori','Laporan Transaksi Per Kategori',0,1,1,2);
/*!40000 ALTER TABLE `tb_otorisasi_module_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_pages`
--

DROP TABLE IF EXISTS `tb_pages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_pages` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `page` varchar(50) COLLATE latin1_general_ci NOT NULL,
  `title` varchar(120) COLLATE latin1_general_ci NOT NULL,
  `content` longtext COLLATE latin1_general_ci,
  `lan` varchar(2) COLLATE latin1_general_ci NOT NULL,
  `status` int(11) DEFAULT NULL,
  `keyword` text COLLATE latin1_general_ci NOT NULL,
  `description` text COLLATE latin1_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  KEY `judul` (`page`)
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=latin1 COLLATE=latin1_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_pages`
--

LOCK TABLES `tb_pages` WRITE;
/*!40000 ALTER TABLE `tb_pages` DISABLE KEYS */;
INSERT INTO `tb_pages` (`id`, `tanggal`, `page`, `title`, `content`, `lan`, `status`, `keyword`, `description`) VALUES (59,'2011-11-01','about','About Us','<p><font face=\"Arial\"><b><font style=\"font-size: 11pt\">Welcome</font></b><font style=\"font-size: 11pt\"> to our online hydroponics shop and gardening information resource. </font> </font></p> <p><font face=\"Arial\" style=\"font-size: 11pt\">Hydroponics the growing of plants without soil, has developed from the findings of experiments carried out to determine what substances make plants grow and the composition of plants. Such work on plant constituents dates back as early as the 1600s. However, plants were being grown in a soil less culture far earlier than this. Hydroponics is at least as ancient as the pyramids. A primitive form has been carried on in Kashmir for centuries. <br /> The process of hydroponics growing in our oceans goes back to about the time the earth was created. Hydroponic growing preceded soil growing. But as a farming tool, many believe it started in the ancient city of Babylon with its famous hanging gardens, which are listed as one of the Seven Wonders of the Ancient World, and was probably one of the first successful attempts to grow plants hydroponically.<br /> Many gardening writers have suggested that the Hanging Gardens of Babylon were in fact an elaborate hydroponic system, into which fresh water rich in oxygen and nutrients was regularly pumped.</font></p> <p><font face=\"Arial\" style=\"font-size: 11pt\">Our aim is to provide the home grower with the best tools available for todayâ€™s hydroponics horticulture, along with the information needed to apply our products to their highest potential. We believe in scalability, so why not give us a call we will guide you through our unbeatable range of hydroponics systems, grow media, plant nutrient, propagating accessories. Contact us today, we are positive that we can get you growing! </font></p> <p><font face=\"Arial\" style=\"font-size: 11pt\">Experience has taught us that an exceptional level of service combined with excellent industry knowledge and consistently low prices means that our customers are always pleased they discovered Hydroponics shop. Browse our easy to use online grow shop, you will be surprised at our extensive selection of indoor hydroponics gardening equipment.</font></p> <p><font face=\"Arial\"><b><font style=\"font-size: 11pt\">All</font></b><font style=\"font-size: 11pt\"> products featured within our catalogue have been carefully selected from the worlds leading manufacturers of hydroponics equipment. At Hydrozoneponic.com, with only a few clicks, you can buy everything necessary for successful horticulture including hydroponics kits, liquid fertilizers and much more.</font></font></p><p><strong><font face=\"Arial\" style=\"font-size: 11pt\"> </font></strong><font face=\"Arial\" style=\"font-size: 11pt\"><b>Ordering</b> from us is very simple as there are several quick and easy methods - <b>secure</b> online ordering, grow shop purchase, phone, fax, email or post. Contact us today for more information. </font></p>','',1,'hidroponik','it is a very nice site'),(60,'2011-11-02','howto','How To Shop','<p><strong>Sign Up/Sign In</strong></p> <p>1. Anda harus menjadi member kami terlebih dahulu. Jika Anda belum menjadi member Hydrozoneponic.com, silahkan klik sign&#160;up, dan mengisi data secara lengkap.<br /> 2. Jika Anda sudah menjadi member Hydrozoneponic.com, silahkan&#160;<a href=\"signin.php\">login disini.</a></p> <p><strong>Pilih Produk/Merchandise</strong></p> <p>1. Silahkan memilih produk/merchandise yang di inginkan.<br /> 2. Klik tombol \"Add to cart\".<br /> 3. Setelah selesai memesan, klik tombol \"Cart\" di sebelah kanan atas</p> <p><strong>Order Summary</strong></p> <p>1. Pada halaman ini akan tampil perincian produk yang anda pilih berikut total jumlah secara keseluruhan.<br /> 2. Jika ingin menambah quantity, klik tombol \" \" disebelah harga.<br /> 3. Untuk kembali memesan produk lainnya, klik tombol \"Continue Shopping\" diatas table<br /> 4. Setelah memastikan pesanan, klik tombol \"Next Step\" diatas table.</p> <p><strong>Data Pengiriman</strong></p> <p>1. Pada halaman ini anda diminta untuk mengisi form untuk data pengiriman barang belanjaan.<br /> 2. Jika sudah selesai semua, silahkan klik \"Confirm Checkout\"</p> <p><strong>Ringkasan Pembayaran</strong></p> <p>Setelah melakukan pembayaran sistem kami akan mengirimkan email notifikasi bahwa transaksi pembayaran telah berhasil.</p> <p><strong>CATATAN :</strong></p> <p>Jika Anda memilih pembayaran melalui transfer bank, Anda diwajibkan melakukan konfirmasi pembayaran&#160;dengan mengirimkan bukti pembayaran melalui akun Anda di Hydrozoneponic.com (<a href=\"invoice.php\">klik disini</a>)&#160; email yang tertera di sebelah atas logo website dalam waktu maksimum 24 jam setelah melakukan pembayaran.<br /> Barang akan di kirim setelah Anda telah melakukan proses konfirmasi pembayaran.</p>','',1,'',''),(62,'2011-11-02','welcome','Our Promo','<h1 style=\"text-align: center;\">COMING SOON</h1>','',1,'',''),(64,'2012-04-04','thanks','Purchase Order Sent','<p>Terima kasih telah berbelanja...</p>','',1,'',''),(70,'2012-04-27','regselesai','Registrasi Berhasil','<p>Halo... registrasi berhasil...</p>','',1,'',''),(71,'2014-02-17','systep3','Syarat & Ketentuan','<ol>\r\n<li><img src=\"../../image/brokolo.PNG\" alt=\"\" />Hanya pesanan yang <strong class=\"color1\">telah melakukan pembayaran</strong> yang akan diproses untuk pengiriman.</li>\r\n<li>Pada umumnya barang adalah ready-stock, namun bila produk pesanan Anda tidak tersedia, Sales Consultant kami akan membantu mencarikan alternatif produk lain dengan persetujuan Anda. Kami percaya, hanya dengan cara inilah kami tetap bisa menjaga harga terbaik bagi pelanggan kami.</li>\r\n<li>Kami senantiasa berusaha agar biaya kirim seefisien mungkin. Untuk pesanan kombinasi produk besar dan kecil, kami usahakan menjadi 1 (satu) paket.</li>\r\n<li>Bila Anda melakukan transfer uang dari bank yang berbeda, biasanya ada selisih waktu sebelum dana Anda tersebut akhirnya aktif di rekening bank kami.</li>\r\n<li>Kami senantiasa berusaha memberikan harga terbaik, namun jika ditemukan adanya harga tidak wajar untuk sebuah produk karena kesalahan penulisan ataupun mata uang, maka kami berhak untuk membatalkan pesanan Anda. Kami sangat menghargai jika Anda menemukan kesalahan harga dan memberitahukannya pada kami, sehingga dapat dikoreksi secepatnya.\r\n<p><img src=\"../image/brokolo.PNG\" alt=\"\" width=\"318\" height=\"98\" /><img src=\"../images/banner4.jpg\" alt=\"\" width=\"264\" height=\"97\" /></p>\r\n</li>\r\n</ol>','',1,'undefined',''),(75,'2015-02-24','email-faktur','FAKTUR PEMESANAN BARANG','<h1>FAKTUR PEMESANAN BARANG</h1> <p>&#160;</p> <p>Dear Mr /Mrs {$nama_customer}, <br /> Terima kasih atas kepercayaannya untuk berbelanja di <a href=\"javascript:void(0);/*1417749388075*/\">www.hydrozoneponic.com</a>. <br /> Dibawah ini adalah Detail Order Anda dan nominal yang harus ditransfer dalam tempo 3 x 24 jam. <br /> Harap Pastikan detail barang dibawah ini memang sesuai dengan pesanan anda. <br /> Jika ada yang tidak sesuai segera hubungi admin kami di website.</p> <p>&#160;</p> <table cellspacing=\"1\" cellpadding=\"1\">     <tbody>         <tr>             <td>Nomor Order</td>             <td>:</td>             <td>{$no_faktur}</td>         </tr>         <tr>             <td>Tanggal</td>             <td>:</td>             <td>{$tanggal_trans}</td>         </tr>         <tr>             <td>Nominal yang harus ditransfer</td>             <td>:</td>             <td>Rp. {$total_trans}</td>         </tr>     </tbody> </table> <p>&#160;</p> <p>Catatan :</p> <ol>     <li>Mohon tidak melakukan pembulatan pada saat men-transfer untuk memudahkan kami melakukan pengecekan.</li>     <li>Setelah  transfer, segera klik menu Konfirmasi Bayar pada link berikut <a href=\"http://www.hydrozoneponic.com/confirm.php?nofak={$no_faktur}\">http://www.hydrozoneponic.com/confirm.php?nofak={$no_faktur}</a> ,  agar kami dapat segera melakukan pengecekan dan mem-proses Order Anda.</li>     <li>PENTING:  Ada kemungkinan barang yang Anda pesan tidak semuanya lengkap, sehingga  stok bisa sewaktu-waktu sudah habis ketika memproses orderan Anda ini.  Untuk itu kami akan mengirimkan Email dengan subjek: Kelengkapan Data  Order Anda, dalam rentang waktu 3 hari kedepan.</li> </ol> <p>&#160;</p> <p>{$tabel_detail_trans}</p> <p>&#160;Transfer Ke:</p> <p>&#160;Bank BCA</p><p>No Rek :</p><p>A/N : </p> <p>Terima kasih dan kami tunggu Order Anda selanjutnya :) <br /> Salam, <br /> <a href=\"javascript:void(0);/*1417749388075*/\">hydrozoneponic</a></p>','',1,'undefined','');
/*!40000 ALTER TABLE `tb_pages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_setting`
--

DROP TABLE IF EXISTS `tb_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_setting` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `nama` varchar(120) NOT NULL,
  `under` varchar(8) NOT NULL,
  `password` varchar(20) NOT NULL,
  `alamat` varchar(120) NOT NULL,
  `email` varchar(120) NOT NULL,
  `kota` varchar(120) NOT NULL,
  `telpon` varchar(20) NOT NULL,
  `fax` varchar(20) NOT NULL,
  `nomor` int(5) NOT NULL,
  `format` varchar(120) NOT NULL,
  `digit` int(2) NOT NULL,
  `facebook` varchar(255) NOT NULL,
  `twitter` varchar(50) NOT NULL,
  `pengumuman` text NOT NULL,
  `quotes` text NOT NULL,
  `favico` varchar(120) NOT NULL,
  `logo` varchar(120) NOT NULL,
  `thumb_width` float(10,2) NOT NULL,
  `thumb_height` float(10,2) NOT NULL,
  `thumb_column` float(10,2) NOT NULL,
  `thumb_total` float(10,2) NOT NULL,
  `thumb_margin` float(10,2) NOT NULL,
  `maintenance` varchar(30) NOT NULL,
  `metakey` varchar(250) NOT NULL,
  `metadesc` varchar(250) NOT NULL,
  `metatitle` varchar(250) NOT NULL,
  `setadd` int(1) NOT NULL,
  `path_user` varchar(50) NOT NULL,
  `google_analytics` text,
  `shippingfee` int(11) NOT NULL,
  `contact` text NOT NULL,
  `allsettings` longtext NOT NULL,
  `saldo` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_setting`
--

LOCK TABLES `tb_setting` WRITE;
/*!40000 ALTER TABLE `tb_setting` DISABLE KEYS */;
INSERT INTO `tb_setting` (`id`, `nama`, `under`, `password`, `alamat`, `email`, `kota`, `telpon`, `fax`, `nomor`, `format`, `digit`, `facebook`, `twitter`, `pengumuman`, `quotes`, `favico`, `logo`, `thumb_width`, `thumb_height`, `thumb_column`, `thumb_total`, `thumb_margin`, `maintenance`, `metakey`, `metadesc`, `metatitle`, `setadd`, `path_user`, `google_analytics`, `shippingfee`, `contact`, `allsettings`, `saldo`) VALUES (1,'CHINHUAT','online','1234','Jl. Sejati/Pukat II, No. 51A','ozonhydroponics@gmail.com','Medan','+62617352575','',191,'undefined',0,'http://www.facebook.com/facebook','http://www.twitter.com/twitter','Welcome to our website ...','','[baseurlroot]/images/logo-chinhuat.jpg','[baseurlroot]/images/logo-chinhuat.jpg',235.00,250.00,4.00,20.00,10.00,'online','peralatan-peralatan hidroponik, aditif/suplemen, peralatan berkebun dan alat pencahayaan untuk tanaman','peralatan-peralatan hidroponik, aditif/suplemen, peralatan berkebun dan alat pencahayaan untuk tanaman','Chinhuat App',1,'','',0,'','{\"id\":\"1\",\"nama\":\"CHINHUAT\",\"under\":\"online\",\"password\":\"1234\",\"alamat\":\"Jl. Sejati\\/Pukat II, No. 51A\",\"email\":\"ozonhydroponics@gmail.com\",\"kota\":\"Medan\",\"telpon\":\"+62617352575\",\"fax\":\"\",\"nomor\":\"191\",\"format\":\"undefined\",\"digit\":\"0\",\"facebook\":\"http:\\/\\/www.facebook.com\\/facebook\",\"twitter\":\"http:\\/\\/www.twitter.com\\/twitter\",\"pengumuman\":\"Welcome to our website ...\",\"quotes\":\"\",\"favico\":\"[baseurlroot]\\/images\\/logo-chinhuat.jpg\",\"logo\":\"[baseurlroot]\\/images\\/logo-chinhuat.jpg\",\"thumb_width\":\"235.00\",\"thumb_height\":\"250.00\",\"thumb_column\":\"4.00\",\"thumb_total\":\"20.00\",\"thumb_margin\":\"10.00\",\"maintenance\":\"online\",\"metakey\":\"peralatan-peralatan hidroponik, aditif\\/suplemen, peralatan berkebun dan alat pencahayaan untuk tanaman\",\"metadesc\":\"peralatan-peralatan hidroponik, aditif\\/suplemen, peralatan berkebun dan alat pencahayaan untuk tanaman\",\"metatitle\":\"Chinhuat App\",\"setadd\":\"1\",\"path_user\":null,\"google_analytics\":\"\",\"shippingfee\":\"0\",\"contact\":\"\",\"allsettings\":\"\",\"image_product_width\":\"250\",\"image_product_height\":\"150\",\"image_banner_width\":\"1135\",\"image_banner_height\":\"400\",\"script_head\":\"\",\"script_body\":\"\"}',2500000);
/*!40000 ALTER TABLE `tb_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_transaksi`
--

DROP TABLE IF EXISTS `tb_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_transaksi` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `tanggal` date NOT NULL,
  `penjual` varchar(80) NOT NULL,
  `pembeli` varchar(80) NOT NULL,
  `jumlah` int(16) NOT NULL,
  `keterangan` text NOT NULL,
  `nama` varchar(120) NOT NULL,
  `status` int(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_transaksi`
--

LOCK TABLES `tb_transaksi` WRITE;
/*!40000 ALTER TABLE `tb_transaksi` DISABLE KEYS */;
INSERT INTO `tb_transaksi` (`id`, `tanggal`, `penjual`, `pembeli`, `jumlah`, `keterangan`, `nama`, `status`) VALUES (1,'2011-06-24','andy','Benny',20000000,'Hello again','Penjualan Bambu bakar',1),(2,'2011-06-24','andy','Nama Pembeli',22,'sdfdf','Nama Transaksi',0),(3,'2011-06-24','andy','benny',2,'dfdf','Nama Transaksi',0),(4,'2011-06-24','andy','benny',3,'','Nama Transaksi',0),(5,'2011-06-24','andy','benny',2,'sdfsdfsdf','asdfasdfasdfasdfsdf',0),(6,'2011-06-24','andy','Nama Pembeli',3,'','sdfdsfsdf',0),(7,'0000-00-00','','',0,'adsf adf sdf adsf asdf f ','Andy',0),(8,'2011-06-24','andy','benny',20000000,'ASDF lsdds ds fd f','Transaksi Penjualan Laptop',1),(9,'2011-06-24','benny','Andy',15000,'APa saja deh','Penjualan Makanan Kaleng',0);
/*!40000 ALTER TABLE `tb_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tb_user`
--

DROP TABLE IF EXISTS `tb_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tb_user` (
  `id` int(5) NOT NULL AUTO_INCREMENT,
  `username` varchar(100) NOT NULL,
  `email` varchar(120) NOT NULL,
  `tgllogin` date NOT NULL,
  `grupuser` varchar(25) NOT NULL,
  `nama` varchar(120) NOT NULL,
  `ym` varchar(120) NOT NULL,
  `password` varchar(120) NOT NULL,
  `alamat` varchar(180) NOT NULL,
  `telp` varchar(120) NOT NULL,
  `hp` varchar(25) NOT NULL,
  `kecamatan` int(5) NOT NULL,
  `kelurahan` int(5) NOT NULL,
  `kodepos` varchar(15) NOT NULL,
  `tempatlahir` varchar(120) NOT NULL,
  `tgllahir` varchar(12) NOT NULL,
  `sex` varchar(8) NOT NULL,
  `ktp` varchar(120) NOT NULL,
  `tgldaftar` date NOT NULL,
  `tglaktivasi` date NOT NULL,
  `tglvalidasi` date NOT NULL,
  `verifikasi` varchar(120) NOT NULL,
  `status` int(1) NOT NULL,
  `validasi` int(1) NOT NULL,
  `launch_time` varchar(120) NOT NULL,
  `sessid` varchar(120) NOT NULL,
  `profile` int(1) NOT NULL,
  `aktivasi` int(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `email` (`email`),
  KEY `nama` (`nama`),
  KEY `email_2` (`email`),
  KEY `email_3` (`email`),
  KEY `nama_2` (`nama`),
  KEY `email_4` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=latin1;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tb_user`
--

LOCK TABLES `tb_user` WRITE;
/*!40000 ALTER TABLE `tb_user` DISABLE KEYS */;
INSERT INTO `tb_user` (`id`, `username`, `email`, `tgllogin`, `grupuser`, `nama`, `ym`, `password`, `alamat`, `telp`, `hp`, `kecamatan`, `kelurahan`, `kodepos`, `tempatlahir`, `tgllahir`, `sex`, `ktp`, `tgldaftar`, `tglaktivasi`, `tglvalidasi`, `verifikasi`, `status`, `validasi`, `launch_time`, `sessid`, `profile`, `aktivasi`) VALUES (10,'admin','admin','2014-03-05','USERS','Administrator','--','123456','--','--','',0,0,'','','','M','','0000-00-00','0000-00-00','0000-00-00','',0,0,'0','lfop77qs9pm33f2l6193dmjjd4',0,0),(11,'user','user','2014-02-21','USERS','user','','1234','','1234','',0,0,'','','','','','0000-00-00','0000-00-00','0000-00-00','',0,0,'0','',0,1),(12,'developer1','developer1','2014-02-28','developer','Ali Bangun Gea','--','abcd1234','--','08566020716','',0,0,'','','','F','','0000-00-00','0000-00-00','0000-00-00','',0,0,'1425443874','q74jqiu33ob4ovqrb1cr5lnim1',0,0),(13,'developer2','developer2','2014-02-25','MIS','developer2','--','1234','--','061','',0,0,'','','','M','','0000-00-00','0000-00-00','0000-00-00','',0,0,'0','',0,0),(14,'developer3','developer3','0000-00-00','MIS','developer3','-','1234','Jl. TOL','-','',0,0,'','','','F','','0000-00-00','0000-00-00','0000-00-00','',0,0,'1366199098','9cf85c17c533a3755ed3e62e44492dd6',0,0);
/*!40000 ALTER TABLE `tb_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'izywebho_chinhuat'
--

--
-- Dumping routines for database 'izywebho_chinhuat'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2015-12-01 23:14:16
