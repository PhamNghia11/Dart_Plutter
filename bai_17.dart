import 'dart:async';

// Tạo stream đếm ngược bằng async* và yield
Stream<int> countDownStream(int from) async* {
  for (int i = from; i >= 0; i--) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

void main() async {
  print('Bắt đầu đếm ngược:');
  
  Stream<int> stream = countDownStream(10);
  
  // Lắng nghe stream
  await for (int number in stream) {
    print(number);
    if (number == 0) {
      print('Kết thúc!');
    }
  }
}
