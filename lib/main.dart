import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ==========================
// MODEL PENCAPAIAN
// ==========================
class Pencapaian {
  final String mataKuliah;
  final String nilai;
  final int semester;

  Pencapaian({
    required this.mataKuliah,
    required this.nilai,
    required this.semester,
  });
}

// ==========================
// MODEL MAHASISWA
// ==========================
class Mahasiswa {
  final String nim;
  final String nama;
  final String jurusan;
  final String email;
  final String foto;

  final List<Pencapaian> pencapaian;

  Mahasiswa({
    required this.nim,
    required this.nama,
    required this.jurusan,
    required this.email,
    required this.foto,
    required this.pencapaian,
  });
}

// ==========================
// DATA MAHASISWA
// ==========================
final List<Mahasiswa> daftarMahasiswa = [
  Mahasiswa(
    nim: '23.11.0001',
    nama: 'Agit Maulana',
    jurusan: 'Informatika',
    email: 'agit@gmail.com',
    foto: 'assets/images/agit.jpg',
    pencapaian: [
      Pencapaian(mataKuliah: 'Pemrograman Mobile', nilai: 'A', semester: 4),
      Pencapaian(mataKuliah: 'Pemrograman Web', nilai: 'A', semester: 3),
      Pencapaian(mataKuliah: 'Basis Data', nilai: 'B+', semester: 3),
      Pencapaian(
        mataKuliah: 'Algoritma dan Struktur Data',
        nilai: 'A',
        semester: 2,
      ),
      Pencapaian(mataKuliah: 'Sistem Operasi', nilai: 'B+', semester: 2),
    ],
  ),

  Mahasiswa(
    nim: '23.11.0002',
    nama: 'Eki Ainun Najib',
    jurusan: 'Informatika',
    email: 'eki@gmail.com',
    foto: 'assets/images/eki.jpg',
    pencapaian: [
      Pencapaian(mataKuliah: 'Pemrograman Mobile', nilai: 'A', semester: 4),
      Pencapaian(mataKuliah: 'Kecerdasan Buatan', nilai: 'A', semester: 4),
      Pencapaian(mataKuliah: 'Basis Data', nilai: 'A-', semester: 3),
      Pencapaian(mataKuliah: 'Pemrograman Web', nilai: 'B+', semester: 3),
      Pencapaian(mataKuliah: 'Matematika Diskrit', nilai: 'A', semester: 2),
    ],
  ),

  Mahasiswa(
    nim: '23.11.0003',
    nama: 'Prakas Leon Dewanata',
    jurusan: 'Informatika',
    email: 'prakas@gmail.com',
    foto: 'assets/images/prakas.jpg',
    pencapaian: [
      Pencapaian(mataKuliah: 'Pemrograman Mobile', nilai: 'A-', semester: 4),
      Pencapaian(mataKuliah: 'Jaringan Komputer', nilai: 'A', semester: 3),
      Pencapaian(mataKuliah: 'Basis Data', nilai: 'B+', semester: 3),
      Pencapaian(
        mataKuliah: 'Algoritma dan Struktur Data',
        nilai: 'A',
        semester: 2,
      ),
      Pencapaian(mataKuliah: 'Pemrograman Dasar', nilai: 'A', semester: 1),
    ],
  ),
];

ImageProvider getImageProvider(String path) {
  if (path.startsWith('http://') || path.startsWith('https://')) {
    return NetworkImage(path);
  }
  return AssetImage(path);
}

// ==========================
// APLIKASI UTAMA
// ==========================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Informasi Mahasiswa',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),

      home: const HalamanMahasiswa(),
    );
  }
}

// ==========================
// HALAMAN DAFTAR MAHASISWA
// ==========================
class HalamanMahasiswa extends StatelessWidget {
  const HalamanMahasiswa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Informasi Mahasiswa',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),

        itemCount: daftarMahasiswa.length,

        itemBuilder: (context, index) {
          final mahasiswa = daftarMahasiswa[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),

            child: ListTile(
              contentPadding: const EdgeInsets.all(12),

              leading: CircleAvatar(
                radius: 30,
                backgroundImage: getImageProvider(mahasiswa.foto),
                onBackgroundImageError: (_, __) {},
                child: const Icon(Icons.person),
              ),

              title: Text(
                mahasiswa.nama,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),

              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  const SizedBox(height: 5),

                  Text('NIM: ${mahasiswa.nim}'),

                  Text(mahasiswa.jurusan),
                ],
              ),

              trailing: const Icon(Icons.arrow_forward_ios, size: 18),

              onTap: () {
                Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) => DetailMahasiswa(mahasiswa: mahasiswa),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// ==========================
// HALAMAN DETAIL MAHASISWA
// ==========================
class DetailMahasiswa extends StatelessWidget {
  final Mahasiswa mahasiswa;

  const DetailMahasiswa({super.key, required this.mahasiswa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Mahasiswa')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // FOTO
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: getImageProvider(mahasiswa.foto),
                onBackgroundImageError: (_, __) {},
                child: const Icon(Icons.person, size: 60),
              ),
            ),

            const SizedBox(height: 20),

            // NAMA
            Center(
              child: Text(
                mahasiswa.nama,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // INFORMASI MAHASISWA
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      'Informasi Pribadi',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text('NIM: ${mahasiswa.nim}'),

                    const SizedBox(height: 8),

                    Text('Jurusan: ${mahasiswa.jurusan}'),

                    const SizedBox(height: 8),

                    Text('Email: ${mahasiswa.email}'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // JUDUL PENCAPAIAN
            const Text(
              'Pencapaian Akademik',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            // DAFTAR PENCAPAIAN
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              itemCount: mahasiswa.pencapaian.length,

              itemBuilder: (context, index) {
                final data = mahasiswa.pencapaian[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),

                  child: ListTile(
                    leading: CircleAvatar(child: Text(data.nilai)),

                    title: Text(
                      data.mataKuliah,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                    subtitle: Text('Semester ${data.semester}'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
