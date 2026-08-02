import 'package:flutter/material.dart';
import '../models/models.dart';

// 📦 Model ສຳລັບເກັບຂໍ້ມູນການຂາຍແຕ່ລະບິນ
  class SaleTransaction {
    final String id;
    final DateTime date;
    final List<CartItem> items;
    final double totalAmount;
    final String paymentMethod;
    final String? customerName;

    SaleTransaction({
      required this.id,
      required this.date,
      required this.items,
      required this.totalAmount,
      required this.paymentMethod,
      this.customerName,
    });
  }
class MiniMartProvider with ChangeNotifier {
  // 🏷️ ຂໍ້ມູນໝວດໝູ່ (Categories)
  final List<String> _categories = ["ເຄື່ອງດື່ມ", "ຂະໜົມຂົບຄ້ຽວ", "ອາຫານແຫ້ງ", "ຂອງໃຊ້ໃນເຮືອນ"];

  // 📦 ຂໍ້ມູນສິນຄ້າ (Products)
  final List<Product> _products = [
    Product(id: "P001", name: "ນ້ຳດື່ມບໍລິສຸດ 600ml", price: 5000, category: "ເຄື່ອງດື່ມ"),
    Product(id: "P002", name: "ນົມສົດລົດຈືດ 250ml", price: 12000, category: "ເຄື່ອງດື່ມ"),
    Product(id: "P003", name: "ມັນຝຣັ່ງທອດ Lay s", price: 15000, category: "ຂະໜົມຂົບຄ້ຽວ"),
    Product(id: "P004", name: "ບະໝີ່ກິ່ງສຳເລັດຮູບ", price: 6000, category: "ອາຫານແຫ້ງ"),
    Product(id: "P005", name: "ແຟບຊັກເຄື່ອງ Pro", price: 28000, category: "ຂອງໃຊ້ໃນເຮືອນ"),
  ];
  
  // 👥 ຂໍ້ມູນລູກຄ້າ (Customers)
  final List<Customer> _customers = [
    Customer(id: "C001", name: "ທ່ານ ສົມສັກ ໄຊຍະວົງ", phone: "020 55512345",points: 100),
    Customer(id: "C002", name: "ນາງ ມານີ ວັນນາ", phone: "020 99988877",points: 50),
  ];

  final Map<String, CartItem> _cart = {};
  Customer? _selectedCustomer;

  // Getters
  List<String> get categories => _categories;
  List<Product> get products => _products;
  List<Customer> get customers => _customers;
  Map<String, CartItem> get cart => _cart;
  Customer? get selectedCustomer => _selectedCustomer;

  double get subTotal => _cart.values.fold(
        0,
        (sum, item) => sum + (item.product.price * item.quantity),
      );
  double get tax => subTotal * 0.10; // VAT 10%
  double get grandTotal => subTotal + tax;

  // ==========================================
  // 🏷️ CATEGORY MANAGEMENT
  // ==========================================

  void addCategory(String categoryName) {
    final trimmedName = categoryName.trim();
    if (trimmedName.isNotEmpty && !_categories.contains(trimmedName)) {
      _categories.add(trimmedName);
      notifyListeners();
    }
  }

  void editCategory(String oldName, String newName) {
    final trimmedNewName = newName.trim();
    final index = _categories.indexOf(oldName);
    
    if (index != -1 && trimmedNewName.isNotEmpty && oldName != trimmedNewName) {
      _categories[index] = trimmedNewName;
      
      // อັບເດດ Category ໃຫ້ສິນຄ້າທຸກໂຕທີ່ໃຊ້ Category ເກົ່ານີ້
      for (var i = 0; i < _products.length; i++) {
        if (_products[i].category == oldName) {
         _products[i] = Product(
            id: _products[i].id,
            name: _products[i].name,
            price: _products[i].price,
            category: trimmedNewName,
          );
        }
      }
      notifyListeners();
    }
  }

  void deleteCategory(String categoryName) {
    _categories.remove(categoryName);
    // ຖ້າລົບ Category ໃດ, ສິນຄ້າທີ່ຢູ່ໃນ Category ນັ້ນຈະຖືກປ່ຽນເປັນ "ບໍ່ມີໝວດໝູ່"
    for (var i = 0; i < _products.length; i++) {
      if (_products[i].category == categoryName) {
          _products[i] = Product(
          id: _products[i].id,
          name: _products[i].name,
          price: _products[i].price,
          category: "ທົ່ວໄປ",
        );
      }
    }
    notifyListeners();
  }

  // ==========================================
  // 🛒 CART & CUSTOMER SELECTION LOGIC
  // ==========================================

  void selectCustomer(Customer? customer) {
    _selectedCustomer = customer;
    notifyListeners();
  }

