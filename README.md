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

## Penjelasan (kerangka untuk diisi sendiri)

- Perbedaan `var`, `final`, dan `const`: lihat [baris 130–134](bin/kasir.dart#L130) dan [baris 155–158](bin/kasir.dart#L155). **TODO: tulis ulang dengan kata-kata sendiri, 100-200 kata.**
- Null safety pada masukan `stdin.readLineSync() ?? ''`: lihat [baris 20](bin/kasir.dart#L20). **TODO: tulis ulang dengan kata-kata sendiri, 100-200 kata.**
- Validasi angka dengan `int.tryParse`: lihat [baris 57–60](bin/kasir.dart#L57). **TODO: tulis ulang dengan kata-kata sendiri, 100-200 kata.**
- Hasil nullable `katalog[kode]` dan null check sebelum dipakai: lihat [baris 51–55](bin/kasir.dart#L51). **TODO: tulis ulang dengan kata-kata sendiri, 100-200 kata.**

## Pernyataan penggunaan AI

Kode program dan kerangka README ini dibuat dengan bantuan AI coding agent. **TODO: tambahkan apa yang saya pelajari dan pengalaman saya sendiri setelah memahami serta mencoba program.**

## Hasil analisis

Perintah: `dart analyze`

```text
Analyzing pertemuan-02...
No issues found!
```
