import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/matakuliah.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<MataKuliah> _mataKuliahList = [];

  @override
  void initState() {
    super.initState();
    _refreshList();
  }

  Future<void> _refreshList() async {
    final list = await DatabaseHelper.instance.getAllMataKuliah();
    setState(() => _mataKuliahList = list);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Mata Kuliah'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              final result = await Navigator.pushNamed(context, '/add-matkul');
              if (result == true) _refreshList();
            },
          ),
        ],
      ),
      body: _mataKuliahList.isEmpty
          ? const Center(
              child: Text(
                'Belum ada mata kuliah.\nTekan + untuk menambah.',
                textAlign: TextAlign.center,
              ),
            )
          : ListView.builder(
              itemCount: _mataKuliahList.length,
              itemBuilder: (context, index) {
                final matkul = _mataKuliahList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(matkul.getNamaMatkul()),
                    subtitle: Text(
                      '${matkul.getDosen()} • ${matkul.getSks()} SKS',
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () async {
                      await Navigator.pushNamed(
                        context,
                        '/detail-matkul',
                        arguments: matkul,
                      );
                      _refreshList(); // refresh kalau ada perubahan
                    },
                  ),
                );
              },
            ),
    );
  }
}
