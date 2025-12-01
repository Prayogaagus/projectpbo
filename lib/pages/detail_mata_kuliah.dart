import 'package:flutter/material.dart';
import '../models/matakuliah.dart';
import '../models/mahasiswa.dart';
import '../database_helper.dart';

class MataKuliahDetailPage extends StatefulWidget {
  const MataKuliahDetailPage({super.key});

  @override
  State<MataKuliahDetailPage> createState() => _MataKuliahDetailPageState();
}

class _MataKuliahDetailPageState extends State<MataKuliahDetailPage> {
  late MataKuliah _matkul;
  late Future<List<Mahasiswa>> _mahasiswaFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _matkul = ModalRoute.of(context)!.settings.arguments as MataKuliah;
    _mahasiswaFuture = _matkul.daftarMahasiswa;
  }

  void _refresh() async {
  final data = await _matkul.daftarMahasiswa;
  setState(() {
    _mahasiswaFuture = Future.value(data);
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_matkul.getNamaMatkul()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dosen: ${_matkul.getDosen()}',
                      style: const TextStyle(fontSize: 16),
                    ),
                    Text(
                      'SKS: ${_matkul.getSks()}',
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Daftar Mahasiswa',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, color: Colors.indigo),
                  onPressed: () async {
                    final result = await Navigator.pushNamed(
                      context,
                      '/add-mahasiswa',
                      arguments: _matkul,
                    );
                    if (result == true) _refresh();
                  },
                ),
              ],
            ),
            const Divider(),
            Expanded(
              child: FutureBuilder<List<Mahasiswa>>(
                future: _mahasiswaFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(child: Text('Belum ada mahasiswa'));
                  }

                  return ListView.builder(
                    itemCount: snapshot.data!.length,
                    itemBuilder: (context, i) {
                      final mhs = snapshot.data![i];
                      return ListTile(
                        title: Text(mhs.nama),
                        subtitle: Text(
                          'NIM: ${mhs.nim} • Semester ${mhs.semester}',
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.orange),
                              onPressed: () async {
                                final result = await Navigator.pushNamed(
                                  context,
                                  '/edit-mahasiswa',
                                  arguments: {
                                    'matkul': _matkul,
                                    'mahasiswa': mhs,
                                  },
                                );
                                if (result == true) _refresh();
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await DatabaseHelper.instance
                                    .deleteMahasiswa(mhs.id!);
                                _refresh();
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
