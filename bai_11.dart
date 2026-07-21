abstract class Vehicle {
  void move();
}

class Car extends Vehicle {
  @override
  void move() {
    print('Car: Di chuyển bằng 4 bánh xe trên mặt đường.');
  }
}

class Bike extends Vehicle {
  @override
  void move() {
    print('Bike: Di chuyển bằng 2 bánh xe, cần giữ thăng bằng.');
  }
}

class Airplane extends Vehicle {
  @override
  void move() {
    print('Airplane: Bay trên không trung.');
  }
}

void main() {
  // Tạo danh sách hỗn hợp các phương tiện (Thể hiện tính đa hình)
  List<Vehicle> vehicles = [
    Car(),
    Bike(),
    Airplane(),
    Car()
  ];

  print('--- BẮT ĐẦU DI CHUYỂN ---');
  // Duyệt qua và gọi move()
  for (var vehicle in vehicles) {
    vehicle.move();
  }
}
