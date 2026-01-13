import 'package:flutter/material.dart';
import 'package:kebersihan/home_page.dart'; // Pastikan path import ini benar
import 'package:kebersihan/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Hapus banner DEBUG di sudut kanan atas
      debugShowCheckedModeBanner: false, 
      
      title: 'Peduli Kebersihan',
      theme: ThemeData(
        // Sesuaikan warna utama aplikasi Anda
        primarySwatch: Colors.green, 
      ),
      
      // Mengarahkan aplikasi untuk memulai di HomePage Anda
      home: LoginPage(), 
    );
  }
}

// Anda tidak perlu lagi class MyHomePage atau _MyHomePageState yang lama
// di dalam file main.dart ini.