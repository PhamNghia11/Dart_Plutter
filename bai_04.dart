import 'dart:io';

void main() {
  List<String> todoList = [];
  bool isRunning = true;

  while (isRunning) {
    print('\n--- QUẢN LÝ TODO LIST ---');
    print('1. Thêm công việc mới');
    print('2. Xóa công việc theo tên');
    print('3. Hiển thị tất cả công việc');
    print('4. Thoát chương trình');
    stdout.write('Chọn chức năng (1-4): ');
    
    String? choice = stdin.readLineSync();
    
    switch (choice) {
      case '1':
        stdout.write('Nhập tên công việc cần thêm: ');
        String? task = stdin.readLineSync();
        if (task != null && task.isNotEmpty) {
          todoList.add(task);
          print('✅ Đã thêm "$task" vào danh sách.');
        }
        break;
      case '2':
        stdout.write('Nhập tên công việc cần xóa: ');
        String? taskToRemove = stdin.readLineSync();
        if (todoList.remove(taskToRemove)) {
          print('✅ Đã xóa "$taskToRemove" khỏi danh sách.');
        } else {
          print('❌ Không tìm thấy công việc "$taskToRemove".');
        }
        break;
      case '3':
        print('\n--- Danh sách công việc ---');
        if (todoList.isEmpty) {
          print('Danh sách trống.');
        } else {
          for (int i = 0; i < todoList.length; i++) {
            print('${i + 1}. ${todoList[i]}');
          }
        }
        break;
      case '4':
        print('👋 Thoát chương trình.');
        isRunning = false;
        break;
      default:
        print('❌ Lựa chọn không hợp lệ. Vui lòng chọn lại.');
    }
  }
}
