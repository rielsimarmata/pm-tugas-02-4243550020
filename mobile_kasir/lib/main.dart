import 'package:flutter/material.dart';

void main() => runApp(const KasirApp());

typedef Produk = ({String kode, String nama, String kategori, int harga});

const produkToko = <Produk>[
  (kode: 'P01', nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
  (kode: 'P02', nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
  (kode: 'P03', nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
  (kode: 'P04', nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
  (kode: 'P05', nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
];

class KasirApp extends StatelessWidget {
  const KasirApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Kasir Oleh-Oleh Medan',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF176B52),
        surface: const Color(0xFFF7F8F5),
      ),
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(0xFFF7F8F5),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFF7F8F5),
        foregroundColor: Color(0xFF18342B),
      ),
    ),
    home: const HalamanKasir(),
  );
}

class HalamanKasir extends StatefulWidget {
  const HalamanKasir({super.key});

  @override
  State<HalamanKasir> createState() => _HalamanKasirState();
}

class _HalamanKasirState extends State<HalamanKasir> {
  final Map<String, int> _keranjang = {};

  int get _total => _keranjang.entries.fold<int>(0, (total, item) {
    final produk = produkToko.firstWhere((produk) => produk.kode == item.key);
    return total + produk.harga * item.value;
  });

  int get _diskon => _total >= 100000 ? _total * 10 ~/ 100 : 0;

  int get _jumlahItem => _keranjang.values.fold<int>(0, (a, b) => a + b);

  void _ubahJumlah(Produk produk, int perubahan) {
    setState(() {
      final jumlahBaru = (_keranjang[produk.kode] ?? 0) + perubahan;
      if (jumlahBaru <= 0) {
        _keranjang.remove(produk.kode);
      } else {
        _keranjang[produk.kode] = jumlahBaru;
      }
    });
  }

  String _rupiah(int nilai) {
    final angka = nilai.toString();
    final hasil = StringBuffer();
    for (var indeks = 0; indeks < angka.length; indeks++) {
      if (indeks > 0 && (angka.length - indeks) % 3 == 0) {
        hasil.write('.');
      }
      hasil.write(angka[indeks]);
    }
    return 'Rp${hasil.toString()}';
  }

  void _bayar() {
    if (_keranjang.isEmpty) return;
    final daftar = _keranjang.entries.map((item) {
      final produk = produkToko.firstWhere((produk) => produk.kode == item.key);
      return (produk: produk, jumlah: item.value);
    }).toList();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Transaksi berhasil',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              const Text('Toko Oleh-Oleh Medan'),
              const Divider(height: 28),
              for (final item in daftar)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text('${item.produk.nama} × ${item.jumlah}'),
                      ),
                      Text(_rupiah(item.produk.harga * item.jumlah)),
                    ],
                  ),
                ),
              const Divider(),
              _barisJumlah('Total', _rupiah(_total)),
              if (_diskon > 0)
                _barisJumlah('Diskon 10%', '-${_rupiah(_diskon)}'),
              _barisJumlah(
                'Jumlah bayar',
                _rupiah(_total - _diskon),
                tebal: true,
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: () {
                  Navigator.pop(context);
                  setState(_keranjang.clear);
                },
                child: const Text('Selesai dan transaksi baru'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _barisJumlah(
    String label,
    String nilai, {
    bool tebal = false,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: tebal ? const TextStyle(fontWeight: FontWeight.bold) : null,
        ),
        Text(
          nilai,
          style: tebal ? const TextStyle(fontWeight: FontWeight.bold) : null,
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      titleSpacing: 20,
      title: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Kasir Medan', style: TextStyle(fontWeight: FontWeight.w800)),
          Text(
            'Oleh-oleh khas Sumatera Utara',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.normal),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 18),
          child: CircleAvatar(
            backgroundColor: const Color(0xFFE2EFE8),
            child: Text(
              '$_jumlahItem',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    ),
    body: Column(
      children: [
        _banner(),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Katalog produk',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const Text('Produk pilihan dari Medan dan sekitarnya'),
                  ],
                ),
              ),
              Text(
                '${produkToko.length} produk',
                style: const TextStyle(color: Color(0xFF557066)),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
            itemCount: produkToko.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) => _kartuProduk(produkToko[index]),
          ),
        ),
      ],
    ),
    bottomNavigationBar: _ringkasanKeranjang(),
  );

  Widget _banner() => Container(
    margin: const EdgeInsets.fromLTRB(20, 8, 20, 0),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: const Color(0xFF176B52),
      borderRadius: BorderRadius.circular(24),
    ),
    child: Row(
      children: [
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Cita rasa\nSumatera Utara',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  height: 1.15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Pilih buah tangan favoritmu',
                style: TextStyle(color: Color(0xFFD9EEE4)),
              ),
            ],
          ),
        ),
        Container(
          height: 68,
          width: 68,
          decoration: const BoxDecoration(
            color: Color(0xFF2B8064),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.local_cafe_rounded,
            color: Color(0xFFFFDCA5),
            size: 34,
          ),
        ),
      ],
    ),
  );

  Widget _kartuProduk(Produk produk) {
    final jumlah = _keranjang[produk.kode] ?? 0;
    final ikon = switch (produk.kategori) {
      'Kopi' => Icons.coffee_rounded,
      'Teh' => Icons.emoji_food_beverage_rounded,
      'Pemanis' => Icons.cookie_rounded,
      _ => Icons.bakery_dining_rounded,
    };
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8ECE8)),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: const Color(0xFFEAF3ED),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(ikon, color: const Color(0xFF176B52), size: 28),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  produk.nama,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  '${produk.kode} · ${produk.kategori}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 5),
                Text(
                  _rupiah(produk.harga),
                  style: const TextStyle(
                    color: Color(0xFF176B52),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          if (jumlah == 0)
            IconButton.filledTonal(
              tooltip: 'Tambah ke keranjang',
              onPressed: () => _ubahJumlah(produk, 1),
              icon: const Icon(Icons.add_rounded),
            )
          else
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _ubahJumlah(produk, -1),
                  icon: const Icon(Icons.remove_circle_outline_rounded),
                ),
                Text(
                  '$jumlah',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                IconButton(
                  visualDensity: VisualDensity.compact,
                  onPressed: () => _ubahJumlah(produk, 1),
                  icon: const Icon(
                    Icons.add_circle_rounded,
                    color: Color(0xFF176B52),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _ringkasanKeranjang() => Container(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 18),
    decoration: const BoxDecoration(
      color: Colors.white,
      border: Border(top: BorderSide(color: Color(0xFFE8ECE8))),
    ),
    child: SafeArea(
      top: false,
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$_jumlahItem item · ${_diskon > 0 ? 'diskon 10%' : 'total belanja'}',
                  style: const TextStyle(fontSize: 12, color: Colors.black54),
                ),
                const SizedBox(height: 3),
                Text(
                  _rupiah(_total - _diskon),
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF18342B),
                  ),
                ),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: _keranjang.isEmpty ? null : _bayar,
            icon: const Icon(Icons.receipt_long_rounded),
            label: const Text('Bayar'),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            ),
          ),
        ],
      ),
    ),
  );
}
