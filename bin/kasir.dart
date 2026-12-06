/// Aplikasi kasir console untuk toko oleh-oleh di Medan.
import 'dart:io';

/// Data produk di katalog.
typedef Produk = ({String nama, String kategori, int harga});
typedef BarisPesanan = ({String kode, Produk produk, int jumlah});
typedef HasilParsing = ({List<BarisPesanan> diterima, List<String> ditolak});

final Map<String, Produk> katalog = {
  'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
  'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
  'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
  'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
  'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
};

void main() {
  tampilkanKatalog();
  stdout.write('\nMasukkan pesanan (contoh P01x2, P03x1): ');
  final input = stdin.readLineSync() ?? '';
  if (input.trim().isEmpty) {
    print('Pesanan kosong. Silakan jalankan kembali jika ingin berbelanja.');
    return;
  }

  final hasil = parsePesanan(input);
  for (final alasan in hasil.ditolak) {
    print('Ditolak: $alasan');
  }
  if (hasil.diterima.isEmpty) {
    print('Tidak ada pesanan valid.');
    return;
  }
}

/// Memisahkan pesanan valid dari item yang format atau datanya salah.
HasilParsing parsePesanan(String input) {
  final diterima = <BarisPesanan>[];
  final ditolak = <String>[];
  for (final item in input.split(',')) {
    final teks = item.trim();
    final bagian = teks.split(RegExp('[xX]'));
    if (bagian.length != 2 || bagian[0].trim().isEmpty) {
      ditolak.add('"$teks": format tidak valid; gunakan kodexjumlah.');
      continue;
    }

    final kode = bagian[0].trim().toUpperCase();
    final produk = katalog[kode];
    if (produk == null) {
      ditolak.add('"$teks": kode produk "$kode" tidak ditemukan.');
      continue;
    }

    final jumlah = int.tryParse(bagian[1].trim());
    if (jumlah == null) {
      ditolak.add('"$teks": jumlah harus berupa angka.');
      continue;
    }
    if (jumlah <= 0) {
      ditolak.add('"$teks": jumlah harus lebih dari 0.');
      continue;
    }
    diterima.add((kode: kode, produk: produk, jumlah: jumlah));
  }
  return (diterima: diterima, ditolak: ditolak);
}

/// Menampilkan semua produk dalam tabel yang rata.
void tampilkanKatalog() {
  const kodeLebar = 8;
  const namaLebar = 25;
  const kategoriLebar = 12;
  const hargaLebar = 13;
  final garis = '-' * (kodeLebar + namaLebar + kategoriLebar + hargaLebar);
  print('KATALOG OLEH-OLEH MEDAN');
  print(garis);
  print(
    '${'Kode'.padRight(kodeLebar)}${'Nama'.padRight(namaLebar)}'
    '${'Kategori'.padRight(kategoriLebar)}${'Harga'.padLeft(hargaLebar)}',
  );
  print(garis);
  for (final entri in katalog.entries) {
    final produk = entri.value;
    print(
      '${entri.key.padRight(kodeLebar)}${produk.nama.padRight(namaLebar)}'
      '${produk.kategori.padRight(kategoriLebar)}'
      '${rupiah(produk.harga).padLeft(hargaLebar)}',
    );
  }
  print(garis);
}

/// Mengubah bilangan menjadi format Rupiah dengan pemisah titik.
String rupiah(int nilai) {
  final digit = nilai.toString();
  final hasil = StringBuffer();
  for (var indeks = 0; indeks < digit.length; indeks++) {
    if (indeks > 0 && (digit.length - indeks) % 3 == 0) {
      hasil.write('.');
    }
    hasil.write(digit[indeks]);
  }
  return 'Rp${hasil.toString()}';
}
