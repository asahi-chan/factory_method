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

void main() {
  Logistics logistics = Logistics();
  logistics.startDelivery();
}
