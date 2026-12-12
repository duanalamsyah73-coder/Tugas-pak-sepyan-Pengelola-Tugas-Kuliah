
import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class EditTugasScreen extends StatefulWidget {
  final Map<String, dynamic> tugas;

  const EditTugasScreen({
    super.key,
    required this.tugas,
  });

  @override
  State<EditTugasScreen> createState() => _EditTugasScreenState();
}

class _EditTugasScreenState extends State<EditTugasScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController judulController;
  late TextEditingController deskripsiController;

  List<Map<String, dynamic>> mataKuliah = [];
  int? mataKuliahId;
  DateTime? tenggat;

  @override
  void initState() {
    super.initState();

    judulController = TextEditingController(
      text: widget.tugas['judul'] ?? '',
    );
    deskripsiController = TextEditingController(
      text: widget.tugas['deskripsi'] ?? '',
    );

    mataKuliahId = widget.tugas['mata_kuliah_id'];
    tenggat = DateTime.tryParse(widget.tugas['tenggat'] ?? '');

    muatMataKuliah();
  }

  Future<void> muatMataKuliah() async {
    final data = await DatabaseHelper.instance.getMataKuliah();

    if (!mounted) return;

    setState(() {
      mataKuliah = data;
    });
  }

  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: tenggat ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (tanggal != null) {
      setState(() {
        tenggat = tanggal;
      });
    }
  }

  Future<void> simpan() async {
    if (!_formKey.currentState!.validate()) return;

    if (mataKuliahId == null || tenggat == null) return;

    await DatabaseHelper.instance.updateTugas(
      widget.tugas['id'],
      {
        'mata_kuliah_id': mataKuliahId,
        'judul': judulController.text.trim(),
        'deskripsi': deskripsiController.text.trim(),
        'tenggat':
            '${tenggat!.year}-${tenggat!.month.toString().padLeft(2, '0')}-${tenggat!.day.toString().padLeft(2, '0')}',
        'status': widget.tugas['status'],
      },
    );

    if (!mounted) return;
    Navigator.pop(context, true);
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
      appBar: AppBar(title: const Text('Edit Tugas')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: judulController,
                decoration: const InputDecoration(
                  labelText: 'Judul Tugas',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.trim().isEmpty
                        ? 'Judul harus diisi'
                        : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: deskripsiController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: mataKuliahId,
                decoration: const InputDecoration(
                  labelText: 'Mata Kuliah',
                  border: OutlineInputBorder(),
                ),
                items: mataKuliah.map((mk) {
                  return DropdownMenuItem<int>(
                    value: mk['id'] as int,
                    child: Text(mk['nama_mk']),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    mataKuliahId = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: pilihTanggal,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  tenggat == null
                      ? 'Pilih Tenggat'
                      : '${tenggat!.day}-${tenggat!.month}-${tenggat!.year}',
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: simpan,
                child: const Text('Simpan Perubahan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
