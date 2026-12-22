-- Tugas Besar Sistem Basis Data - STITEK Bontang
-- Studi Kasus : Teras Nyemil (Bontang)
-- Nama : Syauqi Nuzul Abdi | NIM : 202512042
-- File 02 : DML (Data Manipulation Language)

USE db_teras_nyemil;

-- INSERT data pelanggan (sumber: lembar catatan penjualan & chat WA)
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan) VALUES
  ('PL01', 'Kak Isal (Rsud)'),
  ('PL02', 'Ustadzah Ulfah'),
  ('PL03', 'Teteh Ani Liyana'),
  ('PL04', 'Maknya Wildan 6A'),
  ('PL05', 'Ummiknya Inaya'),
  ('PL06', 'Mba Dwi Rsud'),
  ('PL07', 'Azkiya'),
  ('PL08', 'Ibunya Shihan'),
  ('PL09', 'Rian Marini Rsud'),
  ('PL10', 'Zaki'),
  ('PL11', 'Uwais'),
  ('PL12', 'Syauqi'),
  ('PL13', 'Rumy');

-- INSERT data supplier (sumber: kop struk belanja)
INSERT INTO supplier (id_supplier, nama_supplier, jenis_usaha, alamat, telepon) VALUES
  ('SP01', 'Toko Cakrawala', 'Retail & Grosir', 'Jl. Ir. Juanda Psr. Rawa Indah, Bontang', '081346416660'),
  ('SP02', 'Bahan Kue 77', 'Toko Bahan Kue', 'Jl. Ir. H. Juanda, Bontang', NULL),
  ('SP03', 'Sentra Jaya', 'Toko Plastik & Kemasan', 'Jl. H.M. Ardans Pisangan, Bontang', '081347051518'),
  ('SP04', 'Toko Simpang Emas', 'Toko Kelontong', NULL, NULL);

