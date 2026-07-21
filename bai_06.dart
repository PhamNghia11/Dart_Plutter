import 'dart:io';

// Map lưu trữ cache kết quả đã tính để tối ưu bộ nhớ đệm (Memoization)
Map<int, int> memo = {};

// Hàm tính Fibonacci dùng đệ quy thông thường
int fibonacciRecursive(int n) {
  if (n <= 1) return n;
  return fibonacciRecursive(n - 1) + fibonacciRecursive(n - 2);
}

// Hàm tính Fibonacci có sử dụng Memoization
int fibonacciMemo(int n) {
  if (n <= 1) return n;
  
  if (memo.containsKey(n)) {
    return memo[n]!;
  }
  
  memo[n] = fibonacciMemo(n - 1) + fibonacciMemo(n - 2);
  return memo[n]!;
}

void main() {
  stdout.write('Nhập vào số nguyên n để tính Fibonacci: ');
  String? input = stdin.readLineSync();
  
  if (input != null && int.tryParse(input) != null) {
    int n = int.parse(input);
    
    // Đo thời gian đệ quy thông thường
    Stopwatch stopwatch1 = Stopwatch()..start();
    int result1 = fibonacciRecursive(n);
    stopwatch1.stop();
    print('Kết quả đệ quy thường: $result1 (Thời gian: ${stopwatch1.elapsedMicroseconds} ms)');
    
    // Đo thời gian có Memoization
    Stopwatch stopwatch2 = Stopwatch()..start();
    int result2 = fibonacciMemo(n);
    stopwatch2.stop();
    print('Kết quả dùng Memoization: $result2 (Thời gian: ${stopwatch2.elapsedMicroseconds} ms)');
    
  } else {
    print('Vui lòng nhập một số nguyên hợp lệ!');
  }
}
