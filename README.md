# Tugas Rutin 2 — Aplikasi Console Kasir Sederhana

## Identitas

- Nama: **Jhon Gabriel Simarmata**
- NIM: **4243550020**
- Kelas: **PSIK 24C**
- Mata Kuliah: **Pemrograman Mobile 3KOM40215**
- Pertemuan: **2**

## Cara menjalankan

Pastikan Dart SDK 3.13 atau lebih baru tersedia, lalu jalankan:

```bash
dart run bin/kasir.dart
```

Masukkan kode dan jumlah dengan format `KODE x JUMLAH`, tanpa spasi juga boleh; pisahkan beberapa item dengan koma. Contoh: `P01x2, P03x1`. Kode tidak peka huruf besar/kecil.

## Tangkapan layar

Tambahkan tangkapan layar setelah menjalankan program:

![Skenario pesanan valid](screenshots/skenario-valid.png)

![Skenario kode salah](screenshots/skenario-kode-salah.png)

Keluaran teks asli skenario valid (`P01x1, P03x1`):

```text
========== TOKO OLEH-OLEH MEDAN ==========
Nama                       Qty         Harga      Subtotal
----------------------------------------------------------
Kopi Sidikalang 250 g        1      Rp45.000      Rp45.000
Teh Kayu Aro 100 g           1      Rp25.000      Rp25.000
----------------------------------------------------------
Total        : Rp70.000
Diskon       : Rp0
Jumlah bayar : Rp70.000
Kategori     : Kopi, Teh
==========================================
```

Keluaran teks asli skenario campuran dengan kode salah (`P04x1, P99x1, P01xabc, P03x0, rusak`):

```text
========== TOKO OLEH-OLEH MEDAN ==========
Nama                       Qty         Harga      Subtotal
----------------------------------------------------------
Gula Aren 500 g              1      Rp30.000      Rp30.000
----------------------------------------------------------
Total        : Rp30.000
Diskon       : Rp0
Jumlah bayar : Rp30.000
Kategori     : Pemanis

Item ditolak:
- "P99x1": kode produk "P99" tidak ditemukan.
- "P01xabc": jumlah harus berupa angka.
- "P03x0": jumlah harus lebih dari 0.
- "rusak": format tidak valid; gunakan kodexjumlah.
==========================================
```

## Penjelasan

var, final, dan const sama-sama menyimpan nilai, bedanya ada di kapan nilainya ditetapkan. var boleh diubah kapan saja. final hanya diisi sekali saat program berjalan, misalnya pesanan yang diketik pengguna di baris 20. const nilainya sudah pasti sejak kode ditulis. Di program ini saya lebih sering memakai final karena nilainya tidak berubah setelah diisi.

Null safety mencegah crash karena compiler memaksa saya menangani nilai yang bisa kosong. stdin.readLineSync() bertipe String?, jadi saya tambahkan ?? '' di baris 20. Jumlah pesanan diubah dengan int.tryParse di baris 57; kalau bukan angka hasilnya null, bukan error, sehingga item itu masuk daftar ditolak. Hasil katalog[kode] di baris 51 juga bisa null, jadi dicek dulu di baris 52 sebelum dipakai. Karena itu kode yang tidak ada, seperti P99, tidak membuat program berhenti.

## Pernyataan penggunaan AI

Saya menggunakan AI coding agent untuk membuat kerangka proyek, kode bin/kasir.dart, dan kerangka README. Setelah itu saya membaca kodenya, menjalankannya sendiri, dan mengambil tangkapan layar. Draf penjelasan juga dibuat dengan bantuan AI, kemudian saya baca, pahami, dan sesuaikan sendiri.

### Yang saya pelajari

- final dipakai sebagai pilihan utama, const untuk nilai yang sudah pasti sejak kode ditulis.
- int.tryParse lebih aman untuk input pengguna karena hasilnya null, bukan error.
- Hasil akses Map selalu nullable, jadi harus dicek dulu sebelum dipakai.
- where, map, dan fold berguna untuk memfilter dan menghitung data koleksi.
- dart format dan dart analyze dijalankan sebelum commit supaya kode rapi.

## Hasil analisis

Perintah: `dart analyze`

```text
Analyzing pertemuan-02...
No issues found!
```
