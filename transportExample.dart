class Truck {
  void deliver() async {
    print("トラックで配送");
    await Future.delayed(Duration(seconds: 2));
    print("配達完了");
  }
}

class Ship {
  void deliver() async {
    print("船で配送");
    await Future.delayed(Duration(seconds: 3));
    print("配達完了");
  }
}

void main() {
  final t = Truck();
  final s = Ship();
  t.deliver();
  s.deliver();
}
