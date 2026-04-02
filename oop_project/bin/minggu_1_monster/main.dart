import 'monster.dart';

void main(){
  Monster x = Monster();
  x.nama = "gargoyle";
  Monster y = Monster();
  y.nama = "troll";
  print("Nama monster by default: ${x.nama}");
  print("Hitpoint monster by default: ${x.hitPoint}");
  
  x.menyerang();
  x.diserang(30);
  x.diserang(50);
  x.diserang(30);

  y.menyerang();
  y.diserang(30);
  y.diserang(80);
}