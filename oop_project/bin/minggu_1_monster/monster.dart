class Monster {
  String nama = "monster";
  int hitPoint = 100;

  void menyerang(){
    if(this.hitPoint > 0){
      print("Monster ${this.nama} melakukan serangan");
    }else{
      print("Monster ${this.nama} tidak dapat melakukan serangan karena mati");

    }
  }

  void diserang(int hitPoint){
    if (this.hitPoint > 0) {
      this.hitPoint -= hitPoint;
      print("Monster ${this.nama} terkena serangan dengan hitpoint sebesar $hitPoint");
      print("sisa hitpoint: ${this.hitPoint}");
    }else{
      print("Monster ${this.nama} mati");
    }
  }

}

