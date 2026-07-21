import 'dart:io';

class Book {
  String id;
  String title;
  String author;
  int year;

  Book(this.id, this.title, this.author, this.year);

  // Parse from string (đọc từ file)
  factory Book.fromString(String data) {
    List<String> parts = data.split('|');
    return Book(parts[0], parts[1], parts[2], int.parse(parts[3]));
  }

  // Format to string (ghi ra file)
  @override
  String toString() {
    return '$id|$title|$author|$year';
  }

  String display() {
    return 'Mã: $id, Tên sách: $title, Tác giả: $author, Năm: $year';
  }
}

class LibraryManager {
  List<Book> books = [];
  final String filePath = 'books.txt';

  LibraryManager() {
    loadBooks();
  }

  // 1. Thêm sách
  void addBook(Book book) {
    books.add(book);
    print('✅ Đã thêm sách: ${book.title}');
  }

  // 2. Hiển thị tất cả sách
  void displayBooks() {
    print('\n--- DANH SÁCH SÁCH ---');
    if (books.isEmpty) {
      print('Thư viện hiện chưa có sách.');
    } else {
      for (var book in books) {
        print(book.display());
      }
    }
    print('----------------------\n');
  }

  // 3. Tìm sách theo tên hoặc tác giả
  void searchBook(String query) {
    query = query.toLowerCase();
    var results = books.where((b) => 
      b.title.toLowerCase().contains(query) || 
      b.author.toLowerCase().contains(query)
    ).toList();

    if (results.isEmpty) {
      print('❌ Không tìm thấy sách phù hợp.');
    } else {
      print('\n--- KẾT QUẢ TÌM KIẾM ---');
      for (var book in results) {
        print(book.display());
      }
    }
  }

  // 4. Xóa sách theo mã
  void deleteBook(String id) {
    int initialLength = books.length;
    books.removeWhere((b) => b.id == id);
    if (books.length < initialLength) {
      print('✅ Đã xóa sách có mã: $id');
    } else {
      print('❌ Không tìm thấy mã sách này.');
    }
  }

  // 5. Lưu danh sách vào file
  void saveBooks() {
    try {
      File file = File(filePath);
      String content = books.map((b) => b.toString()).join('\n');
      file.writeAsStringSync(content);
      print('✅ Đã lưu dữ liệu vào file $filePath.');
    } catch (e) {
      print('❌ Lỗi khi ghi file: $e');
    }
  }

  // 6. Đọc danh sách từ file
  void loadBooks() {
    try {
      File file = File(filePath);
      if (file.existsSync()) {
        List<String> lines = file.readAsLinesSync();
        books = lines.map((line) => Book.fromString(line)).toList();
        print('✅ Đã tải dữ liệu từ file $filePath (${books.length} cuốn).');
      }
    } catch (e) {
      print('❌ Lỗi khi đọc file (có thể dữ liệu bị lỗi format): $e');
    }
  }
}

void main() {
  LibraryManager library = LibraryManager();
  bool isRunning = true;

  while (isRunning) {
    print('\n===== QUẢN LÝ THƯ VIỆN =====');
    print('1. Thêm sách');
    print('2. Hiển thị tất cả sách');
    print('3. Tìm sách theo tên/tác giả');
    print('4. Xóa sách theo mã');
    print('5. Lưu danh sách vào file');
    print('6. Thoát');
    stdout.write('Chọn chức năng (1-6): ');
    
    String? choice = stdin.readLineSync();
    
    switch (choice) {
      case '1':
        stdout.write('Nhập mã sách: ');
        String id = stdin.readLineSync() ?? '';
        stdout.write('Nhập tên sách: ');
        String title = stdin.readLineSync() ?? '';
        stdout.write('Nhập tác giả: ');
        String author = stdin.readLineSync() ?? '';
        stdout.write('Nhập năm xuất bản: ');
        int year = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
        
        library.addBook(Book(id, title, author, year));
        break;
      case '2':
        library.displayBooks();
        break;
      case '3':
        stdout.write('Nhập từ khóa cần tìm: ');
        String query = stdin.readLineSync() ?? '';
        library.searchBook(query);
        break;
      case '4':
        stdout.write('Nhập mã sách cần xóa: ');
        String idToDelete = stdin.readLineSync() ?? '';
        library.deleteBook(idToDelete);
        break;
      case '5':
        library.saveBooks();
        break;
      case '6':
        print('Đang lưu dữ liệu và thoát...');
        library.saveBooks();
        isRunning = false;
        break;
      default:
        print('❌ Lựa chọn không hợp lệ!');
    }
  }
}
