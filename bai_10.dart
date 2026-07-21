class Stack<T> {
  final List<T> _items = [];

  // Thêm phần tử vào đỉnh
  void push(T item) {
    _items.add(item);
  }

  // Lấy và xóa phần tử ở đỉnh
  T pop() {
    if (isEmpty()) {
      throw StateError('Stack is empty');
    }
    return _items.removeLast();
  }

  // Xem phần tử ở đỉnh mà không xóa
  T peek() {
    if (isEmpty()) {
      throw StateError('Stack is empty');
    }
    return _items.last;
  }

  // Kiểm tra rỗng
  bool isEmpty() {
    return _items.isEmpty;
  }

  // Trả về số lượng phần tử
  int size() {
    return _items.length;
  }
  
  @override
  String toString() {
    return _items.toString();
  }
}

void main() {
  print('--- Test Stack với kiểu String ---');
  Stack<String> stringStack = Stack<String>();
  stringStack.push('Dart');
  stringStack.push('Flutter');
  stringStack.push('Firebase');
  
  print('Stack hiện tại: $stringStack');
  print('Kích thước: ${stringStack.size()}');
  print('Phần tử đỉnh (peek): ${stringStack.peek()}');
  print('Lấy phần tử đỉnh ra (pop): ${stringStack.pop()}');
  print('Stack sau khi pop: $stringStack');
  
  print('\n--- Test Stack với kiểu int ---');
  Stack<int> intStack = Stack<int>();
  intStack.push(10);
  intStack.push(20);
  intStack.push(30);
  
  print('Stack int hiện tại: $intStack');
  print('Lấy phần tử đỉnh ra (pop): ${intStack.pop()}');
  print('Stack int sau khi pop: $intStack');
}
