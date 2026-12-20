import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8F0),
      appBar: AppBar(
        title: const Text('Tentang Kami'),
        backgroundColor: const Color(0xFF795548),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            const SizedBox(height: 25),
            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFE8C9AE),
              child: Icon(
                Icons.cake,
                size: 60,
                color: Color(0xFF795548),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Honey & Cakery',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF5D4037),
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              'Sweet Moments, Made with Love',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              'Honey & Cakery merupakan toko bakery '
              'yang menghadirkan berbagai pilihan pastry, '
              'donat, cupcake, dan kue ulang tahun. '
              'Kami menghadirkan pilihan produk untuk '
              'menemani berbagai momen spesial.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.7,
              ),
            ),
            const SizedBox(height: 30),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.store, color: Colors.brown),
              title: Text('Nama Toko'),
              subtitle: Text('Honey & Cakery'),
            ),
            const ListTile(
              leading: Icon(Icons.cake, color: Colors.brown),
              title: Text('Produk'),
              subtitle: Text('Pastry, Donuts, Cupcake, Birthday Cake'),
            ),
            const ListTile(
              leading: Icon(Icons.language, color: Colors.brown),
              title: Text('Website'),
              subtitle: SelectableText(
                'https://honeyandcakery.blogspot.com/',
              ),
            ),
          ],
        ),
      ),
    );
  }
}