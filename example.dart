abstract class Transport {
  void deliver();
}

class Truck implements Transport {
  @override
  void deliver() async {
    print("トラックで配送を開始します。");
    //共通の処理(例)
    await Future.delayed(Duration(seconds: 2));
    print("配送完了");
  }
}

class Ship implements Transport {
  @override
  void deliver() async {
    print("船で配送を開始します。");
    await Future.delayed(Duration(seconds: 2));
    print("配送完了");
  }
}

class Drone implements Transport {
  @override
  void deliver() async {
    print("ドローンで配送を開始します。");
    await Future.delayed(Duration(seconds: 2));
    print("配送完了");
  }
}

class Airplain implements Transport {
  @override
  void deliver() async {
    print("飛行機で配送を開始します。");
    await Future.delayed(Duration(seconds: 2));
    print("配送完了");
  }
}

void main() {
  Transport t = Truck();
  t.deliver();
}
