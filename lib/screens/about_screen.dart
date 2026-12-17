import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Aplikasi'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 44,
              child: Icon(Icons.menu_book_rounded, size: 48),
            ),
            SizedBox(height: 16),
            Text(
              'PustakaKu v1.0.0',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('Aplikasi Pencatat Koleksi & Peminjaman Buku'),
            Divider(height: 32),
            ListTile(
              leading: Icon(Icons.person),
              title: Text('Pengembang'),
              subtitle: Text('Jalaludin - 701240058'),
            ),
            ListTile(
              leading: Icon(Icons.school),
              title: Text('Mata Kuliah'),
              subtitle: Text('Pemrograman Mobile (SI 5) - UIN STS Jambi'),
            ),
            ListTile(
              leading: Icon(Icons.storage),
              title: Text('Penyimpanan Data'),
              subtitle: Text('SQLite Lokal & Provider State Management'),
            ),
          ],
        ),
      ),
    );
  }
}
