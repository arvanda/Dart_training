import "monster.dart";

void main() {
  Monster gargoyle = Monster(nama: "Candi");

  gargoyle.menyerang();
  gargoyle.diserang(30);
  gargoyle.menyerang();
  gargoyle.diserang(50);
  gargoyle.diserang(30);
  gargoyle.diserang(10);
  gargoyle.menyerang();

  print("----------");

  Monster minion = Monster.Minion("Lino");

  minion.menyerang();
  minion.diserang(30);
  minion.menyerang();
  minion.diserang(30);

  print("----------");

  Monster boss = Monster.BigBoss("Bambang");

  boss.menyerang();
  boss.diserang(50);
  boss.menyerang();
  boss.diserang(50);
  boss.diserang(30);
  boss.diserang(10);
  boss.menyerang();
}
