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

class Logistics {
  void startDelivery(Map destination) {
    print("目的地：${destination["prefecture"]}");
    switch (destination["route"]) {
      case ("road"):
        Truck truck = Truck();
        truck.deliver();
      case ("sea"):
        Ship ship = Ship();
        ship.deliver();
      case ("sky"):
        Airplane airplane = Airplane();
        airplane.deliver();
      default:
        print("エラー");
    }
  }
}

class Operator {
  void orderDelivery(Map destination) {
    Logistics logistics = Logistics();
    logistics.startDelivery(destination);
  }
}

void main() {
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
  operator.orderDelivery(destination);
}
