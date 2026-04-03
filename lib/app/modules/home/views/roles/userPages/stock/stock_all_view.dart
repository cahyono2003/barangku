import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../controllers/stock_controller.dart';
import '../../../../models/stock_item.dart';
import 'stock_detail_view.dart';

class StockAllView extends GetView<StockController> {
  const StockAllView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Get.back(),
          icon: const Icon(Icons.arrow_back_rounded),
          color: const Color(0xFF1A1D2E),
        ),
        title: const Text(
          'Semua Stok',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1A1D2E),
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildFilterSection()),
            SliverToBoxAdapter(child: _buildListHeader()),
            _buildStockList(),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterSection() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.tune_rounded, size: 18, color: Colors.grey[600]),
              const SizedBox(width: 6),
              const Text(
                'Filter',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1A1D2E),
                ),
              ),
              const Spacer(),
              Obx(() {
                if (controller.hasActiveFilter) {
                  return GestureDetector(
                    onTap: controller.clearFilters,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.refresh_rounded, size: 14, color: Colors.grey[700]),
                          const SizedBox(width: 4),
                          Text(
                            'Reset',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.grey[700]),
                          ),
                        ],
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              }),
            ],
          ),
          const SizedBox(height: 14),
          Obx(() => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _filterChip(
                label: 'Semua',
                isSelected: controller.selectedTipe.value == null,
                onTap: () => controller.setFilterTipe(null),
              ),
              ...StockType.values.map((e) => _filterChip(
                    label: e.label,
                    isSelected: controller.selectedTipe.value == e,
                    onTap: () => controller.setFilterTipe(e),
                    icon: e == StockType.masuk ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                  )),
            ],
          )),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(flex: 2, child: _buildKategoriFilter()),
              const SizedBox(width: 10),
              Expanded(child: _buildTanggalFilter()),
            ],
          ),
        ],
      ),
    );
  }

  Widget _filterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF6366F1) : Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isSelected ? 0.15 : 0.04),
                blurRadius: isSelected ? 8 : 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 16, color: isSelected ? Colors.white : Colors.grey[600]),
                const SizedBox(width: 6),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.grey[700],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKategoriFilter() {
    return Obx(() => Container(
          height: 45,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<StockCategory?>(
              value: controller.selectedKategori.value,
              isExpanded: true,
              hint: Row(
                children: [
                  Icon(Icons.category_rounded, size: 18, color: Colors.grey[600]),
                  const SizedBox(width: 8),
                  Text('Kategori', style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                ],
              ),
              isDense: true,
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 22),
              borderRadius: BorderRadius.circular(12),
              items: [
                const DropdownMenuItem(value: null, child: Text('Semua Kategori', style: TextStyle(fontSize: 14))),
                ...StockCategory.values.map((e) => DropdownMenuItem(value: e, child: Text(e.label, style: const TextStyle(fontSize: 14)))),
              ],
              onChanged: controller.setFilterKategori,
            ),
          ),
        ));
  }

  Widget _buildTanggalFilter() {
    return Obx(() {
      final date = controller.selectedTanggal.value;
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: Get.context!,
              initialDate: date ?? DateTime.now(),
              firstDate: DateTime(2020),
              lastDate: DateTime.now(),
            );
            if (picked != null) controller.setFilterTanggal(picked);
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Icon(
                  Icons.calendar_month_rounded,
                  size: 18,
                  color: date != null ? const Color(0xFF6366F1) : Colors.grey[500],
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    date != null
                        ? '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}'
                        : 'Tanggal',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: date != null ? FontWeight.w600 : FontWeight.w500,
                      color: date != null ? const Color(0xFF1A1D2E) : Colors.grey[600],
                    ),
                  ),
                ),
                if (date != null)
                  GestureDetector(
                    onTap: () => controller.setFilterTanggal(null),
                    child: Icon(Icons.close_rounded, size: 18, color: Colors.grey[500]),
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }

  Widget _buildListHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        children: [
          const Text(
            'Daftar Stok',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1D2E),
            ),
          ),
          const Spacer(),
          Obx(() {
            final count = controller.filteredItems.length;
            return Text(
              '$count item',
              style: TextStyle(fontSize: 13, color: Colors.grey[600]),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildStockList() {
    return Obx(() {
      final items = controller.filteredItems;

      if (items.isEmpty) {
        return SliverFillRemaining(
          hasScrollBody: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: Colors.grey[100], shape: BoxShape.circle),
                  child: Icon(Icons.search_off_rounded, size: 56, color: Colors.grey[400]),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Tidak ada data ditemukan',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600, color: Color(0xFF1A1D2E)),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Coba ubah filter atau pastikan ada data stok',
                  style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                TextButton.icon(
                  onPressed: controller.clearFilters,
                  icon: const Icon(Icons.refresh_rounded, size: 18),
                  label: const Text('Reset Filter'),
                  style: TextButton.styleFrom(foregroundColor: const Color(0xFF6366F1)),
                ),
              ],
            ),
          ),
        );
      }

      return SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => _stockItemCard(items[index]),
            childCount: items.length,
          ),
        ),
      );
    });
  }

  Widget _stockItemCard(StockItem item) {
    final isMasuk = item.tipe == StockType.masuk;
    final color = isMasuk ? const Color(0xFF10B981) : const Color(0xFF6366F1);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(left: BorderSide(color: color, width: 4)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () => Get.to(() => const StockDetailView(), arguments: item),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isMasuk ? Icons.add_box_rounded : Icons.remove_circle_outline_rounded,
                    color: color,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.namaBarang,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A1D2E),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          _infoChip(icon: Icons.category_outlined, text: item.kategori.label),
                          _infoChip(icon: Icons.event_rounded, text: _formatDate(item.tanggal)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Text(
                            '${item.quantity} unit',
                            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF1A1D2E)),
                          ),
                          Text(
                            ' × Rp ${_formatNumber(item.hargaSatuan)}',
                            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: color.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.tipe.label,
                        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Rp ${_formatNumber(item.totalNilai)}',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1D2E)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoChip({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.grey[600]),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(fontSize: 11, color: Colors.grey[700])),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String _formatNumber(int number) {
    return number.toString().replaceAllMapped(
          RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
          (m) => '${m[1]}.',
        );
  }
}