-- INSERT data barang (sumber: rincian struk belanja)
INSERT INTO barang (kode_barang, nama_barang, kategori, satuan) VALUES
  ('BR001', 'Crispy SS 28G', 'Camilan', 'Pak'),
  ('BR002', 'Hollow Stik 28G', 'Camilan', 'Pak'),
  ('BR003', 'Chupa Chups 270G', 'Camilan', 'Toples'),
  ('BR004', 'Chocolatos Drink', 'Minuman', 'Renteng'),
  ('BR005', 'Mie Gelas Pedas', 'Mie & Bumbu', 'Renteng'),
  ('BR006', 'Choki Choki isi 20', 'Camilan', 'Kotak'),
  ('BR007', 'Gorio/GoPotato/Cookies', 'Camilan', 'Pak'),
  ('BR008', 'Beng Beng Maxx 384G', 'Camilan', 'Kotak'),
  ('BR009', 'Marimas/Chocorio', 'Minuman', 'Renteng'),
  ('BR010', 'Roma Wafello', 'Camilan', 'Pcs'),
  ('BR011', 'So Yumie', 'Camilan', 'Renteng'),
  ('BR012', 'Jetz 18G', 'Camilan', 'Renteng'),
  ('BR013', 'Mi Goreng Jumbo', 'Mie & Bumbu', 'Renteng'),
  ('BR014', 'Pop Ice Semua Rasa', 'Minuman', 'Renteng'),
  ('BR015', 'Chocolatos Keju isi 24', 'Camilan', 'Kotak'),
  ('BR016', 'Indocafe Maxtea 150', 'Minuman', 'Renteng'),
  ('BR017', 'Pilus', 'Camilan', 'Pak'),
  ('BR018', 'Garuda Rosta 11 Bawang', 'Camilan', 'Renteng'),
  ('BR019', 'Taro 17G BBQ', 'Camilan', 'Renteng'),
  ('BR020', 'Royal Palmia', 'Bahan Kue', 'Pcs'),
  ('BR021', 'Palmia Sachet', 'Bahan Kue', 'Sachet'),
  ('BR022', 'Tepung Cakra Kembar Ekonomis', 'Bahan Kue', 'Pcs'),
  ('BR023', 'Enak Pouch 260GR', 'Bahan Kue', 'Pouch'),
  ('BR024', 'Masako Rasa Sapi', 'Mie & Bumbu', 'Renteng'),
  ('BR025', 'Sosis So Nice Aja', 'Camilan', 'Toples'),
  ('BR026', 'Tepung Beras Rosebrand 500G', 'Bahan Kue', 'Bungkus'),
  ('BR027', 'Lazery 500G Bulat', 'Camilan', 'Toples'),
  ('BR028', 'Chiki Ball Coklat 16G', 'Camilan', 'Renteng'),
  ('BR029', 'Garuda Crunchy Bee 18G', 'Camilan', 'Renteng'),
  ('BR030', 'Ketagi 20G', 'Camilan', 'Pak'),
  ('BR031', 'Qtela 20 BBQ', 'Camilan', 'Renteng'),
  ('BR032', 'Superstar 300G+25G', 'Camilan', 'Kotak'),
  ('BR033', 'Chocolatos V isi 24', 'Camilan', 'Kotak'),
  ('BR034', 'Nice 360G', 'Camilan', 'Pak'),
  ('BR035', 'FF BKM Pouch 535GR', 'Camilan', 'Pouch'),
  ('BR036', 'Milo 22G', 'Minuman', 'Renteng'),
  ('BR037', 'Milkita Bubble isi 30', 'Camilan', 'Pak'),
  ('BR038', 'Dilan Sandwich', 'Camilan', 'Pak'),
  ('BR039', 'Gery Malkist All Flavour', 'Camilan', 'Renteng'),
  ('BR040', 'Hello Panda 10 Stroberi', 'Camilan', 'Pak'),
  ('BR041', 'Krisbee French Fries', 'Camilan', 'Renteng'),
  ('BR042', 'Makroni/Seblak Bulan Sabit', 'Camilan', 'Pak'),
  ('BR043', 'Soba Mie 15G', 'Mie & Bumbu', 'Renteng'),
  ('BR044', 'Charm Night Wing 29cm', 'Lainnya', 'Bungkus'),
  ('BR045', 'Choco Bol 20x7G', 'Camilan', 'Kotak'),
  ('BR046', 'Twistko 9G', 'Camilan', 'Renteng'),
  ('BR047', 'Chupa Chups 9G isi 30', 'Camilan', 'Toples'),
  ('BR048', 'Boribori Keju 8.6G', 'Camilan', 'Renteng'),
  ('BR049', 'Mola Kuaci Kupas 10G', 'Camilan', 'Renteng'),
  ('BR050', 'Beng-Beng Drink', 'Minuman', 'Renteng'),
  ('BR051', 'Cup Star 16oz isi 50', 'Kemasan', 'Pak'),
  ('BR052', 'Lid Cup 16oz', 'Kemasan', 'Pak'),
  ('BR053', 'Chocolatos Dark isi 24', 'Camilan', 'Kotak'),
  ('BR054', 'Fruta Gummybird', 'Camilan', 'Kotak'),
  ('BR055', 'Beng-Beng 400G', 'Camilan', 'Kotak'),
  ('BR056', 'Simas Royal 200G', 'Bahan Kue', 'Pcs'),
  ('BR057', 'Tepung Ketan Rosebrand 500G', 'Bahan Kue', 'Bungkus'),
  ('BR058', 'Besaku Bawang P 1000', 'Camilan', 'Pouch'),
  ('BR059', 'Ovaltine 22G', 'Minuman', 'Renteng'),
  ('BR060', 'Simas Palmia 200G', 'Bahan Kue', 'Bungkus'),
  ('BR061', 'Tepung Cakra Kembar Premium 1KG', 'Bahan Kue', 'Bungkus'),
  ('BR062', 'Tepung Segitiga Biru 1KG', 'Bahan Kue', 'Bungkus');

-- INSERT data produk yang dijual
INSERT INTO produk (kode_produk, nama_produk, kategori, satuan, harga_jual, kode_barang) VALUES
  ('PR01', 'Peyek Seroja Kacang Tanah', 'Peyek (buatan sendiri)', 'Bungkus', 35000, NULL),
  ('PR02', 'Bolen Pisang Coklat', 'Bolen (buatan sendiri)', 'Box', 45000, NULL),
  ('PR03', 'Bolen Pisang Coklat Keju', 'Bolen (buatan sendiri)', 'Box', 50000, NULL),
  ('PR04', 'Bolen Mix isi 3 Box', 'Bolen (buatan sendiri)', 'Paket', 145000, NULL),
  ('PR05', 'Bolen Coklat', 'Bolen (buatan sendiri)', 'Box', 45000, NULL),
  ('PR06', 'Pop Ice Rasa Mangga', 'Minuman', 'Cup', 5000, 'BR014'),
  ('PR07', 'Pop Ice Rasa Coklat', 'Minuman', 'Cup', 5000, 'BR014'),
  ('PR08', 'Pilus', 'Camilan Eceran', 'Bungkus', 1000, 'BR017'),
  ('PR09', 'Wafello', 'Camilan Eceran', 'Bungkus', 1000, 'BR010'),
  ('PR10', 'Hollow Stik', 'Camilan Eceran', 'Bungkus', 2500, 'BR002'),
  ('PR11', 'Beng-Beng', 'Camilan Eceran', 'Bungkus', 2500, NULL);

