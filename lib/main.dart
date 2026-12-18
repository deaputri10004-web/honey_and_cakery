import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Mahasiswa',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
        fontFamily: 'Roboto',
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // Data mahasiswa
  final String nama = 'Dea Putri';
  final String nim = 'Isi NIM kamu';
  final String prodi = 'Sistem Informasi';
  final String fakultas = 'Isi nama fakultas';
  final String universitas = 'UIN Sulthan Thaha Saifuddin Jambi';
  final String mataKuliah = 'Mobile Programming';
  final String kelas = 'Isi kelas kamu';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil Mahasiswa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF795548),
        elevation: 3,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 25),

            // Foto atau avatar mahasiswa
            const CircleAvatar(
              radius: 65,
              backgroundColor: Color(0xFFE8C9AE),
              child: Icon(
                Icons.person,
                size: 75,
                color: Color(0xFF795548),
              ),
            ),

            const SizedBox(height: 15),

            // Nama mahasiswa
            Text(
              nama,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Mahasiswa Sistem Informasi',
              style: TextStyle(
                fontSize: 15,
                color: Colors.brown,
              ),
            ),

            const SizedBox(height: 25),

            // Kartu informasi mahasiswa
            Card(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              elevation: 4,
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Text(
                      'IDENTITAS MAHASISWA',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF795548),
                      ),
                    ),

                    const Divider(height: 25),

                    buildInfo(
                      Icons.badge,
                      'NIM',
                      nim,
                    ),

                    buildInfo(
                      Icons.school,
                      'Program Studi',
                      prodi,
                    ),

                    buildInfo(
                      Icons.account_balance,
                      'Fakultas',
                      fakultas,
                    ),

                    buildInfo(
                      Icons.location_city,
                      'Universitas',
                      universitas,
                    ),

                    buildInfo(
                      Icons.class_,
                      'Kelas',
                      kelas,
                    ),

                    buildInfo(
                      Icons.menu_book,
                      'Mata Kuliah',
                      mataKuliah,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Bagian tentang saya
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF0DFD0),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.favorite,
                    color: Color(0xFF795548),
                    size: 30,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Tentang Saya',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF5D4037),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Saya adalah mahasiswa Program Studi Sistem Informasi '
                    'yang memiliki ketertarikan pada teknologi informasi, '
                    'pemrograman, dan pengembangan aplikasi.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Tombol interaktif
            ElevatedButton.icon(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      title: const Text('Tentang Saya'),
                      content: Text(
                        'Halo! Nama saya $nama. '
                        'Saya mahasiswa $prodi di $universitas. '
                        'Saat ini saya sedang mempelajari '
                        '$mataKuliah menggunakan Flutter.',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text('Tutup'),
                        ),
                      ],
                    );
                  },
                );
              },
              icon: const Icon(Icons.person_outline),
              label: const Text('Lihat Profil Saya'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF795548),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 25,
                  vertical: 13,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // Footer
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              color: const Color(0xFF795548),
              child: const Column(
                children: [
                  Text(
                    'PROFIL MAHASISWA',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Mobile Programming - Flutter',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    '© 2026',
                    style: TextStyle(
                      color: Colors.white60,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget untuk menampilkan informasi mahasiswa
  Widget buildInfo(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFF795548),
            size: 23,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF4E342E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}