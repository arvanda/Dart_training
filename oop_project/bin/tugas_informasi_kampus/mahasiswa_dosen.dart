// =======================
// CLASS MAHASISWA
// =======================
class Mahasiswa {
  // PRIVATE PROPERTY
  String _nama = "";
  String _nim = "";
  String _prodi = "";
  int _tahunAngkatan = 0;
  DateTime _tanggalMasuk = DateTime.now();
  int _ukt = 0;
  bool _isKIPK = false;

  // PRIVATE CONSTRUCTOR
  Mahasiswa._({
    required String nama,
    required String nim,
    required String prodi,
    required int tahunAngkatan,
    required DateTime tanggalMasuk,
    required int ukt,
  }) {
    this.nama = nama;
    this.nim = nim;
    _prodi = prodi;
    this.tahunAngkatan = tahunAngkatan;
    this.tanggalMasuk = tanggalMasuk;
    _ukt = ukt > 0 ? ukt : 0;
  }

  // PUBLIC CONSTRUCTOR
  Mahasiswa.TRPL(String nama, String nim, int tahun, DateTime tanggal)
      : this._(
          nama: nama,
          nim: nim,
          prodi: "TRPL",
          tahunAngkatan: tahun,
          tanggalMasuk: tanggal,
          ukt: 4500000,
        );

  Mahasiswa.TRK(String nama, String nim, int tahun, DateTime tanggal)
      : this._(
          nama: nama,
          nim: nim,
          prodi: "TRK",
          tahunAngkatan: tahun,
          tanggalMasuk: tanggal,
          ukt: 4000000,
        );

  Mahasiswa.BSD(String nama, String nim, int tahun, DateTime tanggal)
      : this._(
          nama: nama,
          nim: nim,
          prodi: "BSD",
          tahunAngkatan: tahun,
          tanggalMasuk: tanggal,
          ukt: 5000000,
        );

  // ================= GETTER DASAR =================
  String get nama => _nama;
  String get nim => _nim;
  String get prodi => _prodi;
  int get tahunAngkatan => _tahunAngkatan;
  DateTime get tanggalMasuk => _tanggalMasuk;
  bool get statusKIPK => _isKIPK;
  int get ukt => _hitungUKT();

  // ================= GETTER TURUNAN =================
  int get umurStudi => DateTime.now().year - _tahunAngkatan;

  bool get isSenior => umurStudi >= 3;

  String get statusMahasiswa =>
      umurStudi > 4 ? "Perpanjangan" : "Aktif";

  String get infoSingkat =>
      "$_nama ($_nim) - $_prodi - Angkatan $_tahunAngkatan";

  // ================= SETTER =================
  set nama(String value) {
    if (value.length >= 3) {
      _nama = value;
    }
  }

  set nim(String value) {
    final regex = RegExp(r'^[0-9]{10,15}$');
    if (regex.hasMatch(value)) {
      _nim = value;
    }
  }

  set tahunAngkatan(int value) {
    if (value >= 2000 && value <= DateTime.now().year) {
      _tahunAngkatan = value;
    }
  }

  set tanggalMasuk(DateTime value) {
    if (!value.isAfter(DateTime.now())) {
      _tanggalMasuk = value;
    }
  }

  set ubahUKT(int value) {
    if (value >= 0) {
      _ukt = value;
    }
  }

  set aktifKIPK(bool status) {
    _isKIPK = status;
  }

  // ================= METHOD =================
  void aktifkanKIPK() => _isKIPK = true;
  void nonaktifkanKIPK() => _isKIPK = false;

  int _hitungUKT() => _isKIPK ? 0 : _ukt;

  String _formatRupiah(int nominal) {
    String str = nominal.toString();
    String hasil = "";
    while (str.length > 3) {
      hasil = ".${str.substring(str.length - 3)}$hasil";
      str = str.substring(0, str.length - 3);
    }
    hasil = str + hasil;
    return "Rp$hasil,00";
  }

