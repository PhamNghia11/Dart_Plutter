import 'dart:io';

void main() {
  stdout.write('Nhập vào một số nguyên n: ');
  String? input = stdin.readLineSync();

  if (input != null && int.tryParse(input) != null) {
    int n = int.parse(input);
    int sum = 0;

    // Dùng vòng lặp for và kiểm tra điều kiện bằng %
    for (int i = 0; i <= n; i +) {
      if (i % 3 == 0) {
        sum += i;
      }
    }
    print('Tổng các số từ 1 đến $n chia hết cho 3 là: $sum');
  } else {
    print('Vui lòng nhập một số nguyên hợp lệ!');
  }
}
