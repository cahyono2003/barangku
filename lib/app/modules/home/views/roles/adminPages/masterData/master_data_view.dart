import 'package:flutter/material.dart';

class MasterDataView extends StatefulWidget {
  const MasterDataView({super.key});

  @override
  State<MasterDataView> createState() => _MasterDataViewState();
}

class _MasterDataViewState extends State<MasterDataView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final _searchControllers = [
    TextEditingController(),
    TextEditingController(),
    TextEditingController(),
  ];
  final _searchQueries = ['', '', ''];

  // Data placeholder - ganti dengan data dari controller/API
  final List<_KategoriItem> _kategoris = [
    _KategoriItem(id: '1', nama: 'Makanan & Minuman', deskripsi: 'Bahan makanan, minuman kemasan'),
    _KategoriItem(id: '2', nama: 'Elektronik', deskripsi: 'Barang elektronik dan gadget'),
    _KategoriItem(id: '3', nama: 'Peralatan Rumah', deskripsi: 'Alat rumah tangga'),
    _KategoriItem(id: '4', nama: 'Kebutuhan Pokok', deskripsi: 'Sembako dan kebutuhan sehari-hari'),
  ];
  final List<_SupplierItem> _suppliers = [
    _SupplierItem(id: '1', nama: 'CV Sumber Jaya', kontak: '0812-3456-7890', alamat: 'Jl. Industri No. 12'),
    _SupplierItem(id: '2', nama: 'PT Distribusi Nusantara', kontak: 'distribusi@email.com', alamat: 'Kawasan Industri Block A'),
    _SupplierItem(id: '3', nama: 'Toko Grosir Maju', kontak: '0821-9876-5432', alamat: 'Jl. Pasar Besar 45'),
  ];
  final List<_CustomerItem> _customers = [
    _CustomerItem(id: '1', nama: 'Toko Sinar Abadi', kontak: '0813-111-2222', alamat: 'Jl. Merdeka 10'),
    _CustomerItem(id: '2', nama: 'Warung Maju Jaya', kontak: 'maju.jaya@email.com', alamat: 'Jl. Sudirman 88'),
    _CustomerItem(id: '3', nama: 'Minimarket Barokah', kontak: '0822-333-4444', alamat: 'Jl. Kartini 5'),
    _CustomerItem(id: '4', nama: 'Grosir Sejahtera', kontak: '0855-666-7777', alamat: 'Kompleks Pasar 3'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    for (final c in _searchControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _onExport() => _showSnack('Data diekspor');
  void _onRestore() => _showSnack('Data direstorasi');
  void _onRefresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
        // Header + Tab
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Master Data',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF1A1D2E),
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Kelola kategori, supplier, dan customer',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: TabBar(
                  controller: _tabController,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.grey.shade600,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  dividerColor: Colors.transparent,
                  padding: const EdgeInsets.all(4),
                  tabs: const [
                    Tab(text: 'Kategori Barang'),
                    Tab(text: 'Supplier'),
                    Tab(text: 'Customer'),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _TabKategori(
                searchController: _searchControllers[0],
                searchQuery: _searchQueries[0],
                onSearchChanged: (v) {
                  setState(() => _searchQueries[0] = v);
                },
                items: _kategoris,
                onAdd: () => _showKategoriForm(context, null),
                onEdit: (item) => _showKategoriForm(context, item),
                onDelete: (item) => _confirmDelete(
                  context,
                  'Kategori "${item.nama}"',
                  () {
                    setState(() => _kategoris.removeWhere((x) => x.id == item.id));
                    _showSnack('Kategori dihapus');
                    Navigator.pop(context);
                  },
                ),
                onExport: _onExport,
                onRestore: _onRestore,
                onRefresh: _onRefresh,
              ),
              _TabSupplier(
                searchController: _searchControllers[1],
                searchQuery: _searchQueries[1],
                onSearchChanged: (v) {
                  setState(() => _searchQueries[1] = v);
                },
                items: _suppliers,
                onAdd: () => _showSupplierForm(context, null),
                onEdit: (item) => _showSupplierForm(context, item),
                onDelete: (item) => _confirmDelete(
                  context,
                  'Supplier "${item.nama}"',
                  () {
                    setState(() => _suppliers.removeWhere((x) => x.id == item.id));
                    _showSnack('Supplier dihapus');
                    Navigator.pop(context);
                  },
                ),
                onExport: _onExport,
                onRestore: _onRestore,
                onRefresh: _onRefresh,
              ),
              _TabCustomer(
                searchController: _searchControllers[2],
                searchQuery: _searchQueries[2],
                onSearchChanged: (v) {
                  setState(() => _searchQueries[2] = v);
                },
                items: _customers,
                onAdd: () => _showCustomerForm(context, null),
                onEdit: (item) => _showCustomerForm(context, item),
                onDelete: (item) => _confirmDelete(
                  context,
                  'Customer "${item.nama}"',
                  () {
                    setState(() => _customers.removeWhere((x) => x.id == item.id));
                    _showSnack('Customer dihapus');
                    Navigator.pop(context);
                  },
                ),
                onExport: _onExport,
                onRestore: _onRestore,
                onRefresh: _onRefresh,
              ),
            ],
          ),
        ),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(
    BuildContext ctx,
    String label,
    VoidCallback onConfirm,
  ) {
    showDialog(
      context: ctx,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Hapus Data?'),
        content: Text(
          'Yakin ingin menghapus $label? Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: onConfirm,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  void _showKategoriForm(BuildContext ctx, _KategoriItem? existing) {
    final namaC = TextEditingController(text: existing?.nama ?? '');
    final deskC = TextEditingController(text: existing?.deskripsi ?? '');
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _FormSheet(
        title: existing == null ? 'Tambah Kategori' : 'Edit Kategori',
        fields: [
          _FormField(
            label: 'Nama Kategori',
            controller: namaC,
            hint: 'Contoh: Makanan & Minuman',
            icon: Icons.category_rounded,
          ),
          _FormField(
            label: 'Deskripsi',
            controller: deskC,
            hint: 'Deskripsi kategori (opsional)',
            icon: Icons.description_rounded,
            maxLines: 2,
          ),
        ],
        onSave: () {
          final nama = namaC.text.trim();
          if (nama.isEmpty) {
            _showSnack('Nama kategori wajib diisi');
            return;
          }
          if (existing != null) {
            final idx = _kategoris.indexWhere((x) => x.id == existing.id);
            if (idx >= 0) {
              setState(() {
                _kategoris[idx] = _KategoriItem(
                  id: existing.id,
                  nama: nama,
                  deskripsi: deskC.text.trim(),
                );
              });
            }
          } else {
            setState(() {
              _kategoris.add(_KategoriItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                nama: nama,
                deskripsi: deskC.text.trim(),
              ));
            });
          }
          Navigator.pop(ctx);
          _showSnack(existing == null ? 'Kategori ditambahkan' : 'Kategori diperbarui');
        },
      ),
    );
  }

  void _showSupplierForm(BuildContext ctx, _SupplierItem? existing) {
    final namaC = TextEditingController(text: existing?.nama ?? '');
    final kontakC = TextEditingController(text: existing?.kontak ?? '');
    final alamatC = TextEditingController(text: existing?.alamat ?? '');
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _FormSheet(
        title: existing == null ? 'Tambah Supplier' : 'Edit Supplier',
        fields: [
          _FormField(
            label: 'Nama Supplier',
            controller: namaC,
            hint: 'Nama perusahaan / toko',
            icon: Icons.business_rounded,
          ),
          _FormField(
            label: 'Kontak',
            controller: kontakC,
            hint: 'No. telp atau email',
            icon: Icons.phone_rounded,
          ),
          _FormField(
            label: 'Alamat',
            controller: alamatC,
            hint: 'Alamat lengkap',
            icon: Icons.location_on_rounded,
            maxLines: 2,
          ),
        ],
        onSave: () {
          final nama = namaC.text.trim();
          if (nama.isEmpty) {
            _showSnack('Nama supplier wajib diisi');
            return;
          }
          if (existing != null) {
            final idx = _suppliers.indexWhere((x) => x.id == existing.id);
            if (idx >= 0) {
              setState(() {
                _suppliers[idx] = _SupplierItem(
                  id: existing.id,
                  nama: nama,
                  kontak: kontakC.text.trim(),
                  alamat: alamatC.text.trim(),
                );
              });
            }
          } else {
            setState(() {
              _suppliers.add(_SupplierItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                nama: nama,
                kontak: kontakC.text.trim(),
                alamat: alamatC.text.trim(),
              ));
            });
          }
          Navigator.pop(ctx);
          _showSnack(existing == null ? 'Supplier ditambahkan' : 'Supplier diperbarui');
        },
      ),
    );
  }

  void _showCustomerForm(BuildContext ctx, _CustomerItem? existing) {
    final namaC = TextEditingController(text: existing?.nama ?? '');
    final kontakC = TextEditingController(text: existing?.kontak ?? '');
    final alamatC = TextEditingController(text: existing?.alamat ?? '');
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _FormSheet(
        title: existing == null ? 'Tambah Customer' : 'Edit Customer',
        fields: [
          _FormField(
            label: 'Nama Customer',
            controller: namaC,
            hint: 'Nama toko / pelanggan',
            icon: Icons.person_rounded,
          ),
          _FormField(
            label: 'Kontak',
            controller: kontakC,
            hint: 'No. telp atau email',
            icon: Icons.phone_rounded,
          ),
          _FormField(
            label: 'Alamat',
            controller: alamatC,
            hint: 'Alamat lengkap',
            icon: Icons.location_on_rounded,
            maxLines: 2,
          ),
        ],
        onSave: () {
          final nama = namaC.text.trim();
          if (nama.isEmpty) {
            _showSnack('Nama customer wajib diisi');
            return;
          }
          if (existing != null) {
            final idx = _customers.indexWhere((x) => x.id == existing.id);
            if (idx >= 0) {
              setState(() {
                _customers[idx] = _CustomerItem(
                  id: existing.id,
                  nama: nama,
                  kontak: kontakC.text.trim(),
                  alamat: alamatC.text.trim(),
                );
              });
            }
          } else {
            setState(() {
              _customers.add(_CustomerItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                nama: nama,
                kontak: kontakC.text.trim(),
                alamat: alamatC.text.trim(),
              ));
            });
          }
          Navigator.pop(ctx);
          _showSnack(existing == null ? 'Customer ditambahkan' : 'Customer diperbarui');
        },
      ),
    );
  }
}

