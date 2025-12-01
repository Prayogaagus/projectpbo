import 'mahasiswa.dart';
import '../database_helper.dart';

class MataKuliah {
  String id; // Unique ID for the course
  String _namaMatkul;
  String _dosen;
  int _sks;

  MataKuliah(this._namaMatkul, this._dosen, this._sks, {String? id})
      : id = id ?? DateTime.now().millisecondsSinceEpoch.toString();

  String getNamaMatkul() => _namaMatkul;
  String getDosen() => _dosen;
  int getSks() => _sks;

  set namaMatkul(String nama) => _namaMatkul = nama;
  set dosen(String dosen) => _dosen = dosen;
  set sks(int sks) => _sks = sks;

  Future<void> tampilkanInfo({bool isDetailed = false}) async {
    String info = 'Mata Kuliah: $_namaMatkul\nDosen: $_dosen\nSKS: $_sks';

    if (isDetailed) {
      info += '\nDaftar Mahasiswa:';

      final mahasiswaList =
          await DatabaseHelper.instance.getMahasiswaByMataKuliah(id);

      if (mahasiswaList.isEmpty) {
        info += '\n- Tidak ada mahasiswa terdaftar.';
      } else {
        for (var mhs in mahasiswaList) {
          info +=
              '\n- ${mhs.nama} (${mhs.nim}) - Semester ${mhs.semester}';
        }
      }
    }

    print(info);
  }

  Future<void> tambahMahasiswa(Mahasiswa mahasiswa) async {
    await DatabaseHelper.instance.insertMahasiswa(mahasiswa, id);
  }

  Future<List<Mahasiswa>> get daftarMahasiswa async {
    return await DatabaseHelper.instance.getMahasiswaByMataKuliah(id);
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'namaMatkul': _namaMatkul,
      'dosen': _dosen,
      'sks': _sks,
    };
  }

  factory MataKuliah.fromMap(Map<String, dynamic> map) {
    return MataKuliah(
      map['namaMatkul'],
      map['dosen'],
      map['sks'],
      id: map['id'],
    );
  }
}
