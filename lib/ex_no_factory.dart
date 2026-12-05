abstract class Transport {
  Future<void> deliver();

  String obtainPermission() {
    return "keyword";
  }
}

class Truck extends Transport {
  @override
  Future<void> deliver() async {
    print("陸路で配送を開始します。");
    print("配達中...");
    await Future.delayed(Duration(seconds: 2));
    print("配送先に到着しました");
  }
}

class Ship extends Transport {
  @override
  Future<void> deliver() async {
    print("海路で配送を開始します。");
    print("配達中...");
    await Future.delayed(Duration(seconds: 3));
    print("配送先に到着しました");
  }
}

class Airplane extends Transport {
  @override
  Future<void> deliver() async {
    print("空路で配送を開始します。");
    print("配達中...");
    await Future.delayed(Duration(seconds: 4));
    print("配送先に到着しました");
  }
}

class Destination {
  final int id;
  final String prefecture;
  final String route;

  Destination(this.id, this.prefecture, this.route);
}

class Logistics {
  late Transport t;
  Future<void> startDelivery(Destination destination) async {
    print("目的地：${destination.prefecture}");
    switch (destination.route) {
      case "road":
        t = Truck();
      case "sea":
        t = Ship();
      case "sky":
        t = Airplane();
      default:
        print("エラー");
    }
    print("安全確認をしました");
    await t.deliver();
  }

  void verificate() {
    if (t.obtainPermission() == "keyword") {
      print("進入を許可します");
    } else {
      print("進入禁止");
    }
  }
}

Future<void> main() async {
  List<Destination> destinations = [
    Destination(1, "Nagano", "road"),
    Destination(2, "Kochi", "sea"),
    Destination(3, "Aichi", "road"),
    Destination(4, "Okinawa", "sky"),
  ];

  int id = 4;
  Destination destination = destinations.where((item) => item.id == id).first;

  Logistics logistics = Logistics();
  await logistics.startDelivery(destination);
  logistics.verificate();
}
