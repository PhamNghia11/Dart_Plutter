class Product {
  String id;
  String name;
  double price;

  Product(this.id, this.name, this.price);

  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: \$${price.toStringAsFixed(2)})';
  }
}

class Cart {
  List<Product> items = [];

  // Thêm sản phẩm vào giỏ
  void addProduct(Product p) {
    items.add(p);
    print('Đã thêm: ${p.name}');
  }

  // Xóa sản phẩm khỏi giỏ theo id
  void removeProduct(String id) {
    int index = items.indexWhere((item) => item.id == id);
    if (index != -1) {
      print('Đã xóa: ${items[index].name}');
      items.removeAt(index);
    } else {
      print('Không tìm thấy sản phẩm với id: $id');
    }
  }

  // Tính tổng tiền
  double getTotal() {
    return items.fold(0, (sum, item) => sum + item.price);
  }

  // Hiển thị tất cả sản phẩm
  void displayCart() {
    print('\n--- DANH SÁCH GIỎ HÀNG ---');
    if (items.isEmpty) {
      print('Giỏ hàng trống!');
    } else {
      for (var item in items) {
        print(item);
      }
      print('=> Tổng cộng: \$${getTotal().toStringAsFixed(2)}');
    }
    print('--------------------------\n');
  }
}

void main() {
  Product p1 = Product('P01', 'Laptop Dell', 999.99);
  Product p2 = Product('P02', 'Chuột Logitech', 25.50);
  Product p3 = Product('P03', 'Bàn phím cơ', 75.00);

  Cart cart = Cart();
  
  cart.addProduct(p1);
  cart.addProduct(p2);
  cart.addProduct(p3);
  
  cart.displayCart();
  
  cart.removeProduct('P02');
  
  cart.displayCart();
}
