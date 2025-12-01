import 'package:flutter/material.dart';
import '../models/matakuliah.dart';
import '../models/mahasiswa.dart';
import '../database_helper.dart';

class AddEditMahasiswaPage extends StatefulWidget {
  const AddEditMahasiswaPage({super.key});

  @override
  State<AddEditMahasiswaPage> createState() => _AddEditMahasiswaPageState();
}

class _AddEditMahasiswaPageState extends State<AddEditMahasiswaPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _namaCtrl, _nimCtrl, _semesterCtrl;
  MataKuliah? _matkul;
  Mahasiswa? _existingMhs;
  bool _isEdit = false;

  @override
  void initState() {
    super.initState();
    _namaCtrl = TextEditingController();
    _nimCtrl = TextEditingController();
    _semesterCtrl = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments;

    if (args is MataKuliah) {
      // Mode tambah
      _matkul = args;
      _isEdit = false;
    } else if (args is Map<String, dynamic>) {
      // Mode edit
      _matkul = args['matkul'] as MataKuliah;
      _existingMhs = args['mahasiswa'] as Mahasiswa;
      _isEdit = true;

      _namaCtrl.text = _existingMhs!.nama;
      _nimCtrl.text = _existingMhs!.nim;
      _semesterCtrl.text = _existingMhs!.semester.toString();
    }
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nimCtrl.dispose();
    _semesterCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEdit ? 'Edit Mahasiswa' : 'Tambah Mahasiswa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(labelText: 'Nama'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: _nimCtrl,
                decoration: const InputDecoration(labelText: 'NIM'),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: _semesterCtrl,
                decoration: const InputDecoration(labelText: 'Semester'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v!.isEmpty || int.tryParse(v) == null ? 'Harus angka' : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    final mhs = Mahasiswa(
                      _namaCtrl.text,
                      _nimCtrl.text,
                      int.parse(_semesterCtrl.text),
                      id: _isEdit ? _existingMhs!.id : null,
                    );

                    if (_isEdit) {
                      await DatabaseHelper.instance
                          .updateMahasiswa(mhs, _matkul!.id);
                    } else {
                      await _matkul!.tambahMahasiswa(mhs);
                    }

                    if (!mounted) return;
                    Navigator.pop(context, true);
                  }
                },
                child: Text(_isEdit ? 'Update' : 'Simpan'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
