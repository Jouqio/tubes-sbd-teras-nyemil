-- Tugas Besar Sistem Basis Data - STITEK Bontang
-- Studi Kasus : Teras Nyemil (Bontang)
-- Nama : Syauqi Nuzul Abdi | NIM : 202512042
-- File 01 : DDL (Data Definition Language)

DROP DATABASE IF EXISTS db_teras_nyemil;
CREATE DATABASE db_teras_nyemil;
USE db_teras_nyemil;

-- 1. Tabel pelanggan
CREATE TABLE pelanggan (
  id_pelanggan   CHAR(4)      NOT NULL,
  nama_pelanggan VARCHAR(50)  NOT NULL,
  PRIMARY KEY (id_pelanggan)
);

-- 2. Tabel supplier (toko tempat belanja bahan & barang dagangan)
CREATE TABLE supplier (
  id_supplier    CHAR(4)      NOT NULL,
  nama_supplier  VARCHAR(50)  NOT NULL UNIQUE,
  jenis_usaha    VARCHAR(30),
  alamat         VARCHAR(100),
  telepon        VARCHAR(15),
  PRIMARY KEY (id_supplier)
);

-- 3. Tabel barang (barang yang dibeli dari supplier)
CREATE TABLE barang (
  kode_barang    CHAR(5)      NOT NULL,
  nama_barang    VARCHAR(60)  NOT NULL UNIQUE,
  kategori       VARCHAR(20)  NOT NULL,
  satuan         VARCHAR(15)  NOT NULL,
  PRIMARY KEY (kode_barang)
);

-- 4. Tabel produk (yang dijual Teras Nyemil)
CREATE TABLE produk (
  kode_produk    CHAR(4)       NOT NULL,
  nama_produk    VARCHAR(50)   NOT NULL UNIQUE,
  kategori       VARCHAR(30)   NOT NULL,
  satuan         VARCHAR(15)   NOT NULL,
  harga_jual     DECIMAL(10,2) NOT NULL,
  kode_barang    CHAR(5)       NULL,
  PRIMARY KEY (kode_produk),
  FOREIGN KEY (kode_barang) REFERENCES barang(kode_barang)
    ON UPDATE CASCADE ON DELETE SET NULL
);

-- 5. Tabel penjualan (header pesanan)
CREATE TABLE penjualan (
  no_penjualan   CHAR(6)       NOT NULL,
  tanggal        DATE          NOT NULL,
  id_pelanggan   CHAR(4)       NOT NULL,
  cara_pesan     ENUM('WA','Langsung') NOT NULL,
  status_bayar   ENUM('Lunas','Belum') NOT NULL DEFAULT 'Belum',
  metode_bayar   VARCHAR(20)   NULL,
  ongkir         DECIMAL(10,2) NOT NULL DEFAULT 0,
  keterangan     VARCHAR(100)  NULL,
  PRIMARY KEY (no_penjualan),
  FOREIGN KEY (id_pelanggan) REFERENCES pelanggan(id_pelanggan)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 6. Tabel detail_penjualan (tabel penghubung penjualan M:N produk)
CREATE TABLE detail_penjualan (
  no_penjualan   CHAR(6)       NOT NULL,
  kode_produk    CHAR(4)       NOT NULL,
  jumlah         INT           NOT NULL,
  harga_satuan   DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (no_penjualan, kode_produk),
  FOREIGN KEY (no_penjualan) REFERENCES penjualan(no_penjualan)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (kode_produk) REFERENCES produk(kode_produk)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 7. Tabel pembelian (header struk belanja)
CREATE TABLE pembelian (
  no_pembelian     CHAR(6)       NOT NULL,
  no_nota_supplier VARCHAR(30)   NOT NULL,
  tanggal          DATETIME      NOT NULL,
  id_supplier      CHAR(4)       NOT NULL,
  uang_bayar       DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (no_pembelian),
  UNIQUE (id_supplier, no_nota_supplier),
  FOREIGN KEY (id_supplier) REFERENCES supplier(id_supplier)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- 8. Tabel detail_pembelian (tabel penghubung pembelian M:N barang)
CREATE TABLE detail_pembelian (
  no_pembelian   CHAR(6)       NOT NULL,
  kode_barang    CHAR(5)       NOT NULL,
  jumlah         INT           NOT NULL,
  harga_satuan   DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (no_pembelian, kode_barang),
  FOREIGN KEY (no_pembelian) REFERENCES pembelian(no_pembelian)
    ON UPDATE CASCADE ON DELETE CASCADE,
  FOREIGN KEY (kode_barang) REFERENCES barang(kode_barang)
    ON UPDATE CASCADE ON DELETE RESTRICT
);

-- Menampilkan struktur setiap tabel
SHOW TABLES;
DESC pelanggan;
DESC supplier;
DESC barang;
DESC produk;
DESC penjualan;
DESC detail_penjualan;
DESC pembelian;
DESC detail_pembelian;
