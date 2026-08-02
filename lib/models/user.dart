class User {
  final String id;
  final String username;
  final String name;
  final String role; // 'Admin' ຫຼື 'Cashier'

  User({
    required this.id,
    required this.username,
    required this.name,
    required this.role,
  });

  // ເຊັກວ່າມີສິດເປັນ Admin ບໍ
  bool get isAdmin => role == 'Admin';
}