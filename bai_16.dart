import 'dart:async';

Future<String> fetchUserName() async {
  await Future.delayed(Duration(seconds: 2));
  return "Nguyen Van A";
}

Future<double> fetchUserBalance() async {
  await Future.delayed(Duration(seconds: 1));
  return 1500.5;
}

Future<void> getUserInfo() async {
  Stopwatch stopwatch = Stopwatch()..start();
  
  // Dùng Future.wait để lấy 2 dữ liệu cùng lúc
  List<dynamic> results = await Future.wait([
    fetchUserName(),
    fetchUserBalance()
  ]);
  
  String name = results[0];
  double balance = results[1];
  
  stopwatch.stop();
  
  print('Tên: $name');
  print('Số dư: $balance');
  print('Tổng thời gian thực hiện (Future.wait): ${stopwatch.elapsedMilliseconds} ms');
}

void main() async {
  print('Đang lấy thông tin người dùng...');
  await getUserInfo();
}
