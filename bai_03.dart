import 'dart:io';

void main() {
  // In bảng cửu chương từ 2 đến 9
  // Vòng lặp i chạy từ 1 đến 10 (số nhân)
  for (int i = 1; i <= 10; i++) {
    // Vòng lặp j chạy từ 2 đến 9 (bảng cửu chương)
    for (int j = 2; j <= 9; j++) {
      String equation = '$j x $i = ${j * i}';
      // Sử dụng padRight để căn chỉnh hiển thị
      stdout.write(equation.padRight(15));
    }
    print(''); // Xuống dòng khi kết thúc một hàng
  }
}
