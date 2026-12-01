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

abstract class Logistics {
  Transport createTransport();

  void startDelivery() {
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

class Operator {
  void orderDelivery(String route) {
    switch (route) {
      case "road":
        Logistics logistics = RoadLogistics();
        logistics.startDelivery();
        break;
      case "sea":
        Logistics logistics = SeaLogistics();
        logistics.startDelivery();
        break;
      default:
        print("Unknown");
    }
  }
}

void main() {
  List destinations = [
    {"id": 1, "prefecture": "Nagano", "route": "road"},
    {"id": 2, "prefecture": "Okinawa", "route": "sea"},
    {"id": 3, "prefecture": "Aichi", "route": "road"}
  ];

  int id = 3;
  String destination = destinations.firstWhere((item) => item["id"] == id,
      orElse: () => {})["route"] as String;

  Operator operator = Operator();
  operator.orderDelivery(destination);
}
