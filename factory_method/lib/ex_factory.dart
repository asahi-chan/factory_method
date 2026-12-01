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
    if (t.obtainPermission() == "keyword") {
      print("進入を許可します");
    } else {
      print("進入禁止");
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

class Operator {
  late Logistics logistics;

  Future<void> orderDelivery(Map destination) async {
    switch (destination["route"]) {
      case "road":
        logistics = RoadLogistics();
        await logistics.startDelivery(destination["prefecture"]);
        break;
      case "sea":
        logistics = SeaLogistics();
        await logistics.startDelivery(destination["prefecture"]);
        break;
      case "sky":
        logistics = SkyLogistics();
        await logistics.startDelivery(destination["prefecture"]);
        break;
      default:
        print("Unknown");
    }
  }

  void accept() {
    logistics.verificate();
  }
}

Future<void> main() async {
  List destinations = [
    {"id": 1, "prefecture": "Nagano", "route": "road"},
    {"id": 2, "prefecture": "Kochi", "route": "sea"},
    {"id": 3, "prefecture": "Aichi", "route": "road"},
    {"id": 4, "prefecture": "Okinawa", "route": "sky"},
  ];

  int id = 3;
  Map destination =
      destinations.firstWhere((item) => item["id"] == id, orElse: () => {});

  Operator operator = Operator();
  await operator.orderDelivery(destination);
  operator.accept();
}