  void infoMahasiswa() {
    print("=================================");
    print("Nama            : $_nama");
    print("NIM             : $_nim");
    print("Prodi           : $_prodi");
    print("Tahun Angkatan  : $_tahunAngkatan");
    print("Umur Studi      : $umurStudi tahun");
    print("Status          : $statusMahasiswa");
    print("Senior          : ${isSenior ? "Ya" : "Tidak"}");
    print("Tanggal Masuk   : ${_tanggalMasuk.day}-${_tanggalMasuk.month}-${_tanggalMasuk.year}");
    print("Status KIPK     : ${_isKIPK ? "Ya" : "Tidak"}");
    print("UKT Semester    : ${_formatRupiah(_hitungUKT())}");
    print("=================================");
  }
}


// =======================
// CLASS DOSEN
// =======================
class Dosen {
  String _nama = "";
  String _jabatan = "";
  String? _prodiHomebase;

  int _gajiPokok = 0;
  int _tunjangan = 0;
  int _potongan = 0;
  int _uangMakan = 0;
  int _uangTransport = 0;
  int _jumlahHariKerja = 0;

  Dosen._({
    required String nama,
    required String jabatan,
    required String? prodiHomebase,
    required int gajiPokok,
    required int tunjangan,
    required int potongan,
    required int uangMakan,
    required int uangTransport,
  }) {
    this.nama = nama;
    _jabatan = jabatan;
    _prodiHomebase = prodiHomebase;
    _gajiPokok = gajiPokok;
    _tunjangan = tunjangan;
    _potongan = potongan;
    _uangMakan = uangMakan;
    _uangTransport = uangTransport;
  }

  Dosen.Profesor(String nama, String prodi)
      : this._(
          nama: nama,
          jabatan: "Profesor",
          prodiHomebase: prodi,
          gajiPokok: 7000000,
          tunjangan: 4000000,
          potongan: 500000,
          uangMakan: 100000,
          uangTransport: 200000,
        );

  Dosen.Lektor(String nama, String prodi)
      : this._(
          nama: nama,
          jabatan: "Lektor",
          prodiHomebase: prodi,
          gajiPokok: 5000000,
          tunjangan: 2500000,
          potongan: 300000,
          uangMakan: 80000,
          uangTransport: 150000,
        );

  Dosen.LB(String nama)
      : this._(
          nama: nama,
          jabatan: "Dosen LB",
          prodiHomebase: null,
          gajiPokok: 3000000,
          tunjangan: 1000000,
          potongan: 200000,
          uangMakan: 50000,
          uangTransport: 80000,
        );

  // GETTER
  String get nama => _nama;
  String get jabatan => _jabatan;
  String? get prodiHomebase => _prodiHomebase;
  int get jumlahHariKerja => _jumlahHariKerja;
  int get totalGaji => _hitungGaji();

  String get golongan {
    if (_jabatan == "Profesor") return "IV";
    if (_jabatan == "Lektor") return "III";
    return "II";
  }

  int get totalTunjangan =>
      _tunjangan + (_uangMakan * _jumlahHariKerja);

  // SETTER
  set nama(String value) {
    if (value.length > 3) _nama = value;
  }

  set jumlahHariKerja(int value) {
    if (value >= 0 && value <= 31) {
      _jumlahHariKerja = value;
    }
  }

  set potongan(int value) {
    if (value >= 0) _potongan = value;
  }

  set tambahTunjangan(int value) {
    if (value > 0) _tunjangan += value;
  }

  // METHOD
  int _hitungGaji() {
    return _gajiPokok +
        _tunjangan +
        (_uangMakan * _jumlahHariKerja) +
        (_uangTransport * _jumlahHariKerja) -
        _potongan;
  }

  void infoGaji() {
    print("=================================");
    print("Nama          : $_nama");
    print("Jabatan       : $_jabatan");
    print("Golongan      : $golongan");
    print("Hari Kerja    : $_jumlahHariKerja");
    print("Total Gaji    : Rp${_hitungGaji()}");
    print("=================================");
  }
}