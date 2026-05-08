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
      title: 'Custom Theme Example',
      // Menggunakan tema kustom yang telah dibuat di bawah
      theme: customTheme(), 
      home: const HomePage(),
    );
  }
}

// Fungsi untuk membuat tema kustom (Berdasarkan foto image_a214b3.jpg dan image_a21476.jpg)
ThemeData customTheme() {
  return ThemeData(
    primaryColor: Colors.blue, // Warna aksen
    scaffoldBackgroundColor: Colors.white, // Warna latar belakang
    
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        fontSize: 24, 
        fontWeight: FontWeight.bold, 
        color: Colors.blue, // Saya sesuaikan agar berwarna biru seperti judul sebelumnya
      ),
      bodyLarge: TextStyle(
        fontSize: 16, 
        color: Colors.black87, // Gaya teks untuk konten
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, // Warna tombol diangkat
        foregroundColor: Colors.white, // Warna teks tombol
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), 
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 24), // Padding tombol
      ),
    ),

    colorScheme: ColorScheme.fromSwatch().copyWith(
      secondary: Colors.orange, // Warna sekunder
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Custom Theme Example'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Welcome to Custom Theme Example',
              // Menggunakan gaya teks judul dari tema kustom
              style: Theme.of(context).textTheme.displayLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              // Menggunakan tombol diangkat dengan gaya dari tema kustom
              onPressed: () {
                // Handle button tap
              },
              child: const Text('Press Me'),
            ),
          ],
        ),
      ),
    );
  }
}