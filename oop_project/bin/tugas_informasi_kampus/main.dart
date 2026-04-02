import 'mahasiswa_dosen.dart';

void main() {

  // ===== MAHASISWA =====
  Mahasiswa budi =
      Mahasiswa.TRPL("Budi", "123456789012", 2022, DateTime(2022, 9, 1));

  budi.aktifkanKIPK();
  budi.infoMahasiswa();

  print(budi.infoSingkat);
  print("Senior? ${budi.isSenior}");
  print("Status: ${budi.statusMahasiswa}");

  // ===== DOSEN =====
  Dosen agus = Dosen.Profesor("Dr. Agus", "TRPL");

  agus.jumlahHariKerja = 22;
  agus.tambahTunjangan = 500000;

  agus.infoGaji();

  print("Total Gaji via Getter: ${agus.totalGaji}");
  print("Golongan: ${agus.golongan}");
}