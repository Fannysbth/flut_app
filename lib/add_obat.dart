import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'home.dart';
import 'profil.dart';
import 'HistorisPage.dart';

class TambahObatPage extends StatefulWidget {
  const TambahObatPage({super.key});

  @override
  State<TambahObatPage> createState() => _TambahObatPageState();
}

class _TambahObatPageState extends State<TambahObatPage> {
  String frekuensi = "Harian";
  bool setelahMakan = false;
  bool sebelumMakan = false;
  bool harusHabis = false;
  List<TimeOfDay> waktuMinum = []; // JANGAN gunakan 'late'
  final TextEditingController kaliController = TextEditingController();
  File? fotoObat;
  final ImagePicker _picker = ImagePicker();

  Future<void> pilihFoto() async {
    final XFile? image = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (image != null) {
      setState(() {
        fotoObat = File(image.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "Tambah Obat",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _cardDetailObat(),
            const SizedBox(height: 16),
            _cardInstruksi(),
            const SizedBox(height: 24),
            _buttonSimpan(),
            const SizedBox(height: 8),
            _buttonKembali(),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfilePage()),
            );
          } else if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HistorisPage()),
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

  Widget _cardDetailObat() {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: Color(0xFF6C63FF),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Detail Obat",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text("Nama Obat"),
            const TextField(decoration: InputDecoration(hintText: "Obat a")),
            const SizedBox(height: 12),
            const Text("Dosis Obat"),
            const TextField(decoration: InputDecoration(hintText: "10 mg")),
            const SizedBox(height: 12),
            const Text("Foto Obat"),
            const SizedBox(height: 8),
            InkWell(
              onTap: pilihFoto,
              child: Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: fotoObat == null
                    ? Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Icon(
                            Icons.camera_alt,
                            size: 40,
                            color: Color(0xFF5B61F6),
                          ),
                          SizedBox(height: 8),
                          Text("Tambah Foto",
                              style: TextStyle(color: Colors.grey)),
                        ],
                      )
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.file(
                          fotoObat!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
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
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(
          color: Color(0xFF6C63FF),
          width: 1.5,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Instruksi dan Jadwal",
                style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text("Dosis sekali minum"),
            const TextField(
                decoration: InputDecoration(hintText: "1 sendok makan")),
            const SizedBox(height: 12),
            const Text("Frekuensi"),
            DropdownButtonFormField<String>(
              value: frekuensi,
              items: ["Harian", "Mingguan", "Bulanan"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (v) => setState(() => frekuensi = v!),
            ),
            const SizedBox(height: 12),
            const Text("Waktu Minum Obat"),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () async {
                final TimeOfDay? picked = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (picked != null) {
                  setState(() {
                    waktuMinum.add(picked);
                  });
                }
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.resolveWith((states) {
                  if (states.contains(MaterialState.hovered)) {
                    return const Color(0xFF6C63FF);
                  }
                  return Colors.grey.shade300;
                }),
                foregroundColor: MaterialStateProperty.resolveWith((states) {
                  if (states.contains(MaterialState.hovered)) {
                    return Colors.white;
                  }
                  return Colors.black;
                }),
                shape: WidgetStateProperty.all(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                padding: WidgetStateProperty.all(
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              icon: const Icon(Icons.add),
              label: const Text("Tambah Waktu"),
            ),
            const SizedBox(height: 8),
            if (waktuMinum.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(waktuMinum.length, (index) {
                  final time = waktuMinum[index];
                  final text = time.format(context);

                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6C63FF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          text,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              waktuMinum.removeAt(index);
                            });
                          },
                          child: const Icon(
                            Icons.close,
                            size: 16,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            const SizedBox(height: 12),
            Row(
              children: [
                Checkbox(
                  value: harusHabis,
                  onChanged: (v) => setState(() => harusHabis = v!),
                ),
                const Text("Harus habis"),
                const SizedBox(width: 12),
                SizedBox(
                  width: 50,
                  child: TextField(
                    controller: kaliController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      isDense: true,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                const Text("kali konsumsi"),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: setelahMakan,
                  onChanged: (v) => setState(() => setelahMakan = v!),
                ),
                const Text("Sesudah makan"),
                const SizedBox(width: 12),
              ],
            ),
            Row(
              children: [
                Checkbox(
                  value: sebelumMakan,
                  onChanged: (v) => setState(() => sebelumMakan = v!),
                ),
                const Text("Sebelum makan"),
                const SizedBox(width: 12),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buttonSimpan() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF6C63FF),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: const Text(
          "Simpan",
          style: TextStyle(
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
      ),
    );
  }

  Widget _buttonKembali() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const HomePage()),
          );
        },
        child: const Text("Kembali"),
      ),
    );
  }
}