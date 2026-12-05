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

abstract class Logistics {
  Transport createTransport();
  late Transport t;

  Future<void> startDelivery(String destination) async {
    print("目的地：${destination}");
    t = createTransport();
    print("安全確認をしました");
    await t.deliver();
  }

  void verificate() {
    try {
      if (t.obtainPermission() == "keyword") {
        print("進入を許可します");
      } else {
        print("進入禁止");
      }
    } catch (e) {
      print("配送機材がゲートの前にいません！");
    }
  }
}

class RoadLogistics extends Logistics {
  @override
  Transport createTransport() {
    return Truck();
  }
}

class SeaLogistics extends Logistics {
  @override
  Transport createTransport() {
    return Ship();
  }
}

class SkyLogistics extends Logistics {
  @override
  Transport createTransport() {
    return Airplane();
  }
}

class Destination {
  final int id;
  final String prefecture;
  final String route;

  Destination(this.id, this.prefecture, this.route);
}

Future<void> main() async {
  List<Destination> destinations = [
    Destination(1, "Nagano", "road"),
    Destination(2, "Kochi", "sea"),
    Destination(3, "Aichi", "road"),
    Destination(4, "Okinawa", "sky"),
  ];

  int id = 3;
  Destination destination = destinations.where((item) => item.id == id).first;

  Logistics logistics;
  switch (destination.route) {
    case "road":
      logistics = RoadLogistics();
    case "sea":
      logistics = SeaLogistics();
    case "sky":
      logistics = SkyLogistics();
    default:
      print("Unknown");
      return;
  }
  await logistics.startDelivery(destination.prefecture);
  logistics.verificate();
}