-- INSERT data penjualan
INSERT INTO penjualan (no_penjualan, tanggal, id_pelanggan, cara_pesan, status_bayar, metode_bayar, ongkir, keterangan) VALUES
  ('TN-001', '2026-09-09', 'PL01', 'WA', 'Lunas', 'Transfer BRI', 0, NULL),
  ('TN-002', '2026-09-16', 'PL02', 'WA', 'Lunas', 'Transfer BRI', 0, NULL),
  ('TN-003', '2026-10-20', 'PL03', 'WA', 'Lunas', 'Transfer BRI', 0, 'Diantar 22-10-2026'),
  ('TN-004', '2026-11-17', 'PL04', 'WA', 'Lunas', NULL, 5000, 'Diantar ke rumah, isi 10 pcs per box'),
  ('TN-005', '2026-11-17', 'PL05', 'WA', 'Lunas', 'Transfer BRI', 0, 'Paket 3 box bolen isi mix'),
  ('TN-006', '2026-11-18', 'PL06', 'WA', 'Lunas', NULL, 0, 'PO, diantar ke RS 20-11-2026'),
  ('TN-007', '2026-12-12', 'PL07', 'Langsung', 'Lunas', 'Tunai', 0, NULL),
  ('TN-008', '2026-12-13', 'PL08', 'WA', 'Lunas', 'Transfer BRI', 0, NULL),
  ('TN-009', '2026-12-15', 'PL09', 'WA', 'Lunas', NULL, 5000, NULL),
  ('TN-010', '2026-12-18', 'PL10', 'Langsung', 'Lunas', 'Tunai', 0, NULL),
  ('TN-011', '2026-12-20', 'PL11', 'Langsung', 'Lunas', 'Tunai', 0, NULL),
  ('TN-012', '2026-12-20', 'PL12', 'Langsung', 'Lunas', 'Tunai', 0, NULL),
  ('TN-013', '2026-12-20', 'PL13', 'Langsung', 'Lunas', 'Tunai', 0, NULL);

-- INSERT data detail_penjualan
INSERT INTO detail_penjualan (no_penjualan, kode_produk, jumlah, harga_satuan) VALUES
  ('TN-001', 'PR01', 2, 17500),
  ('TN-002', 'PR02', 1, 45000),
  ('TN-003', 'PR01', 2, 35000),
  ('TN-004', 'PR02', 1, 45000),
  ('TN-004', 'PR03', 2, 50000),
  ('TN-005', 'PR04', 1, 145000),
  ('TN-006', 'PR01', 3, 35000),
  ('TN-007', 'PR06', 1, 5000),
  ('TN-008', 'PR05', 1, 45000),
  ('TN-009', 'PR05', 1, 45000),
  ('TN-010', 'PR07', 1, 5000),
  ('TN-010', 'PR08', 1, 1000),
  ('TN-010', 'PR09', 1, 1000),
  ('TN-011', 'PR10', 2, 2500),
  ('TN-012', 'PR06', 1, 5000),
  ('TN-013', 'PR06', 1, 5000),
  ('TN-013', 'PR11', 1, 2500);

-- INSERT data pembelian (struk belanja)
INSERT INTO pembelian (no_pembelian, no_nota_supplier, tanggal, id_supplier, uang_bayar) VALUES
  ('PB-001', '999172', '2026-10-29 08:51:00', 'SP01', 331500),
  ('PB-002', '142246/K3K/UTM/1126', '2026-11-12 11:05:28', 'SP02', 91500),
  ('PB-003', '1006973', '2026-11-16 08:10:00', 'SP01', 90500),
  ('PB-004', '1010206', '2026-11-23 07:13:00', 'SP01', 265000),
  ('PB-005', '1013128', '2026-11-30 07:40:00', 'SP01', 307500),
  ('PB-006', '7878/JL/UTM/1226', '2026-12-05 09:47:53', 'SP03', 36000),
  ('PB-007', '1020715', '2026-12-16 07:25:00', 'SP01', 237000),
  ('PB-008', '1021169', '2026-12-17 06:58:00', 'SP01', 100500);

