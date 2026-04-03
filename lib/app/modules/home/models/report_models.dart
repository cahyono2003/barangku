import 'stock_item.dart';

class StokOpname {
  final String id;
  final String namaBarang;
  final int stokAwal;
  final int masuk;
  final int keluar;
  final int saldoAkhir;
  final int stokFisik;
  final int selisih;

  StokOpname({
    required this.id,
    required this.namaBarang,
    required this.stokAwal,
    required this.masuk,
    required this.keluar,
    required this.saldoAkhir,
    required this.stokFisik,
    required this.selisih,
  });
}

class Transaksi {
  final String id;
  final String namaBarang;
  final StockType tipe;
  final DateTime tanggal;
  final int quantity;
  final int hargaSatuan;
  final String supplierCustomer;
  final String? keterangan;

  Transaksi({
    required this.id,
    required this.namaBarang,
    required this.tipe,
    required this.tanggal,
    required this.quantity,
    required this.hargaSatuan,
    required this.supplierCustomer,
    this.keterangan,
  });

  int get totalNilai => quantity * hargaSatuan;
}

class NilaiInventory {
  final int totalNilaiStok;
  final int averageCost;
  final double turnoverRate; // dalam hari
  final int totalBarang;

  NilaiInventory({
    required this.totalNilaiStok,
    required this.averageCost,
    required this.turnoverRate,
    required this.totalBarang,
  });
}

class AnalisisPenjualan {
  final List<BarangTerlaris> barangTerlaris;
  final List<BarangTerlama> barangTerlama;
  final List<TrenBulanan> trenBulanan;
  final List<LowStockAlert> lowStockAlerts;

  AnalisisPenjualan({
    required this.barangTerlaris,
    required this.barangTerlama,
    required this.trenBulanan,
    required this.lowStockAlerts,
  });
}

class BarangTerlaris {
  final String namaBarang;
  final int terjual;
  final int totalNilai;

  BarangTerlaris({
    required this.namaBarang,
    required this.terjual,
    required this.totalNilai,
  });
}

class BarangTerlama {
  final String namaBarang;
  final int hariTidakLaku;
  final int stokTersisa;

  BarangTerlama({
    required this.namaBarang,
    required this.hariTidakLaku,
    required this.stokTersisa,
  });
}

class TrenBulanan {
  final String bulan;
  final int penjualan;
  final int nilai;

  TrenBulanan({
    required this.bulan,
    required this.penjualan,
    required this.nilai,
  });
}

class LowStockAlert {
  final String namaBarang;
  final int stokTersisa;
  final int minStok;

  LowStockAlert({
    required this.namaBarang,
    required this.stokTersisa,
    required this.minStok,
  });
}

class LaporanKeuangan {
  final int totalPenjualan;
  final int totalPembelian;
  final int profit;
  final int biayaGudang;
  final double profitMargin;

  LaporanKeuangan({
    required this.totalPenjualan,
    required this.totalPembelian,
    required this.profit,
    required this.biayaGudang,
    required this.profitMargin,
  });
}
