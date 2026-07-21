bool isPalindrome(String str) {
  int left = 0;
  int right = str.length - 1;
  
  // Kiểm tra chuỗi đối xứng bằng vòng lặp, không dùng split().reversed
  while (left < right) {
    if (str[left] != str[right]) {
      return false;
    }
    left++;
    right--;
  }
  return true;
}

void main() {
  String test1 = "racecar";
  String test2 = "hello";
  
  print('Chuỗi "$test1" là chuỗi đối xứng: ${isPalindrome(test1)}');
  print('Chuỗi "$test2" là chuỗi đối xứng: ${isPalindrome(test2)}');
}
