class Customer {
  final String id;
  final String name;
  final String phone;
  final int points;
  final double totalSpent;
  final DateTime createdDate;
   // 👈 ເພີ່ມ field ແຕ້ມສະສົມ

  Customer({
    required this.id,
    required this.name,
    required this.phone,
    this.points = 0,
    this.totalSpent = 0.0,
    DateTime? createdDate,
  }) : createdDate = createdDate ?? DateTime.now();

  Customer copyWith({
    String? id,
    String? name,
    String? phone,
    int? points,
    double? totalSpent,
    DateTime? createdDate,
  }) {
    return Customer(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      points: points ?? this.points,
      totalSpent: totalSpent ?? this.totalSpent,
      createdDate: createdDate ?? this.createdDate,
    );
  }
}