int? findSecondLargest(List<int> numbers) {
  if (numbers.length < 2) return null;
  
  int? max;
  int? secondMax;
  
  for (int number in numbers) {
    if (max == null || number > max) {
      secondMax = max;
      max = number;
    } else if (number != max && (secondMax == null || number > secondMax)) {
      secondMax = number;
    }
  }
  
  return secondMax;
}

void main() {
  List<int> numbers = [5, 1, 8, 3, 8, 2];
  int? secondLargest = findSecondLargest(numbers);
  
  if (secondLargest != null) {
    print('Mảng: $numbers');
    print('Số lớn thứ hai là: $secondLargest');
  } else {
    print('Không tìm thấy số lớn thứ hai trong mảng.');
  }
}