// --- Models ---
class _KategoriItem {
  _KategoriItem({
    required this.id,
    required this.nama,
    this.deskripsi = '',
  });
  final String id;
  final String nama;
  final String deskripsi;
}

class _SupplierItem {
  _SupplierItem({
    required this.id,
    required this.nama,
    this.kontak = '',
    this.alamat = '',
  });
  final String id;
  final String nama;
  final String kontak;
  final String alamat;
}

class _CustomerItem {
  _CustomerItem({
    required this.id,
    required this.nama,
    this.kontak = '',
    this.alamat = '',
  });
  final String id;
  final String nama;
  final String kontak;
  final String alamat;
}

// --- Kategori Tab ---
class _TabKategori extends StatelessWidget {
  const _TabKategori({
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.items,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.onExport,
    required this.onRestore,
    required this.onRefresh,
  });

  final TextEditingController searchController;
  final String searchQuery;
  final void Function(String) onSearchChanged;
  final List<_KategoriItem> items;
  final VoidCallback onAdd;
  final void Function(_KategoriItem) onEdit;
  final void Function(_KategoriItem) onDelete;
  final VoidCallback onExport;
  final VoidCallback onRestore;
  final VoidCallback onRefresh;

  List<_KategoriItem> get _filtered {
    if (searchQuery.isEmpty) return items;
    final q = searchQuery.toLowerCase();
    return items.where((x) =>
        x.nama.toLowerCase().contains(q) ||
        x.deskripsi.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filtered;
    final isWide = MediaQuery.of(context).size.width >= 640;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ActionRow(
            onExport: onExport,
            onRestore: onRestore,
            onRefresh: onRefresh,
            onAdd: onAdd,
            addLabel: 'Tambah Kategori',
            searchController: searchController,
            searchQuery: searchQuery,
            onSearchChanged: onSearchChanged,
            searchHint: 'Cari kategori...',
          ),
          const SizedBox(height: 16),
          _DataCard(
            child: isWide
                ? _buildTable(theme, filtered, onEdit, onDelete)
                : _buildList(theme, filtered, onEdit, onDelete),
            empty: filtered.isEmpty,
            emptyIcon: Icons.category_outlined,
            emptyMessage: 'Belum ada kategori',
          ),
        ],
      ),
    );
  }

  Widget _buildTable(
    ThemeData theme,
    List<_KategoriItem> list,
    void Function(_KategoriItem) onEdit,
    void Function(_KategoriItem) onDelete,
  ) {
    return Column(
      children: [
        _tableHeader(theme, ['Nama', 'Deskripsi']),
        ...list.asMap().entries.map((e) => _tableRowKategori(theme, e.value, e.key == list.length - 1, onEdit, onDelete)),
      ],
    );
  }

  Widget _buildList(
    ThemeData theme,
    List<_KategoriItem> list,
    void Function(_KategoriItem) onEdit,
    void Function(_KategoriItem) onDelete,
  ) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade100),
      itemBuilder: (_, i) => _listTileKategori(theme, list[i], onEdit, onDelete),
    );
  }

  Widget _tableHeader(ThemeData theme, List<String> cols) {
    return Container(
      color: Colors.grey.shade50,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: cols.map((c) => Expanded(child: Text(c, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700, color: const Color(0xFF1A1D2E))))).toList(),
      ),
    );
  }

  Widget _tableRowKategori(
    ThemeData theme,
    _KategoriItem item,
    bool isLast,
    void Function(_KategoriItem) onEdit,
    void Function(_KategoriItem) onDelete,
  ) {
    return InkWell(
      onTap: () => onEdit(item),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          border: isLast ? null : Border(bottom: BorderSide(color: Colors.grey.shade100)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(item.nama, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)),
            ),
            Expanded(
              flex: 2,
              child: Text(item.deskripsi.isEmpty ? '-' : item.deskripsi, style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600), maxLines: 1, overflow: TextOverflow.ellipsis),
            ),
            _ActionMenu(onEdit: () => onEdit(item), onDelete: () => onDelete(item)),
          ],
        ),
      ),
    );
  }

  Widget _listTileKategori(
    ThemeData theme,
    _KategoriItem item,
    void Function(_KategoriItem) onEdit,
    void Function(_KategoriItem) onDelete,
  ) {
    return ListTile(
      onTap: () => onEdit(item),
      title: Text(item.nama, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
      subtitle: Text(item.deskripsi.isEmpty ? '—' : item.deskripsi, style: theme.textTheme.bodySmall, maxLines: 1),
      trailing: _ActionMenu(onEdit: () => onEdit(item), onDelete: () => onDelete(item)),
    );
  }
}

