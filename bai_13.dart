class DatabaseConnection {
  // Biến static lưu trữ instance duy nhất
  static final DatabaseConnection _instance = DatabaseConnection._internal();

  // Private constructor
  DatabaseConnection._internal() {
    // Có thể khởi tạo các cấu hình kết nối ở đây
  }

  // Factory constructor trả về instance duy nhất
  // Hoặc dùng static method getInstance() theo yêu cầu đề bài
  static DatabaseConnection getInstance() {
    return _instance;
  }

  void connect() {
    print('Connected to database');
  }

  void disconnect() {
    print('Disconnected');
  }
}

void main() {
  // Tạo 2 biến tham chiếu đến instance
  DatabaseConnection db1 = DatabaseConnection.getInstance();
  DatabaseConnection db2 = DatabaseConnection.getInstance();

  db1.connect();
  db2.disconnect();

  // Kiểm tra xem chúng có cùng địa chỉ không
  bool isSame = identical(db1, db2);
  print('\ndb1 và db2 có cùng chung một địa chỉ bộ nhớ (instance) không? $isSame');
}
