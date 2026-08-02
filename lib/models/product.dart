class Product {
  final String id;
  final String name;
  final double price;
  final String category;
  final bool hasOptions;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.category,
    this.hasOptions = false,
  });

  Product copyWith({
    String? id,
    String? name,
    double? price,
    String? category,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      category: category ?? this.category,
    );
  }
}