import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/matakuliah.dart';

class AddMataKuliahPage extends StatefulWidget {
  const AddMataKuliahPage({super.key});

  @override
  State<AddMataKuliahPage> createState() => _AddMataKuliahPageState();
}

class _AddMataKuliahPageState extends State<AddMataKuliahPage> {
  final _formKey = GlobalKey<FormState>();

  final _namaCtrl = TextEditingController();
  final _dosenCtrl = TextEditingController();
  final _sksCtrl = TextEditingController();

  @override
  void dispose() {
    _namaCtrl.dispose();
    _dosenCtrl.dispose();
    _sksCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tambah Mata Kuliah')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama Mata Kuliah',
                ),
                validator: (v) => v!.isEmpty ? 'Harus diisi' : null,
              ),
              TextFormField(
                controller: _dosenCtrl,
                decoration: const InputDecoration(
                  labelText: 'Dosen Pengampu',
                ),
                validator: (v) => v!.isEmpty ? 'Harus diisi' : null,
              ),
              TextFormField(
                controller: _sksCtrl,
                decoration: const InputDecoration(
                  labelText: 'Jumlah SKS',
                ),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v!.isEmpty || int.tryParse(v) == null ? 'Harus angka' : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final matkul = MataKuliah(
                      _namaCtrl.text,
                      _dosenCtrl.text,
                      int.parse(_sksCtrl.text),
                    );

                    await DatabaseHelper.instance.insertMataKuliah(matkul);

                    if (!mounted) return;
                    Navigator.pop(context, true);
                  }
                },
                child: const Text('Simpan Mata Kuliah'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
