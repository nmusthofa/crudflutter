class Mahasiswa {
  final String id;
  final String nim;
  final String nama;
  final String prodi;
  final int angkatan;

  Mahasiswa({
    required this.id,
    required this.nim,
    required this.nama,
    required this.prodi,
    required this.angkatan,
  });

  factory Mahasiswa.fromJson(Map<String, dynamic> json) => Mahasiswa(
        id: json['id'] as String,
        nim: json['nim'] as String,
        nama: json['nama'] as String,
        prodi: json['prodi'] as String,
        angkatan: (json['angkatan'] as num).toInt(),
      );

  Map<String, dynamic> toJson() => {
        'nim': nim,
        'nama': nama,
        'prodi': prodi,
        'angkatan': angkatan,
      };

  Mahasiswa copyWith({
    String? id,
    String? nim,
    String? nama,
    String? prodi,
    int? angkatan,
  }) {
    return Mahasiswa(
      id: id ?? this.id,
      nim: nim ?? this.nim,
      nama: nama ?? this.nama,
      prodi: prodi ?? this.prodi,
      angkatan: angkatan ?? this.angkatan,
    );
  }
}
