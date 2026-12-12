
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class TambahMataKuliahScreen extends StatefulWidget {
  const TambahMataKuliahScreen({super.key});

  @override
  State<TambahMataKuliahScreen> createState() =>
      _TambahMataKuliahScreenState();
}

class _TambahMataKuliahScreenState
    extends State<TambahMataKuliahScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController namaController =
      TextEditingController();

  final TextEditingController dosenController =
      TextEditingController();

  bool sedangMenyimpan = false;

  Future<void> simpanMataKuliah() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      sedangMenyimpan = true;
    });

    try {
      await DatabaseHelper.instance.tambahMataKuliah({
        'nama_mk': namaController.text.trim(),
        'dosen': dosenController.text.trim(),
        'created_at': DateTime.now().toIso8601String(),
      });

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mata kuliah berhasil ditambahkan'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan: $e')),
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
    namaController.dispose();
    dosenController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Mata Kuliah'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.menu_book,
                size: 70,
                color: Colors.indigo,
              ),

              const SizedBox(height: 25),

              TextFormField(
                controller: namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mata Kuliah',
                  hintText: 'Contoh: Pemrograman Mobile',
                  prefixIcon: Icon(Icons.book),
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama mata kuliah wajib diisi';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: dosenController,
                decoration: const InputDecoration(
                  labelText: 'Nama Dosen',
                  hintText: 'Masukkan nama dosen',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed:
                    sedangMenyimpan ? null : simpanMataKuliah,
                icon: const Icon(Icons.save),
                label: Text(
                  sedangMenyimpan
                      ? 'Menyimpan...'
                      : 'Simpan Mata Kuliah',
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
