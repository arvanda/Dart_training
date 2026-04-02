class Manusia {
  String? nama;
  String? jeniskelamin;

  Manusia(String nama, String jeniskelamin){
    this.nama = nama;
    this.jeniskelamin = jeniskelamin;
  }

  //konstruktor pria
  Manusia.pria(String nama){
    this.nama = nama;
    this.jeniskelamin = 'L';
  }
  //wanita
    Manusia.wanita(String nama){
    this.nama = nama;
    this.jeniskelamin = 'P';
  }

  void berjalan(){
    print("${this.jeniskelamin == 'L' ? 'pak' : 'bu'} ${this.nama} sedang berjalan");
  }
   void berlari(){
    print("${this.jeniskelamin == 'L' ? 'pak' : 'bu'} ${this.nama} sedang berlari");
  }
}