// --- Supplier Tab ---
class _TabSupplier extends StatelessWidget {
  const _TabSupplier({
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.items,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.onExport,
    required this.onRestore,
    required this.onRefresh,
  });

  final TextEditingController searchController;
  final String searchQuery;
  final void Function(String) onSearchChanged;
  final List<_SupplierItem> items;
  final VoidCallback onAdd;
  final void Function(_SupplierItem) onEdit;
  final void Function(_SupplierItem) onDelete;
  final VoidCallback onExport;
  final VoidCallback onRestore;
  final VoidCallback onRefresh;

  List<_SupplierItem> get _filtered {
    if (searchQuery.isEmpty) return items;
    final q = searchQuery.toLowerCase();
    return items.where((x) =>
        x.nama.toLowerCase().contains(q) ||
        x.kontak.toLowerCase().contains(q) ||
        x.alamat.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filtered;
    final isWide = MediaQuery.of(context).size.width >= 720;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ActionRow(
            onExport: onExport,
            onRestore: onRestore,
            onRefresh: onRefresh,
            onAdd: onAdd,
            addLabel: 'Tambah Supplier',
            searchController: searchController,
            searchQuery: searchQuery,
            onSearchChanged: onSearchChanged,
            searchHint: 'Cari supplier...',
          ),
          const SizedBox(height: 16),
          _DataCard(
            child: isWide ? _buildTable(theme, filtered, onEdit, onDelete) : _buildList(theme, filtered, onEdit, onDelete),
            empty: filtered.isEmpty,
            emptyIcon: Icons.local_shipping_outlined,
            emptyMessage: 'Belum ada supplier',
          ),
        ],
      ),
    );
  }

  Widget _buildTable(ThemeData theme, List<_SupplierItem> list, Function onEdit, Function onDelete) {
    return Column(
      children: [
        Container(
          color: Colors.grey.shade50,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              SizedBox(width: 180, child: Text('Nama', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))),
              Expanded(child: Text('Kontak', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))),
              Expanded(child: Text('Alamat', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))),
              const SizedBox(width: 48),
            ],
          ),
        ),
        ...list.asMap().entries.map((e) => _row(theme, e.value, e.key == list.length - 1, onEdit, onDelete)),
      ],
    );
  }

  Widget _row(ThemeData theme, _SupplierItem item, bool isLast, Function onEdit, Function onDelete) {
    return InkWell(
      onTap: () => onEdit(item),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(border: isLast ? null : Border(bottom: BorderSide(color: Colors.grey.shade100))),
        child: Row(
          children: [
            SizedBox(width: 180, child: Text(item.nama, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
            Expanded(child: Text(item.kontak.isEmpty ? '-' : item.kontak, style: theme.textTheme.bodySmall, maxLines: 1)),
            Expanded(child: Text(item.alamat.isEmpty ? '-' : item.alamat, style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600), maxLines: 1)),
            _ActionMenu(onEdit: () => onEdit(item), onDelete: () => onDelete(item)),
          ],
        ),
      ),
    );
  }

  Widget _buildList(ThemeData theme, List<_SupplierItem> list, Function onEdit, Function onDelete) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade100),
      itemBuilder: (_, i) {
        final item = list[i];
        return ListTile(
          onTap: () => onEdit(item),
          leading: CircleAvatar(backgroundColor: const Color(0xFF6366F1).withOpacity(0.15), child: const Icon(Icons.business_rounded, color: Color(0xFF6366F1), size: 22)),
          title: Text(item.nama, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
          subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (item.kontak.isNotEmpty) Text(item.kontak, style: theme.textTheme.bodySmall),
            if (item.alamat.isNotEmpty) Text(item.alamat, style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600), maxLines: 1),
          ]),
          trailing: _ActionMenu(onEdit: () => onEdit(item), onDelete: () => onDelete(item)),
        );
      },
    );
  }
}

