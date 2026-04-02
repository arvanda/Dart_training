import "dart:io";
import "balok.dart";

void main() {
  print("Penghitung Luas Penampang dan Volume Balok");
  print("==========================================");

  stdout.write("Masukkan ukuran panjang : ");
  double p = double.parse(stdin.readLineSync()!);

  stdout.write("Masukkan ukuran lebar : ");
  double l = double.parse(stdin.readLineSync()!);

  stdout.write("Masukkan ukuran tinggi : ");
  double t = double.parse(stdin.readLineSync()!);

  // Instansiasi objek balok dengan inisiasi ukuran
  // yang telah dimasukkan dari proses input di atas
  Balok balok = Balok(tinggi: t, panjang: p, lebar: l);

  balok.tampilkanInfo();
}
