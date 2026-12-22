# Tugas Besar Sistem Basis Data — Teras Nyemil

**Syauqi Nuzul Abdi (202512042)** · Teknik Informatika STITEK Bontang
Dosen: Ir. Abadi Nugroho, S.Kom., M.Kom.

Perancangan dan implementasi basis data penjualan dan pembelian usaha camilan rumahan **Teras Nyemil**, Bontang.

## Kelengkapan Profil Usaha (Ralat Laporan BAB I, Subbab 1.2)

Pada laporan yang telah dikumpulkan, beberapa isian di tabel **1.2 Profil Usaha** masih bertanda `[isi]`.
Berikut data lengkapnya berdasarkan konfirmasi dengan pemilik usaha:

| Keterangan                | Isi                                                                                                                                              |
| ------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------ |
| Nama usaha                | Teras Nyemil (merek produk Pawon Sari)                                                                                                           |
| Pemilik / pengelola       | Sari Mujiati                                                                                                                                     |
| Alamat                    | Tanjung Limau, Jl. M.H. Thamrin, Gang Terompet 3, RT 24, No. 20, Kel. Bontang Baru, Kec. Bontang Utara, Bontang                                  |
| Berdiri sejak             | 2025 – sekarang                                                                                                                                  |
| Jam operasional           | 10.00 – 17.00 WITA                                                                                                                               |
| Jumlah karyawan           | Tidak ada (dikelola sendiri oleh pemilik)                                                                                                        |
| Produk dan jasa           | Peyek Seroja (kacang tanah, ebi), Bolen (pisang coklat, pisang coklat keju, coklat, mix), camilan kemasan eceran, minuman Pop Ice, layanan antar |
| Pemesanan dan pembayaran  | PO melalui status/chat WhatsApp atau beli langsung di teras; tunai atau transfer BRI                                                             |
| Tempat belanja (supplier) | Toko Cakrawala, Bahan Kue 77, Sentra Jaya, Toko Simpang Emas                                                                                     |

## Struktur Folder

```
tubes-sbd-teras-nyemil/
├── README.md
├── DB_SBD_202512042_SYAUQI_NUZUL_ABDI.sql   # backup database (mysqldump)
├── sql/
│   ├── 01_ddl.sql                           # CREATE DATABASE & CREATE TABLE
│   ├── 02_dml.sql                           # INSERT, SELECT, UPDATE, DELETE
│   └── 03_join.sql                          # query JOIN
├── docs/
│   ├── TUBES_SBD_202512042_SYAUQI_NUZUL_ABDI.pdf
│   ├── TUBES_SBD_202512042_SYAUQI_NUZUL_ABDI.docx
│   ├── Normalisasi_Teras_Nyemil.xlsx        # UNF – 3NF
│   ├── erd_crows_foot.png
│   ├── skema_relasional.png
│   ├── dbdiagram.txt
│   └── hasil_query_join.txt
└── dokumentasi/
    ├── foto/                                # foto usaha & produk
    ├── struk/                               # struk belanja asli
    ├── chat_wa/                             # chat pesanan (nama disamarkan)
    ├── foto pemilik/                        # foto bersama pemilik teras nyemil
    └── Catatan_Penjualan_Teras_Nyemil.pdf
```

## Cara Menjalankan

```
mysql -u root -p < DB_SBD_202512042_SYAUQI_NUZUL_ABDI.sql
```
