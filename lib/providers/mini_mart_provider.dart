import 'package:flutter/material.dart';
import '../models/models.dart';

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
    Customer(id: "C001", name: "ທ່ານ ສົມສັກ ໄຊຍະວົງ", phone: "020 55512345"),
    Customer(id: "C002", name: "ນາງ ມານີ ວັນນາ", phone: "020 99988877"),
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
    if (categoryName.trim().isNotEmpty && !_categories.contains(categoryName.trim())) {
      _categories.add(categoryName.trim());
      notifyListeners();
    }
  }

  void editCategory(String oldName, String newName) {
    final index = _categories.indexOf(oldName);
    if (index != -1 && newName.trim().isNotEmpty) {
      _categories[index] = newName.trim();
      
      for (var i = 0; i < _products.length; i++) {
        if (_products[i].category == oldName) {
          _products[i] = Product(
            id: _products[i].id,
            name: _products[i].name,
            price: _products[i].price,
            category: newName.trim(),
          );
        }
      }
      notifyListeners();
    }
  }

  void deleteCategory(String categoryName) {
    _categories.remove(categoryName);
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
    int index = _customers.indexWhere((c) => c.id == customer.id);
    if (index != -1) {
      _customers[index] = customer;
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
}