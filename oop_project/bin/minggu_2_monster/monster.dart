class Monster {
  String nama = "";
  int hitpoint = 0;

  // Konstruktor untuk custom monster
  Monster({String nama = "XXX", int hitpoint = 100}) {
    this.nama = nama;
    this.hitpoint = hitpoint > 200 ? 200 : (hitpoint < 0 ? 0 : hitpoint);
  }

  // Konstruktor untuk monster jenis minion
  Monster.Minion(String nama) {
    this.nama = "Minion $nama";
    this.hitpoint = 50;
  }

  // Konstruktor untuk monster jenis big boss
  Monster.BigBoss(this.nama) {
    this.hitpoint = 300;
  }

  void menyerang() {
    if (this.hitpoint > 0)
      print("Monster ${this.nama} melakukan serangan");
    else
      print(
        "Monster ${this.nama} tidak dapat melakukan serangan karena sudah mati",
      );
  }

  void diserang(int hitpoint) {
    if (this.hitpoint > 0) {
      this.hitpoint -= hitpoint;

      print(
        "Monster ${this.nama} terkena serangan dengan hitpoint sebesar $hitpoint.",
      );
      print("Sisa hitpoint: ${this.hitpoint}");
    }

    if (this.hitpoint <= 0)
      print("Monster ${this.nama} mati");
    else
      print("Monster ${this.nama} mati");
  }
}
