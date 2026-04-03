import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../models/stock_item.dart';

class StockDetailView extends StatelessWidget {
  const StockDetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final item = Get.arguments as StockItem?;
    if (item == null) {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF1A1D2E)),
          ),
          title: const Text("Detail Stok", style: TextStyle(color: Color(0xFF1A1D2E))),
          centerTitle: true,
        ),
        body: const Center(child: Text('Data tidak ditemukan')),
      );
    }

    final isMasuk = item.tipe == StockType.masuk;
    final color = isMasuk ? const Color(0xFF10B981) : const Color(0xFFEF4444);
    final bgGradient = isMasuk
        ? const LinearGradient(colors: [Color(0xFF10B981), Color(0xFF34D399)], begin: Alignment.topLeft, end: Alignment.bottomRight)
        : const LinearGradient(colors: [Color(0xFFEF4444), Color(0xFFF87171)], begin: Alignment.topLeft, end: Alignment.bottomRight);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: Stack(
        children: [
          Positioned(
            top: 0, left: 0, right: 0,
            child: Container(
              height: 180,
              decoration: BoxDecoration(
                gradient: bgGradient,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
            ),
          ),
          CustomScrollView(
            slivers: [
              SliverAppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                expandedHeight: 70,
                pinned: true,
                leading: Container(
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 5), // geser icon lebih ke kiri
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 24),
                      onPressed: () => Get.back(),
                    ),
                  ),
                ),
                title: Text(
                    "Detail Stok",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 20,
                      shadows: [
                        Shadow(
                          color: Colors.black26,
                          blurRadius: 4,
                          offset: Offset(0, 2),
                        )
                      ],
                    ),
                  ),
                centerTitle: true,
                automaticallyImplyLeading: false,
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  child: _buildInfoCard(item, color),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _buildDetailSection(context, item, color),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: _buildNilaiSection(item, color),
                ),
              ),
              // SliverToBoxAdapter(
              //   child: Padding(
              //     padding: const EdgeInsets.symmetric(horizontal: 20),
              //     child: _buildFooterCard(item),
              //   ),
              // ),
              const SliverToBoxAdapter(child: SizedBox(height: 32)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(StockItem item, Color color) {
    return Hero(
      tag: 'stock-${item.id}',
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 17,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      color.withOpacity(0.16),
                      color.withOpacity(0.06),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  item.tipe == StockType.masuk ? Icons.add_box_rounded : Icons.remove_circle_outline_rounded,
                  color: color,
                  size: 40,
                  shadows: [
                    Shadow(
                      color: color.withOpacity(0.18),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.namaBarang,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1D2E),
                        letterSpacing: -0.5,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(7),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.label_rounded, size: 14, color: Color(0xFF8B5CF6)),
                              const SizedBox(width: 4),
                              Text(
                                item.kategori.label,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF6B7280),
                                  fontWeight: FontWeight.w600
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailSection(BuildContext context, StockItem item, Color color) {
    final rowItems = [
      {
        "icon": Icons.qr_code_rounded,
        "label": "Kode Barang",
        "value": item.id,
        "background": const Color(0xFF6B7280).withOpacity(0.10),
      },
      {
        "icon": Icons.event_rounded,
        "label": "Tanggal",
        "value": _formatDate(item.tanggal),
        "background": const Color(0xFF6B7280).withOpacity(0.10),
      },
      {
        "icon": Icons.inventory_2_rounded,
        "label": "Jumlah",
        "value": "${item.quantity} unit",
        "background": const Color(0xFF6B7280).withOpacity(0.10),
      },
      {
        "icon": Icons.attach_money_rounded,
        "label": "Harga Satuan",
        "value": "Rp ${_formatNumber(item.hargaSatuan)}",
        "background": const Color(0xFF6B7280).withOpacity(0.10),
      },
    ];

    return Container(
      margin: const EdgeInsets.only(top: 18, bottom: 8),
      padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detail Transaksi',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1D2E),
              letterSpacing: -0.1,
            ),
          ),
          const SizedBox(height: 18),
          ...rowItems.map((data) {
            int idx = rowItems.indexOf(data);
            return Column(
              children: [
                _detailRow(
                  data["icon"] as IconData,
                  data["label"] as String,
                  data["value"] as String,
                  background: data["background"] as Color,
                ),
                if (idx < rowItems.length - 1)
                  Divider(
                    height: 25,
                    color: Colors.grey[200],
                    thickness: 0.9,
                    indent: 8,
                    endIndent: 8,
                  ),
              ],
            );
          }),
        ],
      ),
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value, {
    Color background = const Color(0xFF6366F1),
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Icon(
            icon,
            size: 20,
            color: const Color(0xFF6366F1),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1D2E),
                  letterSpacing: -0.25,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNilaiSection(StockItem item, Color color) {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            color.withOpacity(0.94),
            const Color(0xFF8B5CF6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.25),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Total Nilai Transaksi',
            style: TextStyle(
              fontSize: 14.5,
              color: Colors.white70,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.02
            ),
          ),
          const SizedBox(height: 9),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Rp ${_formatNumber(item.totalNilai)}',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: -1.7,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          RichText(
            text: TextSpan(
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
              children: [
                TextSpan(
                  text: "${item.quantity}",
                  style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
                ),
                const TextSpan(text: " × "),
                TextSpan(
                  text: "Rp ${_formatNumber(item.hargaSatuan)}",
                  style: const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
                ),
                TextSpan(
                  text: " per unit",
                  style: TextStyle(fontWeight: FontWeight.w400, color: Colors.white.withOpacity(0.7)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget _buildFooterCard(StockItem item) {
  //   return Container(
  //     width: double.infinity,
  //     margin: const EdgeInsets.only(top: 10),
  //     padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(14),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.04),
  //           blurRadius: 9,
  //           offset: const Offset(0, 2.5),
  //         ),
  //       ],
  //     ),
  //     // child: Column(
  //     //   crossAxisAlignment: CrossAxisAlignment.start,
  //     //   children: [
  //     //     const Text(
  //     //       "Keterangan",
  //     //       style: TextStyle(
  //     //         fontWeight: FontWeight.w700,
  //     //         fontSize: 15,
  //     //         color: Color(0xFF1A1D2E),
  //     //       ),
  //     //     ),
  //     //     const SizedBox(height: 8),
  //     //     Text(
  //     //       item.namaBarang.trim().isEmpty ?? true
  //     //           ? "Transaksi barang masuk. Tidak ada keterangan tambahan."
  //     //           : "Transaksi barang keluar. Tidak ada keterangan tambahan.",
  //     //       style: TextStyle(
  //     //         fontSize: 13.5,
  //     //         color: Colors.grey[700],
  //     //         fontWeight: FontWeight.w500
  //     //       ),
  //     //     ),
  //     //   ],
  //     // ),
  //   );
  // }

  String _formatDate(DateTime date) {
    // String hari = ["Senin","Selasa","Rabu","Kamis","Jumat","Sabtu","Minggu"][date.weekday-1];
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
  }

  String _formatNumber(int number) {
    // e.g. 10.000.000
    return number.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (m) => '${m[1]}.',
    );
  }
}
