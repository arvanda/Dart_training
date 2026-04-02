import 'animal.dart';

void main() {
  // ================= DUCK =================
  Duck duck1 = Duck(2, "Male", "White", "Custom Duck");
  Duck duck2 = Duck.speciesPeking(1, "Female");
  Duck duck3 = Duck.speciesMuscovy(3, "Male");
  Duck duck4 = Duck.speciesMallard(2, "Female");

  duck1.swim();
  duck2.swim();
  duck3.swim();
  duck4.swim();

  duck1.quack();
  duck2.quack();

  print("-----------");

  // ================= FISH =================
  Fish fish1 = Fish(1, "Male", 5, true, "Custom Fish");
  Fish fish2 = Fish.speciesTuna(2, "Female");
  Fish fish3 = Fish.speciesSalmon(1, "Male");
  Fish fish4 = Fish.speciesShark(4, "Female");

  fish1.swim();
  fish2.swim();
  fish3.swim();
  fish4.swim();

  print("Fish1 bisa makan Fish2: ${fish1.canEatFish(fish2)}");
  print("Fish4 bisa makan Fish1: ${fish4.canEatFish(fish1)}");

  fish2.sizeInFt = 10;

  print("Setelah size Fish2 diubah:");
  print("Fish1 bisa makan Fish2: ${fish1.canEatFish(fish2)}");

  print("-----------");

  // ================= ZEBRA =================
  Zebra zebra1 = Zebra(3, "Male", true, "Custom Zebra");
  Zebra zebra2 = Zebra.speciesPlains(2, "Female");
  Zebra zebra3 = Zebra.speciesMountain(4, "Male");
  Zebra zebra4 = Zebra.speciesGrevy(5, "Female");

  zebra1.run();
  zebra2.run();
  zebra3.run();
  zebra4.run();

  print("-----------");

  // ================= ANIMAL METHOD =================
  print("Duck1 is mammal: ${duck1.isMammal()}");
  duck1.mate();
}