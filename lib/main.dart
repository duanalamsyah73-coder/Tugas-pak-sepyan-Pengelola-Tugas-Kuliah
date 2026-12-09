
import 'package:flutter/material.dart';
import 'views/halaman_utama.dart';

void main() {
  runApp(const AplikasiTugas());
}

class AplikasiTugas extends StatelessWidget {
  const AplikasiTugas({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pengelola Tugas Kuliah',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B87),
        ),
        useMaterial3: true,
      ),
      home: const HalamanUtama(),
    );
  }
}
