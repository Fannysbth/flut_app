import 'package:flutter/material.dart';
import 'home.dart';
import 'profil.dart';
import 'HistorisPage.dart';

class KeteranganObatPage extends StatefulWidget {
  const KeteranganObatPage({super.key});

  @override
  State<KeteranganObatPage> createState() => _KeteranganObatPageState();
}

class _KeteranganObatPageState extends State<KeteranganObatPage> {
  int _currentIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Keterangan Obat',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _cardStatusObat(),
            const SizedBox(height: 16),
            _cardDetailObat(),
            const SizedBox(height: 16),
            _cardInstruksi(),
            const SizedBox(height: 24),
            _buttonKembali(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HistorisPage()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HomePage()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ProfilePage()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "Historis"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }

  Widget _cardStatusObat() {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFFACADAC)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: const BoxDecoration(
                color: Color(0xFF636AE8),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Status',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  'Sedang Di Konsumsi',
                  style: TextStyle(fontSize: 16, color: Color(0xFFACADAC)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardDetailObat() {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Detail Obat", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            const SizedBox(height: 12),
            _detailRow(label: "Nama Obat", value: "Obat A"),
            const SizedBox(height: 12),
            _detailRow(label: "Dosis Obat", value: "10 mg"),
            const SizedBox(height: 12),
            const Text("Foto Obat", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              height: 150,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFDCDCDC),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Center(
                child: Icon(Icons.photo, size: 40, color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cardInstruksi() {
    return Card(
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: Color(0xFF6C63FF), width: 1.5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Instruksi dan Jadwal", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22)),
            const SizedBox(height: 12),
            _detailRow(label: "Dosis sekali minum", value: "1 sendok makan"),
            const SizedBox(height: 12),
            _detailRow(label: "Frekuensi", value: "Harian"),
            const SizedBox(height: 12),
            _detailRow(label: "Waktu Minum Obat", value: "08:00, 13:00"),
            const SizedBox(height: 12),
            _detailRow(label: "Harus habis", value: "20 kali konsumsi"),
            const SizedBox(height: 12),
            _detailRow(label: "Sesudah makan", value: "Ya"),
            const SizedBox(height: 12),
            _detailRow(label: "Sebelum makan", value: "Tidak"),
          ],
        ),
      ),
    );
  }

  Widget _detailRow({required String label, required String value}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
        Text(value, style: const TextStyle(fontSize: 16, color: Color(0xFFACADAC))),
      ],
    );
  }

  Widget _buttonKembali() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const HistorisPage()),
          );
        },
        child: const Text("Kembali"),
      ),
    );
  }
}
