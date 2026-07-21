void main() {
  String sentence = "Dart is fun and Dart is easy";
  print('Câu gốc: "$sentence"');

  // Chuyển toàn bộ về chữ thường để không phân biệt hoa thường và tách các từ
  List<String> words = sentence.toLowerCase().split(' ');
  
  Map<String, int> wordCount = {};

  // Đếm tần suất xuất hiện
  for (String word in words) {
    if (word.isNotEmpty) {
      wordCount[word] = (wordCount[word] ?? 0) + 1;
    }
  }

  print('Kết quả đếm từ: $wordCount');
}
