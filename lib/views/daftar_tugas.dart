
import 'package:flutter/material.dart';
import 'form_tugas.dart';
import 'detail_tugas.dart';

class DaftarTugas extends StatefulWidget {
  const DaftarTugas({super.key});

  @override
  State<DaftarTugas> createState() => _DaftarTugasState();
}

class _DaftarTugasState extends State<DaftarTugas> {
  final TextEditingController pencarianController =
      TextEditingController();

  String filterStatus = 'Semua';
  String filterMataKuliah = 'Semua';

  final List<Map<String, String>> daftarTugas = [
    {
      'judul': 'Membuat Laporan Flutter',
      'mataKuliah': 'Pemrograman Mobile',
      'deadline': '12 Desember 2026',
      'status': 'Proses',
    },
    {
      'judul': 'Membuat Diagram UML',
      'mataKuliah': 'Analisis Sistem',
      'deadline': '14 Desember 2026',
      'status': 'Belum',
    },
    {
      'judul': 'Menyelesaikan Database',
      'mataKuliah': 'Basis Data',
      'deadline': '10 Desember 2026',
      'status': 'Selesai',
    },
    {
      'judul': 'Membuat Dokumentasi',
      'mataKuliah': 'Pemrograman Mobile',
      'deadline': '18 Desember 2026',
      'status': 'Belum',
    },
  ];

  Color warnaStatus(String status) {
    switch (status) {
      case 'Selesai':
        return Colors.green;
      case 'Proses':
        return Colors.orange;
      default:
        return Colors.red;
    }
  }

  Future<void> tambahTugas() async {
    final hasil = await Navigator.push<Map<String, String>>(
      context,
      MaterialPageRoute(
        builder: (context) => const FormTugas(),
      ),
    );

    if (!mounted) return;

    if (hasil != null) {
      setState(() {
        daftarTugas.add(hasil);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tugas berhasil ditambahkan!'),
        ),
      );
    }
  }

  void bukaDetail(Map<String, String> tugas) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailTugas(
          judul: tugas['judul']!,
          mataKuliah: tugas['mataKuliah']!,
          deadline: tugas['deadline']!,
          status: tugas['status']!,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasilFilter = daftarTugas.where((tugas) {
      final cocokNama = tugas['judul']!
          .toLowerCase()
          .contains(pencarianController.text.toLowerCase());

      final cocokStatus = filterStatus == 'Semua' ||
          tugas['status'] == filterStatus;

      final cocokMataKuliah = filterMataKuliah == 'Semua' ||
          tugas['mataKuliah'] == filterMataKuliah;

      return cocokNama && cocokStatus && cocokMataKuliah;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Daftar Tugas',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: tambahTugas,
            icon: const Icon(Icons.add),
            tooltip: 'Tambah Tugas',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: pencarianController,
              onChanged: (value) {
                setState(() {});
              },
              decoration: InputDecoration(
                hintText: 'Cari nama tugas...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: filterStatus,
                    decoration: const InputDecoration(
                      labelText: 'Status',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      'Semua',
                      'Belum',
                      'Proses',
                      'Selesai',
                    ].map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        filterStatus = value!;
                      });
                    },
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: DropdownButtonFormField<String>(
                    initialValue: filterMataKuliah,
                    decoration: const InputDecoration(
                      labelText: 'Mata Kuliah',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(),
                    ),
                    items: [
                      'Semua',
                      'Pemrograman Mobile',
                      'Analisis Sistem',
                      'Basis Data',
                    ].map((matkul) {
                      return DropdownMenuItem(
                        value: matkul,
                        child: Text(
                          matkul,
                          overflow: TextOverflow.ellipsis,
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        filterMataKuliah = value!;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Semua Tugas',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text('${hasilFilter.length} tugas'),
              ],
            ),

            const SizedBox(height: 12),

            Expanded(
              child: hasilFilter.isEmpty
                  ? const Center(
                      child: Text('Tugas tidak ditemukan'),
                    )
                  : ListView.builder(
                      itemCount: hasilFilter.length,
                      itemBuilder: (context, index) {
                        final tugas = hasilFilter[index];
                        final warna =
                            warnaStatus(tugas['status']!);

                        return Card(
                          color: Colors.white,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            onTap: () {
                              bukaDetail(tugas);
                            },
                            contentPadding:
                                const EdgeInsets.all(14),
                            title: Text(
                              tugas['judul']!,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Padding(
                              padding:
                                  const EdgeInsets.only(top: 8),
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(tugas['mataKuliah']!),
                                  const SizedBox(height: 5),
                                  Text(
                                    'Deadline: ${tugas['deadline']}',
                                  ),
                                ],
                              ),
                            ),
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: warna.withValues(alpha: 0.12),
                                borderRadius:
                                    BorderRadius.circular(20),
                              ),
                              child: Text(
                                tugas['status']!,
                                style: TextStyle(
                                  color: warna,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    pencarianController.dispose();
    super.dispose();
  }
}
