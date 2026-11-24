class Truck {
  void deliver() {
    print("トラックで配送を開始します。");
  }
}

class Ship {
  void deliver() {
    print("船で配送を開始します。");
  }
}

class Drone {
  void deliver() {
    print("ドローンで配送を開始します。");
  }
}

class Airplain {
  void deliver() {
    print("飛行機で配送を開始します。");
  }
}

void main() {
  Truck t = Truck();
  t.deliver();
}
