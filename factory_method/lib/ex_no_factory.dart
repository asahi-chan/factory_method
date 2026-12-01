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

class Logistics {
  late Transport t;
  Future<void> startDelivery(Map destination) async {
    print("目的地：${destination["prefecture"]}");
    switch (destination["route"]) {
      case ("road"):
        t = Truck();
        print("安全確認をしました");
        await t.deliver();
      case ("sea"):
        t = Ship();
        print("安全確認をしました");
        await t.deliver();
      case ("sky"):
        t = Airplane();
        print("安全確認をしました");
        await t.deliver();
      default:
        print("エラー");
    }
  }

  void verificate() {
    if (t.obtainPermission() == "keyword") {
      print("進入を許可します");
    } else {
      print("進入禁止");
    }
  }
}

class Operator {
  late Logistics logistics;
  Future<void> orderDelivery(Map destination) async {
    logistics = Logistics();
    await logistics.startDelivery(destination);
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

  int id = 4;
  Map destination =
      destinations.firstWhere((item) => item["id"] == id, orElse: () => {});

  Operator operator = Operator();
  await operator.orderDelivery(destination);
  operator.accept();
}
