// Mixin 1: Logging
mixin Logger {
  void log(String message) {
    print('[${DateTime.now().toIso8601String()}] LOG: $message');
  }
}

// Mixin 2: Validator
mixin Validator {
  bool isValidEmail(String email) {
    return email.contains('@') && email.contains('.');
  }
}

// Class sử dụng cả 2 mixin
class UserService with Logger, Validator {
  void registerUser(String email) {
    log('Bắt đầu đăng ký cho email: $email');
    
    if (isValidEmail(email)) {
      log('Email hợp lệ. Đăng ký thành công!');
    } else {
      log('Email KHÔNG hợp lệ. Đăng ký thất bại!');
    }
  }
}

void main() {
  UserService userService = UserService();
  
  print('--- Test email hợp lệ ---');
  userService.registerUser('nguyenvana@gmail.com');
  
  print('\n--- Test email không hợp lệ ---');
  userService.registerUser('nguyenvanagmailcom');
}
