class ProfileUser {
  final String namaPemilik;
  final String namaToko;
  final String alamat;
  final String nomorHP;
  final String email;
  final String? fotoProfile;
  final DateTime lastLogin;
  final int totalTransaksiBulanIni;
  final int jumlahBarangDikelola;

  ProfileUser({
    required this.namaPemilik,
    required this.namaToko,
    required this.alamat,
    required this.nomorHP,
    required this.email,
    this.fotoProfile,
    required this.lastLogin,
    required this.totalTransaksiBulanIni,
    required this.jumlahBarangDikelola,
  });
}

class AppSettings {
  final bool notifikasiLowStock;
  final String appVersion;
  final bool hasUpdate;

  AppSettings({
    required this.notifikasiLowStock,
    required this.appVersion,
    required this.hasUpdate,
  });
}
