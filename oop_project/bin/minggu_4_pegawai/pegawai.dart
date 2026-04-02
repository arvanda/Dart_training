// File: pegawai.dart
class Pegawai {
  /// PRIVATE PROPERTY
  /// Semua property berikut tidak dapat diubah nilainya dari luar class
  String _nama = "";
  String _jabatan = "";
  int _gajiPokok = 0;
  int _tunjangan = 0;
  int _potongan = 0;
  int _uangMakan = 0;
  int _uangTransport = 0;

  /// PUBLIC PROPERTY
  /// Property berikut diizinkan untuk diubah nilainya dari luar class
  int jumlahHariKerja = 0;

  /// PRIVATE CONSTRUCTOR
  /// Constructor ini tidak akan bisa digunakan untuk menginstansiasi
  /// objek Pegawai dari luar class
  Pegawai._({
    required String nama,
    required String jabatan,
    required int gajiPokok,
    required int tunjangan,
    required int potongan,
    required int uangMakan,
    required int uangTransport,
  }) {
    this._nama = nama;
    this._jabatan = jabatan;
    this._gajiPokok = gajiPokok > 0 ? gajiPokok : 0;
    this._tunjangan = tunjangan > 0 ? tunjangan : 0;
    this._potongan = potongan > 0 ? potongan : 0;
    this._uangMakan = uangMakan > 0 ? uangMakan : 0;
    this._uangTransport = uangTransport > 0 ? uangTransport : 0;
  }

  /// PUBLIC CONSTRUCTOR
  /// Constructor-constructor berikut ini yang dapat digunakan untuk
  /// menginstansiasi objek Pegawai

  Pegawai.Manajer(String nama)
      : this._(
          nama: nama,
          jabatan: "Manajer",
          gajiPokok: 5000000,
          tunjangan: 3000000,
          potongan: 400000,
          uangMakan: 80000,
          uangTransport: 150000,
        );

  Pegawai.Staff(String nama)
      : this._(
          nama: nama,
          jabatan: "Staff",
          gajiPokok: 3000000,
          tunjangan: 1000000,
          potongan: 200000,
          uangMakan: 30000,
          uangTransport: 50000,
        );

  /// PRIVATE METHOD
  /// Method berikut hanya dapat dieksekusi dari dalam class ini saja
  int _hitungGaji() {
    int totalUangMakan = this._uangMakan * jumlahHariKerja;
    int totalUangTransport = this._uangTransport * jumlahHariKerja;

    return this._gajiPokok +
        this._tunjangan +
        totalUangMakan +
        totalUangTransport -
        this._potongan;
  }

  String _formatRupiah(int nominal) {
    String strNominal = nominal.toString();
    String formatted = "";

    while (strNominal.length > 3) {
      String tigaDigitTerakhir =
          strNominal.substring(strNominal.length - 3, strNominal.length);
      formatted = ".$tigaDigitTerakhir" + formatted;
      strNominal =
          strNominal.substring(0, strNominal.length - 3);
    }

    formatted = strNominal + formatted;

    return "Rp$formatted,00";
  }

  /// PUBLIC METHOD
  /// Method berikut dapat dieksekusi/dipanggil dari luar class
  void infoGaji() {
    int gaji = this._hitungGaji();

    print("-------------------------");
    print("Nama \t\t: ${this._nama}");
    print("Jabatan \t: ${this._jabatan}");
    print("Jumlah hari kerja \t: ${this.jumlahHariKerja} hari");
    print("Gaji bulan ini \t\t: ${this._formatRupiah(gaji)}");
    print("-------------------------");
  }
}