-- INSERT data detail_pembelian
INSERT INTO detail_pembelian (no_pembelian, kode_barang, jumlah, harga_satuan) VALUES
  ('PB-001', 'BR001', 1, 20000),
  ('PB-001', 'BR002', 1, 20000),
  ('PB-001', 'BR003', 1, 25000),
  ('PB-001', 'BR004', 1, 21000),
  ('PB-001', 'BR005', 2, 9000),
  ('PB-001', 'BR006', 1, 18000),
  ('PB-001', 'BR007', 1, 10000),
  ('PB-001', 'BR008', 1, 43000),
  ('PB-001', 'BR009', 2, 3500),
  ('PB-001', 'BR010', 1, 9000),
  ('PB-001', 'BR011', 1, 9000),
  ('PB-001', 'BR012', 1, 17500),
  ('PB-001', 'BR013', 1, 10000),
  ('PB-001', 'BR014', 1, 12000),
  ('PB-001', 'BR015', 1, 21000),
  ('PB-001', 'BR016', 1, 25000),
  ('PB-001', 'BR017', 1, 9000),
  ('PB-001', 'BR018', 2, 9000),
  ('PB-001', 'BR019', 1, 19000),
  ('PB-002', 'BR020', 4, 10000),
  ('PB-002', 'BR021', 1, 8000),
  ('PB-002', 'BR022', 2, 14000),
  ('PB-002', 'BR023', 1, 9000),
  ('PB-002', 'BR024', 1, 5500),
  ('PB-003', 'BR025', 1, 20000),
  ('PB-003', 'BR003', 1, 25000),
  ('PB-003', 'BR026', 1, 10500),
  ('PB-003', 'BR027', 1, 35000),
  ('PB-004', 'BR028', 1, 17500),
  ('PB-004', 'BR029', 2, 18000),
  ('PB-004', 'BR030', 1, 21000),
  ('PB-004', 'BR031', 1, 19000),
  ('PB-004', 'BR032', 1, 22000),
  ('PB-004', 'BR033', 2, 21000),
  ('PB-004', 'BR034', 1, 7500),
  ('PB-004', 'BR035', 1, 20000),
  ('PB-004', 'BR036', 1, 19000),
  ('PB-004', 'BR018', 1, 9000),
  ('PB-004', 'BR017', 3, 9000),
  ('PB-004', 'BR037', 1, 25000),
  ('PB-005', 'BR038', 1, 18000),
  ('PB-005', 'BR039', 1, 9000),
  ('PB-005', 'BR040', 2, 9000),
  ('PB-005', 'BR041', 1, 9000),
  ('PB-005', 'BR042', 1, 20000),
  ('PB-005', 'BR043', 3, 10000),
  ('PB-005', 'BR044', 1, 18500),
  ('PB-005', 'BR045', 1, 17000),
  ('PB-005', 'BR046', 1, 10000),
  ('PB-005', 'BR014', 3, 12000),
  ('PB-005', 'BR047', 2, 24750),
  ('PB-005', 'BR048', 1, 9000),
  ('PB-005', 'BR049', 1, 16000),
  ('PB-005', 'BR016', 1, 25000),
  ('PB-005', 'BR050', 1, 22500),
  ('PB-006', 'BR051', 1, 28000),
  ('PB-006', 'BR052', 1, 8000),
  ('PB-007', 'BR053', 1, 21000),
  ('PB-007', 'BR054', 1, 17500),
  ('PB-007', 'BR055', 1, 38000),
  ('PB-007', 'BR032', 1, 22000),
  ('PB-007', 'BR017', 3, 9000),
  ('PB-007', 'BR056', 1, 9500),
  ('PB-007', 'BR057', 1, 23000),
  ('PB-007', 'BR018', 2, 9000),
  ('PB-007', 'BR036', 1, 19000),
  ('PB-007', 'BR058', 1, 23000),
  ('PB-007', 'BR059', 1, 19000),
  ('PB-008', 'BR060', 1, 7000),
  ('PB-008', 'BR056', 3, 9000),
  ('PB-008', 'BR026', 1, 11000),
  ('PB-008', 'BR061', 1, 17000),
  ('PB-008', 'BR062', 1, 16500),
  ('PB-008', 'BR043', 2, 10000);

-- Menampilkan seluruh isi tabel
SELECT * FROM pelanggan;
SELECT * FROM supplier;
SELECT * FROM barang;
SELECT * FROM produk;
SELECT * FROM penjualan;
SELECT * FROM detail_penjualan;
SELECT * FROM pembelian;
SELECT * FROM detail_pembelian;

-- Simulasi UPDATE: harga jual Pop Ice Rasa Mangga naik menjadi Rp6.000
SELECT * FROM produk WHERE kode_produk = 'PR06';
UPDATE produk SET harga_jual = 6000 WHERE kode_produk = 'PR06';
SELECT * FROM produk WHERE kode_produk = 'PR06';
-- dikembalikan ke harga asli agar data tetap sesuai kondisi riil
UPDATE produk SET harga_jual = 5000 WHERE kode_produk = 'PR06';

-- Simulasi DELETE: menambah pelanggan uji lalu menghapusnya
INSERT INTO pelanggan (id_pelanggan, nama_pelanggan) VALUES ('PL99', 'Pelanggan Uji Coba');
SELECT * FROM pelanggan WHERE id_pelanggan = 'PL99';
DELETE FROM pelanggan WHERE id_pelanggan = 'PL99';
SELECT * FROM pelanggan WHERE id_pelanggan = 'PL99';
