class Manusia {
  String? nama;
  String? jenisKelamin;

  // Konstruktor Standar
  Manusia(this.nama, this.jenisKelamin);

  // Named Constructor untuk Pria
  Manusia.pria(this.nama) {
    this.jenisKelamin = 'L';
  }

  // Named Constructor untuk Wanita
  Manusia.wanita(this.nama) {
    this.jenisKelamin = 'P';
  }

  String panggilan() {
    return this.jenisKelamin == 'L' ? 'Pak' : 'Bu';
  }

  void berjalan() {
    print("${this.panggilan()} ${this.nama} sedang berjalan");
  }

  void berlari() {
    print("${this.panggilan()} ${this.nama} sedang berlari");
  }
}