
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class TambahTugasScreen extends StatefulWidget {
  const TambahTugasScreen({super.key});

  @override
  State<TambahTugasScreen> createState() =>
      _TambahTugasScreenState();
}

class _TambahTugasScreenState extends State<TambahTugasScreen> {
  final _formKey = GlobalKey<FormState>();

  final judulController = TextEditingController();
  final deskripsiController = TextEditingController();

  List<Map<String, dynamic>> daftarMataKuliah = [];

  int? mataKuliahTerpilih;
  DateTime? tanggalTenggat;

  bool sedangMenyimpan = false;

  @override
  void initState() {
    super.initState();
    muatMataKuliah();
  }

  Future<void> muatMataKuliah() async {
    final data = await DatabaseHelper.instance.getMataKuliah();

    if (!mounted) return;

    setState(() {
      daftarMataKuliah = data;
    });
  }

  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (tanggal != null) {
      setState(() {
        tanggalTenggat = tanggal;
      });
    }
  }

  Future<void> simpanTugas() async {
    if (!_formKey.currentState!.validate()) return;

    if (mataKuliahTerpilih == null || tanggalTenggat == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pilih mata kuliah dan tanggal tenggat'),
        ),
      );
      return;
    }

    setState(() {
      sedangMenyimpan = true;
    });

    try {
      await DatabaseHelper.instance.tambahTugas({
        'mata_kuliah_id': mataKuliahTerpilih,
        'judul': judulController.text.trim(),
        'deskripsi': deskripsiController.text.trim(),
        'tenggat':
            '${tanggalTenggat!.year.toString().padLeft(4, '0')}-'
            '${tanggalTenggat!.month.toString().padLeft(2, '0')}-'
            '${tanggalTenggat!.day.toString().padLeft(2, '0')}',
        'status': 'Belum Dikerjakan',
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Tugas berhasil ditambahkan'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan tugas: $e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          sedangMenyimpan = false;
        });
      }
    }
  }

  @override
  void dispose() {
    judulController.dispose();
    deskripsiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  prefixIcon: Icon(Icons.assignment),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul tugas wajib diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi Tugas',
                  prefixIcon: Icon(Icons.description),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              DropdownButtonFormField<int>(
                value: mataKuliahTerpilih,
                decoration: const InputDecoration(
                  labelText: 'Pilih Mata Kuliah',
                  prefixIcon: Icon(Icons.book),
                  border: OutlineInputBorder(),
                ),
                items: daftarMataKuliah.map((mk) {
                  return DropdownMenuItem<int>(
                    value: mk['id'] as int,
                    child: Text(mk['nama_mk']),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    mataKuliahTerpilih = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Mata kuliah wajib dipilih';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: pilihTanggal,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  tanggalTenggat == null
                      ? 'Pilih Tanggal Tenggat'
                      : '${tanggalTenggat!.day}/'
                        '${tanggalTenggat!.month}/'
                        '${tanggalTenggat!.year}',
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed:
                    sedangMenyimpan ? null : simpanTugas,
                icon: const Icon(Icons.save),
                label: Text(
                  sedangMenyimpan
                      ? 'Menyimpan...'
                      : 'Simpan Tugas',
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

