class Product {
  final String id;
  String name;
  double price;
  String category;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
  });
}

class Customer {
  final String id;
  String name;
  String phone;

  Customer({
    required this.id, 
    required this.name, 
    required this.phone,
  });
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({
    required this.product, 
    required this.quantity,
  });
}