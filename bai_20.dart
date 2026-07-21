import 'dart:io';
import 'dart:async';

Future<double> fetchExchangeRate() async {
  await Future.delayed(Duration(seconds: 1));
  
  // Giả lập thỉnh thoảng lỗi kết nối API (ví dụ 30% tỷ lệ lỗi)
  // Trong thực tế, bạn có thể nhận error từ HTTP package
  // throw Exception('Lỗi kết nối API');
  
  return 25500.0; // Tỷ giá giả lập
}

void main() async {
  print('===== ỨNG DỤNG ĐỔI TIỀN TỆ (USD -> VND) =====');
  
  while (true) {
    stdout.write('\nNhập số tiền USD cần đổi (hoặc nhập "exit" để thoát): ');
    String? input = stdin.readLineSync();

    if (input == null || input.toLowerCase() == 'exit') {
      print('👋 Thoát chương trình.');
      break;
    }

    double? usdAmount = double.tryParse(input);
    if (usdAmount == null) {
      print('❌ Vui lòng nhập số USD hợp lệ!');
      continue;
    }

    print('Đang kết nối để lấy tỷ giá mới nhất...');
    double rate;
    try {
      rate = await fetchExchangeRate();
      print('✅ Lấy tỷ giá thành công: 1 USD = $rate VND');
    } catch (e) {
      rate = 23000.0;
      print('❌ Gọi API thất bại. Sử dụng tỷ giá dự phòng: 1 USD = $rate VND');
    }

    double vndAmount = usdAmount * rate;
    print('=> $usdAmount USD = ${vndAmount.toStringAsFixed(2)} VND');
  }
}
