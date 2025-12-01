class Mahasiswa {
  int? id; // Tambahkan id untuk keperluan database
  String _nama;
  String _nim;
  int _semester;

  Mahasiswa(this._nama, this._nim, this._semester, {this.id});

  String get nama => _nama;
  String get nim => _nim;
  int get semester => _semester;

  set nama(String nama) => _nama = nama;
  set nim(String nim) => _nim = nim;
  set semester(int semester) => _semester = semester;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nama': _nama,
      'nim': _nim,
      'semester': _semester,
    };
  }

  factory Mahasiswa.fromMap(Map<String, dynamic> map) {
    return Mahasiswa(
      map['nama'],
      map['nim'],
      map['semester'],
      id: map['id'],
    );
  }
}