// --- Customer Tab ---
class _TabCustomer extends StatelessWidget {
  const _TabCustomer({
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.items,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
    required this.onExport,
    required this.onRestore,
    required this.onRefresh,
  });

  final TextEditingController searchController;
  final String searchQuery;
  final void Function(String) onSearchChanged;
  final List<_CustomerItem> items;
  final VoidCallback onAdd;
  final void Function(_CustomerItem) onEdit;
  final void Function(_CustomerItem) onDelete;
  final VoidCallback onExport;
  final VoidCallback onRestore;
  final VoidCallback onRefresh;

  List<_CustomerItem> get _filtered {
    if (searchQuery.isEmpty) return items;
    final q = searchQuery.toLowerCase();
    return items.where((x) =>
        x.nama.toLowerCase().contains(q) ||
        x.kontak.toLowerCase().contains(q) ||
        x.alamat.toLowerCase().contains(q)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filtered;
    final isWide = MediaQuery.of(context).size.width >= 720;

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ActionRow(
            onExport: onExport,
            onRestore: onRestore,
            onRefresh: onRefresh,
            onAdd: onAdd,
            addLabel: 'Tambah Customer',
            searchController: searchController,
            searchQuery: searchQuery,
            onSearchChanged: onSearchChanged,
            searchHint: 'Cari customer...',
          ),
          const SizedBox(height: 16),
          _DataCard(
            child: isWide ? _buildTable(theme, filtered, onEdit, onDelete) : _buildList(theme, filtered, onEdit, onDelete),
            empty: filtered.isEmpty,
            emptyIcon: Icons.people_outline_rounded,
            emptyMessage: 'Belum ada customer',
          ),
        ],
      ),
    );
  }

  Widget _buildTable(ThemeData theme, List<_CustomerItem> list, Function onEdit, Function onDelete) {
    return Column(
      children: [
        Container(
          color: Colors.grey.shade50,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              SizedBox(width: 180, child: Text('Nama', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))),
              Expanded(child: Text('Kontak', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))),
              Expanded(child: Text('Alamat', style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700))),
              const SizedBox(width: 48),
            ],
          ),
        ),
        ...list.asMap().entries.map((e) => _row(theme, e.value, e.key == list.length - 1, onEdit, onDelete)),
      ],
    );
  }

  Widget _row(ThemeData theme, _CustomerItem item, bool isLast, Function onEdit, Function onDelete) {
    return InkWell(
      onTap: () => onEdit(item),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(border: isLast ? null : Border(bottom: BorderSide(color: Colors.grey.shade100))),
        child: Row(
          children: [
            SizedBox(width: 180, child: Text(item.nama, style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600))),
            Expanded(child: Text(item.kontak.isEmpty ? '-' : item.kontak, style: theme.textTheme.bodySmall)),
            Expanded(child: Text(item.alamat.isEmpty ? '-' : item.alamat, style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600), maxLines: 1)),
            _ActionMenu(onEdit: () => onEdit(item), onDelete: () => onDelete(item)),
          ],
        ),
      ),
    );
  }

  Widget _buildList(ThemeData theme, List<_CustomerItem> list, Function onEdit, Function onDelete) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (_, __) => Divider(height: 1, color: Colors.grey.shade100),
      itemBuilder: (_, i) {
        final item = list[i];
        return ListTile(
          onTap: () => onEdit(item),
          leading: CircleAvatar(backgroundColor: const Color(0xFF10B981).withOpacity(0.15), child: const Icon(Icons.person_rounded, color: Color(0xFF10B981), size: 22)),
          title: Text(item.nama, style: theme.textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w700)),
          subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (item.kontak.isNotEmpty) Text(item.kontak, style: theme.textTheme.bodySmall),
            if (item.alamat.isNotEmpty) Text(item.alamat, style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey.shade600), maxLines: 1),
          ]),
          trailing: _ActionMenu(onEdit: () => onEdit(item), onDelete: () => onDelete(item)),
        );
      },
    );
  }
}

