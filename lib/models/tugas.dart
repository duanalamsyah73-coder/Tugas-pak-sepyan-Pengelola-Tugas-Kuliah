
class Tugas {
  final int? id;
  final int mataKuliahId;
  final String judul;
  final String? deskripsi;
  final String tenggat;
  final String status;

  Tugas({
    this.id,
    required this.mataKuliahId,
    required this.judul,
    this.deskripsi,
    required this.tenggat,
    this.status = 'Belum Dikerjakan',
  });

  // Mengubah objek menjadi Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mata_kuliah_id': mataKuliahId,
      'judul': judul,
      'deskripsi': deskripsi,
      'tenggat': tenggat,
      'status': status,
    };
  }

  // Mengambil data dari SQLite menjadi objek
  factory Tugas.fromMap(Map<String, dynamic> map) {
    return Tugas(
      id: map['id'],
      mataKuliahId: map['mata_kuliah_id'],
      judul: map['judul'],
      deskripsi: map['deskripsi'],
      tenggat: map['tenggat'],
      status: map['status'],
    );
  }
}
