
import 'package:flutter/material.dart';
import 'daftar_tugas.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  void bukaDaftarTugas(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const DaftarTugas(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Pengelola Tugas',
          style: TextStyle(
            color: Color(0xFF243B53),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(
              Icons.assignment,
              color: Color(0xFF176B87),
            ),
            tooltip: 'Daftar Tugas',
            onPressed: () => bukaDaftarTugas(context),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Halo, Mahasiswa! 👋',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: Color(0xFF243B53),
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Yuk, selesaikan tugas kuliahmu hari ini.',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Ringkasan Tugas',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF243B53),
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                _kartuRingkasan(
                  'Total',
                  '12',
                  Icons.assignment,
                  Colors.blue,
                ),
                const SizedBox(width: 10),
                _kartuRingkasan(
                  'Belum Selesai',
                  '7',
                  Icons.pending_actions,
                  Colors.orange,
                ),
                const SizedBox(width: 10),
                _kartuRingkasan(
                  'Selesai',
                  '5',
                  Icons.check_circle,
                  Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 28),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tugas Terbaru',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF243B53),
                  ),
                ),

                TextButton(
                  onPressed: () => bukaDaftarTugas(context),
                  child: const Text('Lihat Semua'),
                ),
              ],
            ),

            const SizedBox(height: 10),

            _kartuTugas(
              'Membuat Laporan Flutter',
              'Pemrograman Mobile',
              '12 Desember 2026',
              'Proses',
              Colors.orange,
            ),

            _kartuTugas(
              'Membuat Diagram UML',
              'Analisis Sistem',
              '14 Desember 2026',
              'Belum',
              Colors.red,
            ),

            _kartuTugas(
              'Menyelesaikan Database',
              'Basis Data',
              '10 Desember 2026',
              'Selesai',
              Colors.green,
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () => bukaDaftarTugas(context),
                icon: const Icon(Icons.list_alt),
                label: const Text('Buka Daftar Tugas'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF176B87),
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _kartuRingkasan(
    String judul,
    String jumlah,
    IconData ikon,
    Color warna,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 5,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(ikon, color: warna, size: 28),
            const SizedBox(height: 10),
            Text(
              jumlah,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              judul,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuTugas(
    String judul,
    String mataKuliah,
    String deadline,
    String status,
    Color warna,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            judul,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 7),

          Text(
            mataKuliah,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_today,
                      size: 14,
                      color: Colors.grey,
                    ),
                    const SizedBox(width: 5),
                    Flexible(
                      child: Text(
                        deadline,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: warna.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: warna,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
