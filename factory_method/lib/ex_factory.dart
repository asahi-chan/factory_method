class Truck {
  void deliver() {
    print("配送を開始します。");
  }
}

class Logistics {
  void startDelivery() {
    Truck t = Truck();
    t.deliver();
  }
}

class Operator {
  void orderDelivery() {
    Logistics logistics = Logistics();
    logistics.startDelivery();
  }
}

void main() {
  Operator operator = Operator();
  operator.orderDelivery();
}
