class Student {
  String name;
  double score;
  String major;

  Student(this.name, this.score, this.major);

  @override
  String toString() {
    return '$name - Điểm: $score - Ngành: $major';
  }
}

void main() {
  List<Student> students = [
    Student('A', 8.5, 'CNTT'),
    Student('B', 7.0, 'CNTT'),
    Student('C', 9.2, 'CNTT'),
    Student('D', 6.5, 'Kinh te'),
    Student('E', 8.0, 'CNTT'),
    Student('F', 9.5, 'Ngon ngu'),
  ];

  // 1. Lọc ra sinh viên ngành "CNTT" có điểm >= 8.0
  var filteredStudents = students.where((s) => s.major == 'CNTT' && s.score >= 8.0).toList();
  print('1. Sinh viên CNTT điểm >= 8.0:\n  ${filteredStudents.join('\n  ')}');

  // 2. Sắp xếp danh sách trên theo điểm giảm dần
  filteredStudents.sort((a, b) => b.score.compareTo(a.score));
  print('\n2. Sau khi sắp xếp giảm dần:\n  ${filteredStudents.join('\n  ')}');

  // 3. Lấy top 3 sinh viên và in ra tên
  var top3Names = filteredStudents.take(3).map((s) => s.name).toList();
  print('\n3. Top 3 sinh viên (tên): $top3Names');

  // 4. Tính điểm trung bình của tất cả sinh viên trong danh sách gốc
  double totalScore = students.map((s) => s.score).reduce((a, b) => a + b);
  double avgScore = totalScore / students.length;
  print('\n4. Điểm trung bình của toàn bộ sinh viên: ${avgScore.toStringAsFixed(2)}');
}
