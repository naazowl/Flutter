import 'package:flutter/material.dart';

void main() {
  runApp(const HomePage());
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.green[800],
          leading: const Icon(Icons.home),
          title: const Text('Flutter Layout'),
        ),

        // YANG DIMODIFIKASI
        body: Container(
          margin: const EdgeInsets.all(10.0), // CODE BARU UNTUK MENGATUR MARGIN
          child: Column(
            children: <Widget>[
              Row(
                children: const <Widget>[
                  Icon(Icons.archive),
                  Text(
                    'Artikel Terbaru',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                ],
              ),
              Card(
                child: Column(
                  children: <Widget>[
                    Image.network(
  'https://images.unsplash.com/photo-1596701062351-8c2c14d1fdd0?w=500',
  height: 200, // Tambahkan tinggi maksimal (misal 200 pixel)
  width: double.infinity, // Agar lebar gambar mengikuti lebar kartu
  fit: BoxFit.cover, // Agar gambar terpotong rapi di dalam kotak
),
                    const Text('Candi Borobudur'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}