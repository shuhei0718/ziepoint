class Siswa {
  final int?   id;
  final String nama;
  final String kelas;
  final String nis;

  Siswa({
    this.id,
    required this.nama,
    required this.kelas,
    required this.nis,
  });

  /// Buat object Siswa dari JSON (response API)
  factory Siswa.fromJson(Map<String, dynamic> json) {
    return Siswa(
      id    : json['id'],
      nama  : json['nama']  ?? '',
      kelas : json['kelas'] ?? '',
      nis   : json['nis']   ?? '',
    );
  }

  /// Ubah object ke Map untuk dikirim ke API
  Map<String, dynamic> toJson() {
    return {
      'nama'  : nama,
      'kelas' : kelas,
      'nis'   : nis,
    };
  }
}
