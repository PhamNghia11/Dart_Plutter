import 'dart:io';

void main() {
  int? number;

  while (number == null) {
    stdout.write('Vui lòng nhập một số nguyên: ');
    String? input = stdin.readLineSync();

    try {
      if (input == null || input.isEmpty) {
        throw FormatException('Đầu vào trống.');
      }
      // Cố gắng ép kiểu chuỗi sang int
      number = int.parse(input);
      print('✅ Bạn đã nhập số nguyên hợp lệ: $number');
    } catch (e) {
      // Bắt lỗi nếu ép kiểu thất bại (nhập chữ, ký tự đặc biệt...)
      print('❌ Lỗi: "${input}" không phải là một số nguyên hợp lệ. Vui lòng nhập lại!');
    }
  }
}
