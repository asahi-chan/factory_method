//「輸送機器」という概念を定義する抽象クラス
abstract class Transport {
  //抽象メソッド
  void deliver();
}

// Transportクラスのdeliverメソッドの機能を実装したTruck
class Truck implements Transport {
  @override
  void deliver() {
    print("陸路で配送");
  }
}

//Transportクラスのdeliverメソッドの機能を実装したShip
class Ship implements Transport {
  @override
  void deliver() {
    print("海路で配送");
  }
}

// 配送処理の共通手順を定義する抽象クラス
abstract class Logistics {
  Transport createTransport();

  void startDelivery() {
    Transport transport = createTransport();
    transport.deliver();
  }
}

// Logisticsクラスを継承した子クラス。陸路での配送処理を定義している。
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

void main() {
  Logistics logistics = RoadLogistics();
  logistics.startDelivery();

  logistics = SeaLogistics();
  logistics.startDelivery();
}
