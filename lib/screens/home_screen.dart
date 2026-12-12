import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import 'tambah_mata_kuliah_screen.dart';
import 'tambah_tugas_screen.dart';
import 'edit_tugas_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Map<String, dynamic>> mataKuliah = [];
  List<Map<String, dynamic>> tugas = [];

  bool loading = true;

  @override
  void initState() {
    super.initState();
    muatData();
  }

  // Mengambil data dari SQLite
  Future<void> muatData() async {
    try {
      final dataMK = await DatabaseHelper.instance.getMataKuliah();

      final dataTugas = await DatabaseHelper.instance.getTugas();

      if (!mounted) return;

      setState(() {
        mataKuliah = dataMK;
        tugas = dataTugas;
        loading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        loading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Gagal mengambil data: $e')));
    }
  }

  // Edit tugas
  Future<void> editTugas(Map<String, dynamic> item) async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditTugasScreen(tugas: item)),
    );

    if (hasil == true) {
      await muatData();
    }
  }

  // Edit mata kuliah
  Future<void> editMataKuliah(Map<String, dynamic> mk) async {
    final namaController = TextEditingController(text: mk['nama_mk'] ?? '');

    final dosenController = TextEditingController(text: mk['dosen'] ?? '');

    final hasil = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Mata Kuliah'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(labelText: 'Nama Mata Kuliah'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: dosenController,
              decoration: const InputDecoration(labelText: 'Nama Dosen'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    if (hasil == true && namaController.text.trim().isNotEmpty) {
      await DatabaseHelper.instance.updateMataKuliah(mk['id'], {
        'nama_mk': namaController.text.trim(),
        'dosen': dosenController.text.trim(),
      });

      await muatData();
    }

    namaController.dispose();
    dosenController.dispose();
  }

  // Tambah mata kuliah
  Future<void> bukaTambahMataKuliah() async {
    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TambahMataKuliahScreen()),
    );

    if (hasil == true) {
      await muatData();
    }
  }

  // Tambah tugas
  Future<void> bukaTambahTugas() async {
    if (mataKuliah.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tambahkan mata kuliah terlebih dahulu!')),
      );
      return;
    }

    final hasil = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TambahTugasScreen()),
    );

    if (hasil == true) {
      await muatData();
    }
  }

  // Hapus tugas
  Future<void> hapusTugas(int id) async {
    await DatabaseHelper.instance.hapusTugas(id);
    await muatData();
  }

  // Hapus mata kuliah
  Future<void> hapusMataKuliah(int id) async {
    final konfirmasi = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Mata Kuliah'),
        content: const Text(
          'Yakin ingin menghapus mata kuliah ini? '
          'Tugas yang terhubung juga akan ikut terhapus.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: const Text('Hapus'),
          ),
        ],
      ),
    );

    if (konfirmasi == true) {
      await DatabaseHelper.instance.hapusMataKuliah(id);
      await muatData();
    }
  }

  // Mengubah status tugas
  Future<void> ubahStatus(int id, String status) async {
    await DatabaseHelper.instance.updateStatusTugas(id, status);

    await muatData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pengelola Tugas Kuliah',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(onPressed: muatData, icon: const Icon(Icons.refresh)),
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: muatData,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Ringkasan
                  Row(
                    children: [
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.book,
                                  size: 35,
                                  color: Colors.indigo,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${mataKuliah.length}',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text('Mata Kuliah'),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.assignment,
                                  size: 35,
                                  color: Colors.orange,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '${tugas.length}',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Text('Total Tugas'),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Tombol tambah
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: bukaTambahMataKuliah,
                          icon: const Icon(Icons.add),
                          label: const Text('Mata Kuliah'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: bukaTambahTugas,
                          icon: const Icon(Icons.add),
                          label: const Text('Tugas'),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Daftar mata kuliah
                  const Text(
                    'Daftar Mata Kuliah',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  if (mataKuliah.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Belum ada mata kuliah.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                  ...mataKuliah.map((mk) {
                    return Card(
                      child: ListTile(
                        leading: const CircleAvatar(child: Icon(Icons.book)),
                        title: Text(mk['nama_mk'] ?? ''),
                        subtitle: Text(mk['dosen'] ?? 'Dosen belum diisi'),
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') {
                              editMataKuliah(mk);
                            } else if (value == 'hapus') {
                              hapusMataKuliah(mk['id']);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit Mata Kuliah'),
                            ),
                            const PopupMenuItem(
                              value: 'hapus',
                              child: Text('Hapus Mata Kuliah'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 25),

                  // Daftar tugas
                  const Text(
                    'Daftar Tugas Kuliah',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  if (tugas.isEmpty)
                    const Card(
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Text(
                          'Belum ada tugas kuliah.',
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),

                  ...tugas.map((item) {
                    return Card(
                      child: ListTile(
                        leading: const CircleAvatar(
                          child: Icon(Icons.assignment),
                        ),
                        title: Text(item['judul'] ?? ''),
                        subtitle: Text(
                          '${item['nama_mk']}\n'
                          'Tenggat: ${item['tenggat']}\n'
                          'Status: ${item['status']}',
                        ),
                        isThreeLine: true,
                        trailing: PopupMenuButton<String>(
                          onSelected: (value) {
                            if (value == 'edit') {
                              editTugas(item);
                            } else if (value == 'hapus') {
                              hapusTugas(item['id']);
                            } else {
                              ubahStatus(item['id'], value);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'edit',
                              child: Text('Edit Tugas'),
                            ),
                            const PopupMenuItem(
                              value: 'Selesai',
                              child: Text('Tandai Selesai'),
                            ),
                            const PopupMenuItem(
                              value: 'Belum Dikerjakan',
                              child: Text('Belum Dikerjakan'),
                            ),
                            const PopupMenuItem(
                              value: 'hapus',
                              child: Text('Hapus Tugas'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
    );
  }
}
