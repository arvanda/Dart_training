import 'pegawai.dart';

void main() {
  Pegawai heru = Pegawai.Manajer("Heru");
  Pegawai budi = Pegawai.Staff("Budi");
  Pegawai sinta = Pegawai.Staff("Sinta");
  Pegawai rina = Pegawai.Staff("Rina");
  Pegawai andi = Pegawai.Staff("Andi");

  heru.jumlahHariKerja = 22;
  budi.jumlahHariKerja = 20;
  sinta.jumlahHariKerja = 18;
  rina.jumlahHariKerja = 25;
  andi.jumlahHariKerja = 15;

  heru.infoGaji();
  budi.infoGaji();
  sinta.infoGaji();
  rina.infoGaji();
  andi.infoGaji();

  }