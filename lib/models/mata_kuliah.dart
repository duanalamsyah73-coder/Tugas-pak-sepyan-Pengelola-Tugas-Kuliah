
class MataKuliah {
  final int? id;
  final String namaMk;
  final String? dosen;
  final String? createdAt;

  MataKuliah({
    this.id,
    required this.namaMk,
    this.dosen,
    this.createdAt,
  });

  // Mengubah objek menjadi Map untuk SQLite
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama_mk': namaMk,
      'dosen': dosen,
      'created_at': createdAt,
    };
  }

  // Mengambil data dari SQLite menjadi objek
  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      id: map['id'],
      namaMk: map['nama_mk'],
      dosen: map['dosen'],
      createdAt: map['created_at'],
    );
  }
}
