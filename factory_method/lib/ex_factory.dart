abstract class Transport {
  void deliver();
}

class Truck implements Transport {
  @override
  void deliver() {
    print("陸路で配送を開始します。");
  }
}

class Ship implements Transport {
  @override
  void deliver() {
    print("海路で配送を開始します。");
  }
}

class Airplane implements Transport {
  @override
  void deliver() {
    print("空路で配送を開始します。");
  }
}

abstract class Logistics {
  Transport createTransport();

  void startDelivery(String destination) {
    print("目的地：${destination}");
    Transport t = createTransport();
    t.deliver();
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
  void orderDelivery(Map destination) {
    switch (destination["route"]) {
      case "road":
        Logistics logistics = RoadLogistics();
        logistics.startDelivery(destination["prefecture"]);
        break;
      case "sea":
        Logistics logistics = SeaLogistics();
        logistics.startDelivery(destination["prefecture"]);
        break;
      case "sky":
        Logistics logistics = SkyLogistics();
        logistics.startDelivery(destination["prefecture"]);
        break;
      default:
        print("Unknown");
    }
  }
}

void main() {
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
  operator.orderDelivery(destination);
}
