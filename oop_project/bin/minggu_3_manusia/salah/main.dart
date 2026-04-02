// file: main.dart
import 'manusia.dart';

void main() {
  Manusia farhan = Manusia.pria('Farhan');

  farhan.jenisKelamin = 'P'; // terjadi intervensi

  farhan.berjalan();
  farhan.berlari();
}