  void addToCart(Product product) {
    if (_cart.containsKey(product.id)) {
      _cart[product.id]!.quantity++;
    } else {
      _cart[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void removeFromCart(Product product) {
    if (!_cart.containsKey(product.id)) return;
    if (_cart[product.id]!.quantity > 1) {
      _cart[product.id]!.quantity--;
    } else {
      _cart.remove(product.id);
    }
    notifyListeners();
  }

  void clearCart() {
    _cart.clear();
    _selectedCustomer = null;
    notifyListeners();
  }

  // ==========================================
  // 📦 PRODUCT MANAGEMENT LOGIC
  // ==========================================

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void updateProduct(Product product) {
    int index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;

      // 🔄 ອັບເດດຂໍ້ມູນ product ໃນ Cart ໃຫ້ນຳ (ຖ້າມີໃນ Cart)
      if (_cart.containsKey(product.id)) {
        _cart[product.id] = CartItem(
          product: product,
          quantity: _cart[product.id]!.quantity,
        );
      }
      notifyListeners();
    }
  }

  void saveProduct(Product product, bool isEdit) {
    if (isEdit) {
      updateProduct(product);
    } else {
      addProduct(product);
    }
  }

  void deleteProduct(String id) {
    _products.removeWhere((p) => p.id == id);
    _cart.remove(id);
    notifyListeners();
  }

  // ==========================================
  // 👥 CUSTOMER MANAGEMENT LOGIC
  // ==========================================

  void saveCustomer(Customer customer, [bool isEdit = false]) {
    if (isEdit) {
      int index = _customers.indexWhere((c) => c.id == customer.id);
      if (index != -1) {
        _customers[index] = customer;
        // ຖ້າລູກຄ້າທີ່ຖືກແກ້ໄຂແມ່ນລູກຄ້າທີ່ເລືອກໄວ້ໃນ Cart ໃຫ້ອັບເດດນຳ
        if (_selectedCustomer?.id == customer.id) {
          _selectedCustomer = customer;
        }
      }
    } else {
      _customers.add(customer);
    }
    notifyListeners();
  }

  void deleteCustomer(String id) {
    _customers.removeWhere((c) => c.id == id);
    if (_selectedCustomer?.id == id) _selectedCustomer = null;
    notifyListeners();
  }
  // ==========================================
  // 💰 CHECKOUT & POINTS LOGIC (ເພີ່ມໃໝ່)
  // ==========================================

  // 1. ຟັງຊັນ ຄິດໄລ່ແຕ້ມທີ່ຈະໄດ້ຮັບ (ອັດຕາ: 10,000 ₭ = 1 ແຕ້ມ)
  int calculateEarnedPoints(double totalAmount) {
    return (totalAmount / 10000).floor();
  }

  // 2. ຟັງຊັນ ຊຳລະເງິນ + ເພີ່ມແຕ້ມອັດໂນມັດ
  bool processCheckout({
    required String paymentMethod, // 'cash' ຫຼື 'qr'
    required double cashReceived,  // ເງິນສົດທີ່ຮັບມາ (ຖ້າເປັນ QR ໃຫ້ສົ່ງ grandTotal ມາ)
  }) {
    if (_cart.isEmpty) return false;

    // ຖ້າເລືອກລູກຄ້າໄວ້ ➔ ຄິດໄລ່ ແລະ ເພີ່ມແຕ້ມໃຫ້ລູກຄ້າອັດໂນມັດ
    if (_selectedCustomer != null) {
      int earnedPoints = calculateEarnedPoints(grandTotal);
      
      int index = _customers.indexWhere((c) => c.id == _selectedCustomer!.id);
      if (index != -1) {
        // ອັບເດດແຕ້ມລູກຄ້າ
        _customers[index] = Customer(
          id: _customers[index].id,
          name: _customers[index].name,
          phone: _customers[index].phone,
          points: _customers[index].points + earnedPoints,
        );
      }
    }

    // ເຄຼຍຕະກ້າສິນຄ້າ ແລະ ລຶບການເລືອກລູກຄ້າ
    clearCart();
    return true;
  }
  // 📊 ເກັບປະຫວັດການຂາຍທັງໝົດ
final List<SaleTransaction> _salesHistory = [];
List<SaleTransaction> get salesHistory => _salesHistory;

// ➕ ຟັງຊັນບັນທຶກບິນການຂາຍໃໝ່ (ເອີ້ນໃຊ້ຕອນຊຳລະເງິນສຳເລັດ)
void addSaleTransaction({
  required List<CartItem> cartItems,
  required double totalAmount,
  required String paymentMethod,
  String? customerName,
}) {
  final transactions = SaleTransaction(
    id: 'INV-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
    date: DateTime.now(),
    items: List.from(cartItems),
    totalAmount: totalAmount,
    paymentMethod: paymentMethod,
    customerName: customerName,
  );
  
  _salesHistory.insert(0, transactions); // ເອົາໄວ້ເທິງສຸດ
  notifyListeners();
}
}