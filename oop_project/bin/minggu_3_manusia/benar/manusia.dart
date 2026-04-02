class Manusia {
  String? _nama;
  String? _jenisKelamin;

  Manusia(String nama, String jenisKelamin) {
    this._nama = nama;
    this._jenisKelamin = jenisKelamin;
  }

  Manusia.pria(String nama) {
    this._nama = nama;
    this._jenisKelamin = 'L';
  }

  Manusia.wanita(String nama) {
    this._nama = nama;
    this._jenisKelamin = 'P';
  }

  String _panggilan() {
    return this._jenisKelamin == 'L' ? 'Pak' : 'Bu';
  }

  void berjalan() {
    print("${this._panggilan()} ${this._nama} sedang berjalan");
  }

  void berlari() {
    print("${this._panggilan()} ${this._nama} sedang berlari");
  }
}