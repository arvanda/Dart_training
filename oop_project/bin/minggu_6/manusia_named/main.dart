import 'bidan.dart';

void main() {
  // Membuat objek bidan
  Bidan yayuk = Bidan('Yayuk', 'Wongsorejo');
  
  // Memanggil method unik dari class Bidan
  yayuk.membantuPersalinan();
  
  // Anda juga bisa memanggil method dari parent (Manusia)
  yayuk.berjalan();
}