// --- Shared widgets ---
class _ActionRow extends StatelessWidget {
  const _ActionRow({
    required this.onExport,
    required this.onRestore,
    required this.onRefresh,
    required this.onAdd,
    required this.addLabel,
    required this.searchController,
    required this.searchQuery,
    required this.onSearchChanged,
    required this.searchHint,
  });

  final VoidCallback onExport;
  final VoidCallback onRestore;
  final VoidCallback onRefresh;
  final VoidCallback onAdd;
  final String addLabel;
  final TextEditingController searchController;
  final String searchQuery;
  final void Function(String) onSearchChanged;
  final String searchHint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final isNarrow = MediaQuery.of(context).size.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            OutlinedButton.icon(
              onPressed: onExport,
              icon: const Icon(Icons.download_rounded, size: 18),
              label: const Text('Export'),
              style: _outlinedStyle(),
            ),
            OutlinedButton.icon(
              onPressed: onRestore,
              icon: const Icon(Icons.restore_rounded, size: 18),
              label: const Text('Restore'),
              style: _outlinedStyle(),
            ),
            OutlinedButton.icon(
              onPressed: onRefresh,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('Refresh'),
              style: _outlinedStyle(),
            ),
            if (!isNarrow) const SizedBox(width: 8),
            if (!isNarrow)
              Container(
                height: 24,
                width: 1,
                color: Colors.grey.shade300,
              ),
            if (!isNarrow) const SizedBox(width: 8),
            FilledButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded, size: 20),
              label: Text(addLabel),
              style: FilledButton.styleFrom(
                backgroundColor: primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                elevation: 0,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: TextField(
            controller: searchController,
            onChanged: onSearchChanged,
            decoration: InputDecoration(
              hintText: searchHint,
              hintStyle: TextStyle(color: Colors.grey.shade500),
              prefixIcon: Icon(Icons.search_rounded, color: Colors.grey.shade600, size: 22),
              suffixIcon: searchQuery.isNotEmpty
                  ? IconButton(
                      onPressed: () {
                        searchController.clear();
                        onSearchChanged('');
                      },
                      icon: Icon(Icons.clear_rounded, color: Colors.grey.shade600, size: 20),
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  ButtonStyle _outlinedStyle() => OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF1A1D2E),
        side: BorderSide(color: Colors.grey.shade300),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      );
}

class _ActionMenu extends StatelessWidget {
  const _ActionMenu({required this.onEdit, required this.onDelete});

  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert_rounded, color: Colors.grey.shade500, size: 22),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      padding: EdgeInsets.zero,
      onSelected: (v) {
        if (v == 'edit') onEdit();
        else if (v == 'delete') onDelete();
      },
      itemBuilder: (_) => [
        const PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit_rounded, size: 20), SizedBox(width: 10), Text('Edit')])),
        const PopupMenuItem(value: 'delete', child: Row(children: [Icon(Icons.delete_rounded, size: 20, color: Color(0xFFEF4444)), SizedBox(width: 10), Text('Hapus', style: TextStyle(color: Color(0xFFEF4444), fontWeight: FontWeight.w600))])),
      ],
    );
  }
}

class _DataCard extends StatelessWidget {
  const _DataCard({
    required this.child,
    required this.empty,
    required this.emptyIcon,
    required this.emptyMessage,
  });

  final Widget child;
  final bool empty;
  final IconData emptyIcon;
  final String emptyMessage;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: empty
          ? Padding(
              padding: const EdgeInsets.all(48),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(emptyIcon, size: 56, color: Colors.grey.shade400),
                    const SizedBox(height: 12),
                    Text(emptyMessage, style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey.shade600)),
                  ],
                ),
              ),
            )
          : child,
    );
  }
}

class _FormSheet extends StatelessWidget {
  const _FormSheet({
    required this.title,
    required this.fields,
    required this.onSave,
  });

  final String title;
  final List<Widget> fields;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(2)),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          ...fields,
          const SizedBox(height: 24),
          FilledButton(
            onPressed: onSave,
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}

class _FormField extends StatelessWidget {
  const _FormField({
    required this.label,
    required this.controller,
    required this.hint,
    required this.icon,
    this.maxLines = 1,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon, size: 22, color: Colors.grey.shade500),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
