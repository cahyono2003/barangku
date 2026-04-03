import 'package:get/get.dart';

import '../models/stock_item.dart';

class StockController extends GetxController {
  final filteredItems = <StockItem>[].obs;

  // Filter state
  final selectedTipe = Rxn<StockType>();
  final selectedKategori = Rxn<StockCategory>();
  final selectedTanggal = Rxn<DateTime>();

  // Dummy data
  final _allItems = <StockItem>[];

  @override
  void onInit() {
    super.onInit();
    _loadDummyData();
    applyFilters();
  }

  void _loadDummyData() {
    final now = DateTime.now();
    _allItems.addAll([
      StockItem(
        id: '1',
        namaBarang: 'Laptop HP Pavilion',
        tipe: StockType.masuk,
        kategori: StockCategory.elektronik,
        quantity: 5,
        hargaSatuan: 8500000,
        tanggal: now.subtract(const Duration(days: 0)),
      ),
      StockItem(
        id: '2',
        namaBarang: 'Mouse Wireless',
        tipe: StockType.keluar,
        kategori: StockCategory.elektronik,
        quantity: 12,
        hargaSatuan: 150000,
        tanggal: now.subtract(const Duration(days: 0)),
      ),
      StockItem(
        id: '3',
        namaBarang: 'Keyboard Mechanical',
        tipe: StockType.masuk,
        kategori: StockCategory.elektronik,
        quantity: 8,
        hargaSatuan: 450000,
        tanggal: now.subtract(const Duration(days: 1)),
      ),
      StockItem(
        id: '4',
        namaBarang: 'Kaos Polo',
        tipe: StockType.keluar,
        kategori: StockCategory.pakaian,
        quantity: 25,
        hargaSatuan: 85000,
        tanggal: now.subtract(const Duration(days: 1)),
      ),
      StockItem(
        id: '5',
        namaBarang: 'Snack Coklat',
        tipe: StockType.masuk,
        kategori: StockCategory.makanan,
        quantity: 50,
        hargaSatuan: 15000,
        tanggal: now.subtract(const Duration(days: 2)),
      ),
      StockItem(
        id: '6',
        namaBarang: 'Monitor LED 24"',
        tipe: StockType.masuk,
        kategori: StockCategory.elektronik,
        quantity: 3,
        hargaSatuan: 2500000,
        tanggal: now.subtract(const Duration(days: 2)),
      ),
      StockItem(
        id: '7',
        namaBarang: 'Celana Jeans',
        tipe: StockType.keluar,
        kategori: StockCategory.pakaian,
        quantity: 10,
        hargaSatuan: 250000,
        tanggal: now.subtract(const Duration(days: 3)),
      ),
      StockItem(
        id: '8',
        namaBarang: 'Obeng Set',
        tipe: StockType.masuk,
        kategori: StockCategory.peralatan,
        quantity: 15,
        hargaSatuan: 75000,
        tanggal: now.subtract(const Duration(days: 4)),
      ),
      StockItem(
        id: '9',
        namaBarang: 'Headphone Bluetooth',
        tipe: StockType.keluar,
        kategori: StockCategory.elektronik,
        quantity: 7,
        hargaSatuan: 350000,
        tanggal: now.subtract(const Duration(days: 5)),
      ),
      StockItem(
        id: '10',
        namaBarang: 'Mie Instan',
        tipe: StockType.masuk,
        kategori: StockCategory.makanan,
        quantity: 100,
        hargaSatuan: 3500,
        tanggal: now.subtract(const Duration(days: 6)),
      ),
    ]);
  }

  void setFilterTipe(StockType? value) {
    selectedTipe.value = value;
    applyFilters();
  }

  void setFilterKategori(StockCategory? value) {
    selectedKategori.value = value;
    applyFilters();
  }

  void setFilterTanggal(DateTime? value) {
    selectedTanggal.value = value;
    applyFilters();
  }

  void clearFilters() {
    selectedTipe.value = null;
    selectedKategori.value = null;
    selectedTanggal.value = null;
    applyFilters();
  }

  void applyFilters() {
    var result = List<StockItem>.from(_allItems);

    if (selectedTipe.value != null) {
      result = result.where((e) => e.tipe == selectedTipe.value).toList();
    }

    if (selectedKategori.value != null) {
      result = result.where((e) => e.kategori == selectedKategori.value).toList();
    }

    if (selectedTanggal.value != null) {
      final filterDate = selectedTanggal.value!;
      result = result.where((e) {
        return e.tanggal.year == filterDate.year &&
            e.tanggal.month == filterDate.month &&
            e.tanggal.day == filterDate.day;
      }).toList();
    }

    result.sort((a, b) => b.tanggal.compareTo(a.tanggal));
    filteredItems.value = result;
  }

  bool get hasActiveFilter =>
      selectedTipe.value != null ||
      selectedKategori.value != null ||
      selectedTanggal.value != null;
}
