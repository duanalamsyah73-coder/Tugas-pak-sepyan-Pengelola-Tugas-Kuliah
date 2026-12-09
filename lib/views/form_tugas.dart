
import 'package:flutter/material.dart';

class FormTugas extends StatefulWidget {
  const FormTugas({super.key});

  @override
  State<FormTugas> createState() => _FormTugasState();
}

class _FormTugasState extends State<FormTugas> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController judulController = TextEditingController();
  final TextEditingController deadlineController = TextEditingController();

  String? mataKuliah;
  String status = 'Belum';

  final List<String> daftarMataKuliah = [
    'Pemrograman Mobile',
    'Analisis Sistem',
    'Basis Data',
  ];

  Future<void> pilihTanggal() async {
    final tanggal = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (tanggal != null) {
      setState(() {
        deadlineController.text =
            '${tanggal.day.toString().padLeft(2, '0')}/'
            '${tanggal.month.toString().padLeft(2, '0')}/'
            '${tanggal.year}';
      });
    }
  }

  void simpanTugas() {
  if (_formKey.currentState!.validate()) {
    final dataTugas = <String, String>{
      'judul': judulController.text.trim(),
      'mataKuliah': mataKuliah!,
      'deadline': deadlineController.text,
      'status': status,
    };

    Navigator.pop(context, dataTugas);
  }
}

  @override
  void dispose() {
    judulController.dispose();
    deadlineController.dispose();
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Form Tugas Kuliah',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Masukkan informasi tugas yang ingin ditambahkan.',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),

              const Text(
                'Nama Tugas',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: judulController,
                decoration: const InputDecoration(
                  hintText: 'Contoh: Membuat aplikasi Flutter',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.assignment),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama tugas tidak boleh kosong';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              const Text(
                'Mata Kuliah',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: mataKuliah,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.book),
                  hintText: 'Pilih mata kuliah',
                ),
                items: daftarMataKuliah.map((matkul) {
                  return DropdownMenuItem(
                    value: matkul,
                    child: Text(matkul),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    mataKuliah = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Pilih mata kuliah terlebih dahulu';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              const Text(
                'Deadline',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: deadlineController,
                readOnly: true,
                onTap: pilihTanggal,
                decoration: const InputDecoration(
                  hintText: 'Pilih tanggal deadline',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_month),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Tanggal deadline harus dipilih';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),
              const Text(
                'Status Tugas',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: status,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.flag),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Belum',
                    child: Text('Belum Dikerjakan'),
                  ),
                  DropdownMenuItem(
                    value: 'Proses',
                    child: Text('Sedang Dikerjakan'),
                  ),
                  DropdownMenuItem(
                    value: 'Selesai',
                    child: Text('Selesai'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      status = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: simpanTugas,
                  icon: const Icon(Icons.save),
                  label: const Text('Simpan Tugas'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
