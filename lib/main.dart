import 'package:flutter/material.dart';

import 'pages/home_page.dart';
import 'pages/detail_mata_kuliah.dart';
import 'pages/add_matakuliah.dart';
import 'pages/add_edit_mahasiswa_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Manajemen Mata Kuliah',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/add-matkul': (context) => const AddMataKuliahPage(),
        '/detail-matkul': (context) => const MataKuliahDetailPage(),
        '/add-mahasiswa': (context) => const AddEditMahasiswaPage(),
        '/edit-mahasiswa': (context) => const AddEditMahasiswaPage(),
      },
    );
  }
}
