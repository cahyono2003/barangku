import 'package:get/get.dart';

import '../models/report_models.dart';
import '../models/stock_item.dart';

class ReportController extends GetxController {
  final stokOpnameList = <StokOpname>[].obs;
  final transaksiList = <Transaksi>[].obs;
  final nilaiInventory = Rxn<NilaiInventory>();
  final analisisPenjualan = Rxn<AnalisisPenjualan>();
  final laporanKeuangan = Rxn<LaporanKeuangan>();

  @override
  void onInit() {
    super.onInit();
    _loadDummyData();
  }

  void _loadDummyData() {
    // Stok Opname
    stokOpnameList.addAll([
      StokOpname(
        id: '1',
        namaBarang: 'Laptop HP Pavilion',
        stokAwal: 10,
        masuk: 5,
        keluar: 3,
        saldoAkhir: 12,
        stokFisik: 12,
        selisih: 0,
      ),
      StokOpname(
        id: '2',
        namaBarang: 'Mouse Wireless',
        stokAwal: 50,
        masuk: 20,
        keluar: 35,
        saldoAkhir: 35,
        stokFisik: 33,
        selisih: -2,
      ),
      StokOpname(
        id: '3',
        namaBarang: 'Keyboard Mechanical',
        stokAwal: 15,
        masuk: 8,
        keluar: 10,
        saldoAkhir: 13,
        stokFisik: 13,
        selisih: 0,
      ),
      StokOpname(
        id: '4',
        namaBarang: 'Monitor LED 24"',
        stokAwal: 8,
        masuk: 3,
        keluar: 5,
        saldoAkhir: 6,
        stokFisik: 6,
        selisih: 0,
      ),
    ]);

    // Transaksi
    final now = DateTime.now();
    transaksiList.addAll([
      Transaksi(
        id: '1',
        namaBarang: 'Laptop HP Pavilion',
        tipe: StockType.masuk,
        tanggal: now.subtract(const Duration(days: 0)),
        quantity: 5,
        hargaSatuan: 8500000,
        supplierCustomer: 'PT Elektronik Sejahtera',
        keterangan: 'Pembelian bulanan',
      ),
      Transaksi(
        id: '2',
        namaBarang: 'Mouse Wireless',
        tipe: StockType.keluar,
        tanggal: now.subtract(const Duration(days: 0)),
        quantity: 12,
        hargaSatuan: 150000,
        supplierCustomer: 'Toko Komputer ABC',
        keterangan: 'Penjualan retail',
      ),
      Transaksi(
        id: '3',
        namaBarang: 'Keyboard Mechanical',
        tipe: StockType.masuk,
        tanggal: now.subtract(const Duration(days: 1)),
        quantity: 8,
        hargaSatuan: 450000,
        supplierCustomer: 'CV Teknologi Jaya',
        keterangan: 'Stok tambahan',
      ),
      Transaksi(
        id: '4',
        namaBarang: 'Monitor LED 24"',
        tipe: StockType.keluar,
        tanggal: now.subtract(const Duration(days: 2)),
        quantity: 3,
        hargaSatuan: 2500000,
        supplierCustomer: 'PT Digital Solutions',
        keterangan: 'Penjualan corporate',
      ),
      Transaksi(
        id: '5',
        namaBarang: 'Headphone Bluetooth',
        tipe: StockType.masuk,
        tanggal: now.subtract(const Duration(days: 3)),
        quantity: 15,
        hargaSatuan: 350000,
        supplierCustomer: 'PT Audio Tech',
        keterangan: 'Import langsung',
      ),
    ]);

    // Nilai Inventory
    nilaiInventory.value = NilaiInventory(
      totalNilaiStok: 45250000,
      averageCost: 289423,
      turnoverRate: 12.5, // hari
      totalBarang: 156,
    );

    // Analisis Penjualan
    analisisPenjualan.value = AnalisisPenjualan(
      barangTerlaris: [
        BarangTerlaris(
            namaBarang: 'Mouse Wireless', terjual: 145, totalNilai: 21750000),
        BarangTerlaris(
            namaBarang: 'Keyboard Mechanical',
            terjual: 89,
            totalNilai: 40050000),
        BarangTerlaris(
            namaBarang: 'Headphone Bluetooth',
            terjual: 67,
            totalNilai: 23450000),
      ],
      barangTerlama: [
        BarangTerlama(
            namaBarang: 'Printer Epson', hariTidakLaku: 45, stokTersisa: 3),
        BarangTerlama(
            namaBarang: 'Scanner Canon', hariTidakLaku: 38, stokTersisa: 2),
        BarangTerlama(
            namaBarang: 'Webcam Logitech', hariTidakLaku: 32, stokTersisa: 5),
      ],
      trenBulanan: [
        TrenBulanan(bulan: 'Jan', penjualan: 120, nilai: 45000000),
        TrenBulanan(bulan: 'Feb', penjualan: 135, nilai: 52000000),
        TrenBulanan(bulan: 'Mar', penjualan: 150, nilai: 58000000),
        TrenBulanan(bulan: 'Apr', penjualan: 142, nilai: 55000000),
        TrenBulanan(bulan: 'Mei', penjualan: 168, nilai: 62000000),
        TrenBulanan(bulan: 'Jun', penjualan: 175, nilai: 68000000),
      ],
      lowStockAlerts: [
        LowStockAlert(
            namaBarang: 'Mouse Wireless', stokTersisa: 8, minStok: 10),
        LowStockAlert(
            namaBarang: 'Keyboard Mechanical', stokTersisa: 5, minStok: 10),
        LowStockAlert(
            namaBarang: 'Monitor LED 24"', stokTersisa: 3, minStok: 5),
      ],
    );

    // Laporan Keuangan
    laporanKeuangan.value = LaporanKeuangan(
      totalPenjualan: 125000000,
      totalPembelian: 95000000,
      profit: 30000000,
      biayaGudang: 2500000,
      profitMargin: 24.0,
    );
  }
}
