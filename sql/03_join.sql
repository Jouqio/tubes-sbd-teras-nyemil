-- Tugas Besar Sistem Basis Data - STITEK Bontang
-- Studi Kasus : Teras Nyemil (Bontang)
-- Nama : Syauqi Nuzul Abdi | NIM : 202512042
-- File 03 : Query Relasional (JOIN)

USE db_teras_nyemil;

-- JOIN 1 : Struk pesanan lengkap (pelanggan + penjualan + detail_penjualan + produk)
SELECT pj.no_penjualan, pj.tanggal, pl.nama_pelanggan, pj.cara_pesan,
       pr.nama_produk, dp.jumlah, dp.harga_satuan,
       (dp.jumlah * dp.harga_satuan) AS subtotal
FROM penjualan pj
INNER JOIN pelanggan pl ON pj.id_pelanggan = pl.id_pelanggan
INNER JOIN detail_penjualan dp ON pj.no_penjualan = dp.no_penjualan
INNER JOIN produk pr ON dp.kode_produk = pr.kode_produk
WHERE pj.no_penjualan = 'TN-004';

-- JOIN 2 : Rekap belanja per supplier (LEFT JOIN, supplier tanpa transaksi tetap tampil)
SELECT s.nama_supplier,
       COUNT(DISTINCT pb.no_pembelian) AS jumlah_nota,
       IFNULL(SUM(dpb.jumlah * dpb.harga_satuan), 0) AS total_belanja
FROM supplier s
LEFT JOIN pembelian pb ON s.id_supplier = pb.id_supplier
LEFT JOIN detail_pembelian dpb ON pb.no_pembelian = dpb.no_pembelian
GROUP BY s.id_supplier, s.nama_supplier
ORDER BY total_belanja DESC;

-- JOIN 3 : Produk terlaris (LEFT JOIN, produk yang belum terjual tetap tampil)
SELECT pr.nama_produk,
       IFNULL(SUM(dp.jumlah), 0) AS total_terjual,
       IFNULL(SUM(dp.jumlah * dp.harga_satuan), 0) AS total_pendapatan
FROM produk pr
LEFT JOIN detail_penjualan dp ON pr.kode_produk = dp.kode_produk
GROUP BY pr.kode_produk, pr.nama_produk
ORDER BY total_pendapatan DESC;

-- JOIN 4 : Total bayar per pesanan termasuk ongkir
SELECT pj.no_penjualan, pj.tanggal, pl.nama_pelanggan, pj.cara_pesan,
       SUM(dp.jumlah * dp.harga_satuan) AS total_produk,
       pj.ongkir,
       SUM(dp.jumlah * dp.harga_satuan) + pj.ongkir AS total_bayar,
       pj.metode_bayar
FROM penjualan pj
INNER JOIN pelanggan pl ON pj.id_pelanggan = pl.id_pelanggan
INNER JOIN detail_penjualan dp ON pj.no_penjualan = dp.no_penjualan
GROUP BY pj.no_penjualan, pj.tanggal, pl.nama_pelanggan, pj.cara_pesan, pj.ongkir, pj.metode_bayar
ORDER BY pj.no_penjualan;

-- JOIN 5 : Produk eceran beserta barang grosir asalnya dan riwayat harga beli
SELECT pr.nama_produk, pr.harga_jual, b.nama_barang AS barang_grosir,
       b.satuan AS satuan_beli, pb.tanggal AS tanggal_beli, s.nama_supplier,
       dpb.harga_satuan AS harga_beli
FROM produk pr
INNER JOIN barang b ON pr.kode_barang = b.kode_barang
INNER JOIN detail_pembelian dpb ON b.kode_barang = dpb.kode_barang
INNER JOIN pembelian pb ON dpb.no_pembelian = pb.no_pembelian
INNER JOIN supplier s ON pb.id_supplier = s.id_supplier
ORDER BY pr.nama_produk, pb.tanggal;
