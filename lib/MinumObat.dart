import 'package:flutter/material.dart';
import 'home.dart';
import 'profil.dart';
import 'HistorisPage.dart';

class MinumObatPage extends StatefulWidget {
  const MinumObatPage({super.key});

  @override
  State<MinumObatPage> createState() => _MinumObatPageState();
}

class _MinumObatPageState extends State<MinumObatPage> {
  int _currentIndex = 1;
  int _currentPage = 0;
  bool _showNotification = false;
  late PageController _pageController;

@override
void initState() {
  super.initState();
  _pageController = PageController(
    initialPage: _currentPage,
    viewportFraction: 0.85,
  );
}

@override
void dispose() {
  _pageController.dispose();
  super.dispose();
}

  
  // Data dummy obat
  final List<Map<String, dynamic>> _obatList = [
    {
      'nama': 'Amoxicillin',
      'dosis': '1 tablet',
      'waktu': '08:00',
      'catatan': 'After Meal',
      'warna': const Color(0xFF636AE8),
      'gambar': Color(0xFFDCDCDC),
      'status': 'belum' // bisa: 'belum', 'skip', 'sudah'
    },
    {
      'nama': 'Paracetamol',
      'dosis': '½ tablet',
      'waktu': '12:00',
      'catatan': 'Before Meal',
      'warna': const Color(0xFF4CAF50),
      'gambar': Color(0xFFC8E6C9),
      'status': 'belum'
    },
    {
      'nama': 'Vitamin C',
      'dosis': '1 kapsul',
      'waktu': '18:00',
      'catatan': 'After Meal',
      'warna': const Color(0xFFFF9800),
      'gambar': Color(0xFFFFE0B2),
      'status': 'belum'
    },
    {
      'nama': 'Antasida',
      'dosis': '2 sendok',
      'waktu': '20:00',
      'catatan': 'Before Sleep',
      'warna': const Color(0xFF9C27B0),
      'gambar': Color(0xFFE1BEE7),
      'status': 'belum'
    },
  ];

@override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(
      automaticallyImplyLeading: false,
      title: const Text(
        "Minum Obat",
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 24,
        ),
      ),
      centerTitle: true,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 1,
    ),
    body: Stack(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },
                  itemCount: _obatList.length,
                  itemBuilder: (context, index) {
                    final obat = _obatList[index];
                    return GestureDetector(
                      onHorizontalDragEnd: (details) {
                        if (details.primaryVelocity! > 0) {
                          _markAsTaken(index);
                        } else if (details.primaryVelocity! < 0) {
                          _showSkipNotification(index);
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 70),
                        decoration: ShapeDecoration(
                          color: Colors.white,
                          shape: RoundedRectangleBorder(
                            side: const BorderSide(width: 1, color: Color(0xFFACADAC)),
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Gambar obat
                            Container(
                              width: double.infinity,
                              height: 330,
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: ShapeDecoration(
                                color: obat['gambar'] as Color,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Gambar\n${obat['nama']}',
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.black54,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),

                            // Nama obat
                            Text(
                              obat['nama'],
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 8),

                            // Dosis dan catatan
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  obat['dosis'],
                                  style: const TextStyle(
                                    color: Color(0xFFACADAC),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(width: 1, height: 20, color: const Color(0xFFACADAC)),
                                const SizedBox(width: 10),
                                Text(
                                  obat['catatan'],
                                  style: const TextStyle(
                                    color: Color(0xFFACADAC),
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 10),

                            // Waktu dengan icon jam
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.access_time_filled, color: obat['warna'] as Color, size: 24),
                                const SizedBox(width: 8),
                                Text(
                                  '${obat['waktu']}',
                                  style: TextStyle(
                                    color: obat['warna'] as Color,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // Tombol Skip dan Sudah
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => _showSkipNotification(index),
                                    child: Container(
                                      height: 42,
                                      margin: const EdgeInsets.only(right: 8),
                                      decoration: ShapeDecoration(
                                        color: Colors.white,
                                        shape: RoundedRectangleBorder(
                                          side: const BorderSide(width: 2, color: Color(0xFFF0F0EF)),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Skip',
                                          style: TextStyle(
                                            color: Colors.black,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => _markAsTaken(index),
                                    child: Container(
                                      height: 42,
                                      margin: const EdgeInsets.only(left: 8),
                                      decoration: ShapeDecoration(
                                        color: const Color(0xFF636AE8),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Sudah',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),

        // Bottom Navigation Bar
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: Container(
              width: double.infinity,
              height: 69,
              decoration: const ShapeDecoration(
                shape: RoundedRectangleBorder(
                  side: BorderSide(
                    width: 1,
                    strokeAlign: BorderSide.strokeAlignCenter,
                    color: Color(0xFFDCDCDC),
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // Historis
                  _buildBottomNavItem(
                    icon: Icons.history,
                    label: 'Historis',
                    isActive: false,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HistorisPage()),
                      );
                    },
                  ),
                  
                  // Home
                  _buildBottomNavItem(
                    icon: Icons.home,
                    label: 'Home',
                    isActive: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const HomePage()),
                      );
                    },
                  ),
                  
                  // Profil
                  _buildBottomNavItem(
                    icon: Icons.person,
                    label: 'Profil',
                    isActive: false,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfilePage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          
          // Notifikasi Popup (muncul saat skip)
          if (_showNotification)
            Positioned.fill(
              child: Container(
                color: Colors.black54,
                child: Center(
                  child: _buildNotificationDialog(),
                ),
              ),
            ),
        ],
      ),
    );
  }
  
  // Widget untuk item bottom navigation
  Widget _buildBottomNavItem({
    required IconData icon,
    required String label,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 41,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isActive ? const Color(0xFF636AE8) : const Color(0xFFACADAC),
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: isActive ? const Color(0xFF636AE8) : const Color(0xFFACADAC),
                fontSize: 10,
                fontFamily: 'Inter',
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Widget untuk notifikasi popup
  Widget _buildNotificationDialog() {
    return Container(
      width: 350,
      height: 330,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            width: 1,
            color: Color(0xFFACADAC),
          ),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Apakah akan mengkonsumsinya lagi?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 24,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 23),
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Jika iya, anda akan diingatkan untuk mengkonsumsinya lagi 10 menit kemudian. Namun jika tidak, anda akan dianggap langsung selesai mengkonsumsinya',
                  textAlign: TextAlign.justify,
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 19,
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Tombol Tidak
              GestureDetector(
                onTap: () {
                  setState(() {
                    _showNotification = false;
                    // Tandai sebagai skip tanpa reminder
                    if (_currentPage < _obatList.length) {
                      _obatList[_currentPage]['status'] = 'skip';
                    }
                    // Otomatis pindah ke obat berikutnya
                    if (_currentPage < _obatList.length - 1) {
  _pageController.animateToPage(
    _currentPage + 1,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

                  });
                },
                child: Container(
                  width: 154,
                  height: 42,
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(
                        width: 3,
                        color: Color(0xFFF0F0EF),
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Tidak',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
              
              // Tombol Ya
              GestureDetector(
                onTap: () {
                  setState(() {
                    _showNotification = false;
                    // Tandai sebagai skip dengan reminder
                    if (_currentPage < _obatList.length) {
                      _obatList[_currentPage]['status'] = 'skip_reminder';
                    }
                    // Otomatis pindah ke obat berikutnya
                    if (_currentPage < _obatList.length - 1) {
  _pageController.animateToPage(
    _currentPage + 1,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}

                    // Tampilkan snackbar untuk reminder
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Anda akan diingatkan lagi 10 menit kemudian untuk ${_obatList[_currentPage]['nama']}',
                        ),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  });
                },
                child: Container(
                  width: 154,
                  height: 42,
                  decoration: ShapeDecoration(
                    color: const Color(0xFF636AE8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      'Ya',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  // Fungsi untuk menandai obat sebagai sudah diminum
  void _markAsTaken(int index) {
  setState(() {
    _obatList[index]['status'] = 'sudah';
  });

  // Geser ke card berikutnya kalau masih ada
  if (_currentPage < _obatList.length - 1) {
  _pageController.animateToPage(
    _currentPage + 1,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeInOut,
  );
}


  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('${_obatList[index]['nama']} telah ditandai sebagai sudah diminum'),
      duration: const Duration(seconds: 1),
    ),
  );
}

  
  // Fungsi untuk menampilkan notifikasi skip
  void _showSkipNotification(int index) {
    setState(() {
      _showNotification = true;
      _currentPage = index;
    });
  }
}