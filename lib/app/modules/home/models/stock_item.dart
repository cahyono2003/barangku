enum StockType { masuk, keluar }

enum StockCategory {
  elektronik,
  makanan,
  pakaian,
  peralatan,
  lainnya,
}

extension StockTypeExtension on StockType {
  String get label => this == StockType.masuk ? 'Barang Masuk' : 'Barang Keluar';
}

extension StockCategoryExtension on StockCategory {
  String get label {
    switch (this) {
      case StockCategory.elektronik:
        return 'Elektronik';
      case StockCategory.makanan:
        return 'Makanan';
      case StockCategory.pakaian:
        return 'Pakaian';
      case StockCategory.peralatan:
        return 'Peralatan';
      case StockCategory.lainnya:
        return 'Lainnya';
    }
  }
}

class StockItem {
  final String id;
  final String namaBarang;
  final StockType tipe;
  final StockCategory kategori;
  final int quantity;
  final int hargaSatuan;
  final DateTime tanggal;

  StockItem({
    required this.id,
    required this.namaBarang,
    required this.tipe,
    required this.kategori,
    required this.quantity,
    required this.hargaSatuan,
    required this.tanggal,
  });

  int get totalNilai => quantity * hargaSatuan;
}
