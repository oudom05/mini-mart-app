import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;

  // Getter ເອົາຂໍ້ມູນ User ທີ່ Login ຢູ່
  User? get currentUser => _currentUser;

  // ເຊັກວ່າ Login ແລ້ວຫຼືຍັງ
  bool get isLoggedIn => _currentUser != null;

  // Mock Data ສຳລັບ test
  final List<Map<String, dynamic>> _mockUsers = [
    {
      'username': 'admin',
      'password': '123',
      'user': User(id: 'U001', username: 'admin', name: 'ເຈົ້າຂອງຮ້ານ (Admin)', role: 'Admin'),
    },
    {
      'username': 'cashier',
      'password': '123',
      'user': User(id: 'U002', username: 'cashier', name: 'ພະນັກງານຂາຍ', role: 'Cashier'),
    },
  ];

  // 🔑 ຟັງຊັນ Login
  bool login(String username, String password) {
    final found = _mockUsers.firstWhere(
      (u) => u['username'] == username.trim() && u['password'] == password.trim(),
      orElse: () => {},
    );

    if (found.isNotEmpty) {
      _currentUser = found['user'] as User;
      notifyListeners(); // ແຈ້ງ UI ໃຫ້ອັບເດດ
      return true; // Login ສຳເລັດ
    }

    return false; // Username/Password ຜິດ
  }

  // 🚪 ຟັງຊັນ Logout
  void logout() {
    _currentUser = null;
    notifyListeners();
  }
}