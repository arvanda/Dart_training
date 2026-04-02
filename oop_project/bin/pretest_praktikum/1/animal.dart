// ================= SUPER CLASS =================
class Animal {
  int age;
  String gender;

  Animal(this.age, this.gender);

  bool isMammal() {
    return true;
  }

  void mate() {
    print("Hewan ini sudah berpasangan");
  }
}


// ================= CLASS DUCK =================
class Duck extends Animal {
  String beakColor;
  String species;

  // constructor utama
  Duck(int age, String gender, this.beakColor, this.species)
      : super(age, gender);

  // named constructor species 1
  Duck.speciesPeking(int age, String gender)
      : beakColor = "Yellow",
        species = "Peking",
        super(age, gender);

  // named constructor species 2
  Duck.speciesMuscovy(int age, String gender)
      : beakColor = "Black",
        species = "Muscovy",
        super(age, gender);

  // named constructor species 3
  Duck.speciesMallard(int age, String gender)
      : beakColor = "Orange",
        species = "Mallard",
        super(age, gender);

  void swim() {
    print("Bebek $species dengan paruh $beakColor sedang berenang");
  }

  void quack() {
    print("Bebek $species sedang bersuara");
  }
}


// ================= CLASS FISH =================
class Fish extends Animal {
  int _sizeInFt;
  bool _canEat;
  String species;

  // constructor utama
  Fish(int age, String gender, this._sizeInFt, this._canEat, this.species)
      : super(age, gender);

  // named constructor species 1
  Fish.speciesTuna(int age, String gender)
      : _sizeInFt = 3,
        _canEat = true,
        species = "Tuna",
        super(age, gender);

  // named constructor species 2
  Fish.speciesSalmon(int age, String gender)
      : _sizeInFt = 2,
        _canEat = true,
        species = "Salmon",
        super(age, gender);

  // named constructor species 3
  Fish.speciesShark(int age, String gender)
      : _sizeInFt = 10,
        _canEat = true,
        species = "Shark",
        super(age, gender);

  int get sizeInFt => _sizeInFt;
  bool get canEat => _canEat;

  set sizeInFt(int value) {
    _sizeInFt = value;
  }

  set canEat(bool value) {
    _canEat = value;
  }

  bool canEatFish(Fish other) {
    return _canEat && _sizeInFt > other._sizeInFt;
  }

  void swim() {
    print("Ikan $species sedang berenang");
  }
}


// ================= CLASS ZEBRA =================
class Zebra extends Animal {
  bool _isWild;
  String species;

  // constructor utama
  Zebra(int age, String gender, this._isWild, this.species)
      : super(age, gender);

  // named constructor species 1
  Zebra.speciesPlains(int age, String gender)
      : _isWild = true,
        species = "Plains Zebra",
        super(age, gender);

  // named constructor species 2
  Zebra.speciesMountain(int age, String gender)
      : _isWild = true,
        species = "Mountain Zebra",
        super(age, gender);

  // named constructor species 3
  Zebra.speciesGrevy(int age, String gender)
      : _isWild = true,
        species = "Grevy's Zebra",
        super(age, gender);

  void run() {
    print("Zebra $species sedang berlari");
  }
}