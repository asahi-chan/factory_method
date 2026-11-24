abstract class Transport {
  void deliver();
}

class Truck implements Transport {
  void deliver() {
    print("トラックで配送を開始します。");
  }
}

class Ship implements Transport {
  void deliver() {
    print("船で配送を開始します。");
  }
}

class Drone implements Transport {
  void deliver() {
    print("ドローンで配送を開始します。");
  }
}

class Airplain implements Transport {
  void deliver() {
    print("飛行機で配送を開始します。");
  }
}

void main() {
  Transport t = Truck();
  t.deliver();
}
