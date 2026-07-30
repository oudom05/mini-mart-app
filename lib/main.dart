import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => MiniMartProvider())],
      child: AdvancedMiniMartApp(),
    ),
  );
}

// Color palette constants
class AppColors {
  static const primary = Color(0xFF26C6DA);        // teal cyan
  static const onPrimary = Color(0xFF004D40);       // dark teal for text on primary
  static const secondary = Color(0xFFFF7043);      // deep orange
  static const accent = Color(0xFFAB47BC);         // purple
  static const success = Color(0xFF66BB6A);        // green
  static const background = Color(0xFFF5F5F5);
  static const surface = Color(0xFFFFFFFF);
  static const error = Color(0xFFEF5350);
}

class AdvancedMiniMartApp extends StatelessWidget {
  const AdvancedMiniMartApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SIT Pro Mini Mart',
      theme: ThemeData(
        colorScheme: ColorScheme.light(
          primary: AppColors.primary,
          onPrimary: AppColors.onPrimary,
          secondary: AppColors.secondary,
          onSecondary: Colors.white,
          surface: AppColors.surface,
          onSurface: Color(0xFF212121),
          error: AppColors.error,
        ).copyWith(secondary: AppColors.accent),
        appBarTheme: AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: AppColors.secondary,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: AppColors.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: AppColors.surface,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.primary, width: 2),
          ),
        ),
        useMaterial3: true,
      ),
      home: MiniMartMainDashboard(),
    );
  }
}

// =========================================================================
// DATA MODELS & STATE MANAGEMENT (BUSINESS LOGIC LAYER)
// =========================================================================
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

  Customer({required this.id, required this.name, required this.phone});
}

class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, required this.quantity});
}

class MiniMartProvider with ChangeNotifier {
  List<Product> _products = [
    Product(id: "P001", name: "ນ້ຳດື່ມບໍລິສຸດ 600ml", price: 5000, category: "เครื่องດື່ມ"),
    Product(id: "P002", name: "ນົມສົດລົດຈືດ 250ml", price: 12000, category: "เครื่องດື່ມ"),
    Product(id: "P003", name: "ມັນຝຣັ່ງທອດ Lay s", price: 15000, category: "ຂະໜົມຂົບຄ້ຽວ"),
    Product(id: "P004", name: "ບະໝີ່ກິ່ງສຳເລັດຮູບ", price: 6000, category: "ອາຫານແຫ້ງ"),
    Product(id: "P005", name: "ແຟບຊັກເຄື່ອງ Pro", price: 28000, category: "ຂອງໃຊ້ໃນເຮືອນ"),
  ];

  List<Customer> _customers = [
    Customer(id: "C001", name: "ທ່ານ ສົມສັກ ໄຊຍະວົງ", phone: "020 55512345"),
    Customer(id: "C002", name: "ນາງ ມານີ ວັນນາ", phone: "020 99988877"),
  ];

  Map<String, CartItem> _cart = {};
  Customer? _selectedCustomer;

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

  void saveProduct(Product product, bool isEdit) {
    if (isEdit) {
      int index = _products.indexWhere((p) => p.id == product.id);
      if (index != -1) _products[index] = product;
    } else {
      _products.add(product);
    }
    notifyListeners();
  }

  void deleteProduct(String id) {
    _products.removeWhere((p) => p.id == id);
    _cart.remove(id);
    notifyListeners();
  }

  void saveCustomer(Customer customer, bool isEdit) {
    if (isEdit) {
      int index = _customers.indexWhere((c) => c.id == customer.id);
      if (index != -1) _customers[index] = customer;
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

// =========================================================================
// PRESENTATION LAYER (MOBILE-OPTIMIZED UI - NO OVERFLOW)
// =========================================================================
class MiniMartMainDashboard extends StatelessWidget {
  // ຟັງຊັນເປີດ Bottom Sheet ສະແດງລາຍການໃນກະຕ່າ (Cart) ສຳລັບມືຖື
  void _showCartSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Consumer<MiniMartProvider>(
          builder: (context, provider, child) {
            return DraggableScrollableSheet(
              initialChildSize: 0.6,
              minChildSize: 0.4,
              maxChildSize: 0.85,
              expand: false,
              builder: (context, scrollController) {
                return Column(
                  children: [
                    Container(
                      margin: EdgeInsets.all(8),
                      width: 40,
                      height: 5,
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Text(
                        "ລາຍການໃນກະຕ່າ (${provider.cart.length})",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Divider(height: 1),
                    Expanded(
                      child: provider.cart.isEmpty
                          ? Center(
                              child: Text(
                                "ກະຕ່າຫວ່າງເປົ່າ",
                                style: TextStyle(color: Colors.grey),
                              ),
                            )
                          : ListView.builder(
                              controller: scrollController,
                              itemCount: provider.cart.length,
                              itemBuilder: (context, idx) {
                                final item = provider.cart.values.elementAt(
                                  idx,
                                );
                                return ListTile(
                                  title: Text(
                                    item.product.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "${item.product.price.toStringAsFixed(0)} x ${item.quantity}",
                                  ),
                                  trailing: Text(
                                    "${(item.product.price * item.quantity).toStringAsFixed(0)} ₭",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.teal,
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    Container(
                      padding: EdgeInsets.all(16),
                      color: Colors.blueGrey[900],
                      child: SafeArea(
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "ລວມທັງໝົດ (+VAT 10%):",
                                  style: TextStyle(color: Colors.grey[300]),
                                ),
                                Text(
                                  "${provider.grandTotal.toStringAsFixed(0)} ກີບ",
                                  style: TextStyle(
                                    color: Colors.amber,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                icon: Icon(Icons.payment),
                                label: Text(
                                  "ຊຳລະເງິນ / ອອກບິນ",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                  foregroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed:
                                    (provider.cart.isNotEmpty &&
                                        provider.selectedCustomer != null)
                                    ? () {
                                        Navigator.pop(
                                          context,
                                        ); // ປິດ Sheet ກ່ອນ
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                MiniMartReceiptPage(),
                                          ),
                                        );
                                      }
                                    : null,
                              ),
                            ),
                            if (provider.selectedCustomer == null)
                              Padding(
                                padding: const EdgeInsets.only(top: 8.0),
                                child: Text(
                                  "*ກະລຸນາເລືອກສະມາຊິກລູກຄ້າກ່ອນອອກບິນ",
                                  style: TextStyle(
                                    color: Colors.red[300],
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);
    final totalCartItems = provider.cart.values.fold(
      0,
      (sum, item) => sum + item.quantity,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "SIT Pro Mini Mart v2.0",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        elevation: 2,
        backgroundColor: Colors.white,
        shadowColor: Colors.black26,
      ),
      drawer: NavigationDrawerWidget(),
      // ປຸ່ມລອຍເປີดເບິ່ງກະຕ່າສິນຄ້າ (Floating Action Button) ພ້ອມ Badge ຕົວເລກ
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.blueGrey[900],
        foregroundColor: Colors.white,
        onPressed: () => _showCartSheet(context),
        icon: Badge(
          label: Text("$totalCartItems"),
          isLabelVisible: totalCartItems > 0,
          child: Icon(Icons.shopping_cart),
        ),
        label: Text("ເບິ່ງກະຕ່າ (${provider.grandTotal.toStringAsFixed(0)} ₭)"),
      ),
      body: Container(
        color: Colors.grey[50],
        child: Column(
          children: [
            // ສ່ວນເລືອກລູກຄ້າ
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: DropdownButtonFormField<Customer>(
                isExpanded: true, // ປ້ອງກັນຕົວໜັງສືລົ້ນຂອບ Dropdown
                decoration: InputDecoration(
                  labelText: "ເລືອກສະມາຊິກລູກຄ້າ (Select Member)",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  prefixIcon: Icon(Icons.badge, color: Colors.blueGrey),
                ),
                value: provider.selectedCustomer,
                items: provider.customers.map((c) {
                  return DropdownMenuItem(
                    value: c,
                    child: Text(
                      "${c.name} (${c.phone})",
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                }).toList(),
                onChanged: (customer) => provider.selectCustomer(customer),
              ),
            ),
            // ສ່ວນສະແດງລາຍການສິນຄ້າ GridView (ແກ້ໄຂບັນຫາ Overflow ແລ້ວ)
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.fromLTRB(12, 4, 12, 80),
                itemCount: provider.products.length,
                itemBuilder: (context, index) {
                  final p = provider.products[index];
                  final cartQty = provider.cart[p.id]?.quantity ?? 0;
                  return Card(
                    elevation: 1.5,
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                p.name,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              SizedBox(height: 4),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 6,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.blueGrey[50],
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text(
                                  p.category,
                                  style: TextStyle(
                                    color: Colors.blueGrey[700],
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "${p.price.toStringAsFixed(0)} ₭",
                            style: TextStyle(
                              color: Colors.teal[700],
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              if (cartQty > 0) ...[
                                GestureDetector(
                                  onTap: () => provider.removeFromCart(p),
                                  child: Icon(
                                    Icons.remove_circle,
                                    color: Colors.red[400],
                                    size: 26,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8.0,
                                  ),
                                  child: Text(
                                    "$cartQty",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                              GestureDetector(
                                onTap: () => provider.addToCart(p),
                                child: Icon(
                                  Icons.add_circle,
                                  color: Colors.teal,
                                  size: 26,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NavigationDrawerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blueGrey[900]),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.store, color: Colors.white, size: 40),
                SizedBox(height: 10),
                Text(
                  "SIT Mart Back Office",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.inventory, color: Colors.blueGrey),
            title: Text("ຈັດການຟອມສິນຄ້າ (Product Form)"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProductCrudPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(Icons.people, color: Colors.blueGrey),
            title: Text("ຈັດການຟອມລູກຄ້າ (Customer Form)"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CustomerCrudPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// =========================================================================
// FORMS MANAGEMENT SECTIONS (PRODUCT & CUSTOMER CRUD WITH VALIDATION)
// =========================================================================
class ProductCrudPage extends StatefulWidget {
  @override
  _ProductCrudPageState createState() => _ProductCrudPageState();
}

class _ProductCrudPageState extends State<ProductCrudPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  String _category = "ເຄື່ອງດື່ມ";

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _showForm(
    BuildContext context,
    MiniMartProvider provider,
    Product? product,
  ) {
    final isEdit = product != null;
    if (isEdit) {
      _nameController.text = product!.name;
      _priceController.text = product.price.toStringAsFixed(0);
      _category = product.category;
    } else {
      _nameController.clear();
      _priceController.clear();
      _category = "ເຄື່ອງດື່ມ";
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => StatefulBuilder(
        builder: (BuildContext context, StateSetter setModalState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  isEdit ? "ແກ້ໄຂຂໍ້ມູນສິນຄ້າ" : "ເພີ່ມສິນຄ້າໃໝ່",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(labelText: "ຊື່ສິນຄ້າ"),
                  validator: (v) => v!.trim().isEmpty
                      ? "ກະລຸນາປ້ອນຊື່ສິນຄ້າ"
                      : null, // Error Validation
                ),
                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(labelText: "ລາຄา (ກີບ)"),
                  validator: (v) => double.tryParse(v ?? "") == null
                      ? "ກະລຸນາປ້ອນຕົວເລກລາຄາ"
                      : null, // Error Validation
                ),
                DropdownButtonFormField<String>(
                  value: _category,
                  decoration: InputDecoration(labelText: "ໝວດໝູ່ສິນຄ້າ"),
                  items:
                      [
                            "ເຄື່ອງດື່ມ",
                            "ຂະໜົມຂົບຄ້ຽວ",
                            "ອາຫານແຫ້ງ",
                            "ຂອງໃຊ້ໃນເຮືອນ",
                          ]
                          .map(
                            (c) => DropdownMenuItem(value: c, child: Text(c)),
                          )
                          .toList(),
                  onChanged: (val) {
                    setModalState(() {
                      _category = val!;
                    });
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueGrey,
                    foregroundColor: Colors.white,
                    minimumSize: Size(double.infinity, 45),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final p = Product(
                        id: isEdit ? product!.id : DateTime.now().toString(),
                        name: _nameController.text,
                        price: double.parse(_priceController.text),
                        category: _category,
                      );
                      provider.saveProduct(p, isEdit);
                      Navigator.pop(context);
                    }
                  },
                  child: Text("ບັນທຶກຂໍ້ມູນສິນຄ້າ"),
                ),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("ຈັດການຟອມສິນຄ້າ")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        child: Icon(Icons.add, color: Colors.white),
        onPressed: () => _showForm(context, provider, null),
      ),
      body: ListView.builder(
        itemCount: provider.products.length,
        itemBuilder: (context, i) {
          final p = provider.products[i];
          return ListTile(
            title: Text(p.name, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
              "${p.price.toStringAsFixed(0)} ກີບ | ໝວດ: ${p.category}",
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showForm(context, provider, p),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => provider.deleteProduct(p.id),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CustomerCrudPage extends StatefulWidget {
  @override
  _CustomerCrudPageState createState() => _CustomerCrudPageState();
}

class _CustomerCrudPageState extends State<CustomerCrudPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _showForm(
    BuildContext context,
    MiniMartProvider provider,
    Customer? customer,
  ) {
    final isEdit = customer != null;
    if (isEdit) {
      _nameController.text = customer!.name;
      _phoneController.text = customer.phone;
    } else {
      _nameController.clear();
      _phoneController.clear();
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 20,
          right: 20,
          top: 20,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isEdit ? "ແກ້ໄຂຂໍ້ມູນລູກຄ້າ" : "ເພີ່ມລູກຄ້າສະມາຊິກໃໝ່",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: "ຊື່ ແລະ ນາມສະກຸນ"),
                validator: (v) => v!.trim().isEmpty ? "ກະລຸນາປ້ອນຊື່" : null,
              ),
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(labelText: "ເບີໂທຕິດຕໍ່"),
                validator: (v) => v!.trim().isEmpty ? "ກະລຸນາປ້ອນເບີໂທ" : null,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 45),
                ),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final c = Customer(
                      id: isEdit ? customer!.id : DateTime.now().toString(),
                      name: _nameController.text,
                      phone: _phoneController.text,
                    );
                    provider.saveCustomer(c, isEdit);
                    Navigator.pop(context);
                  }
                },
                child: Text("ບັນທຶກຂໍ້ມູນສະມາຊິກ"),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text("ຈັດການຟອມລູກຄ້າ")),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blueGrey,
        child: Icon(Icons.person_add, color: Colors.white),
        onPressed: () => _showForm(context, provider, null),
      ),
      body: ListView.builder(
        itemCount: provider.customers.length,
        itemBuilder: (context, i) {
          final c = provider.customers[i];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.blueGrey[100],
              child: Icon(Icons.person, color: Colors.blueGrey),
            ),
            title: Text(c.name, style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("ເບີໂທ: ${c.phone}"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showForm(context, provider, c),
                ),
                IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => provider.deleteCustomer(c.id),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// =========================================================================
// MINIMART RECEIPT PAGE (THERMAL SLIP DESIGN - DATA PASSING COMPLIANT)
// =========================================================================
class MiniMartReceiptPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("ໃບບິນຮັບເງິນ")),
      body: Container(
        color: Colors.grey[200],
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Container(
              padding: EdgeInsets.all(20),
              constraints: BoxConstraints(maxWidth: 360),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        Icon(Icons.receipt, color: Colors.blueGrey, size: 36),
                        SizedBox(height: 6),
                        Text(
                          "SIT MART ENTERPRISE",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
                        ),
                        Text(
                          "ນະຄອນຫຼວງວຽງຈັນ, ສປປ ລາວ",
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 11,
                          ),
                        ),
                        Text(
                          "--------------------------------------------------",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "ສະມາຊິກຜູ້ຊື້: ${provider.selectedCustomer?.name}",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "ເບີໂທລະສັບ: ${provider.selectedCustomer?.phone}",
                    style: TextStyle(fontSize: 12, color: Colors.grey[700]),
                  ),
                  Text(
                    "--------------------------------------------------",
                    style: TextStyle(color: Colors.grey),
                  ),

                  // ລາຍການສິນຄ້າ
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: provider.cart.length,
                    itemBuilder: (context, index) {
                      final item = provider.cart.values.elementAt(index);
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "${item.product.name} (x${item.quantity})",
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                            Text(
                              "${(item.product.price * item.quantity).toStringAsFixed(0)} ₭",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),

                  Text(
                    "--------------------------------------------------",
                    style: TextStyle(color: Colors.grey),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("ຍອດລວມສິນຄ້າ:", style: TextStyle(fontSize: 12)),
                      Text(
                        "${provider.subTotal.toStringAsFixed(0)} ₭",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("ພາສີ VAT 10%:", style: TextStyle(fontSize: 12)),
                      Text(
                        "${provider.tax.toStringAsFixed(0)} ₭",
                        style: TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "ຍອດຊຳລະສຸດທິ:",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "${provider.grandTotal.toStringAsFixed(0)} ₭",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.red[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Text(
                    "--------------------------------------------------",
                    style: TextStyle(color: Colors.grey),
                  ),

                  Center(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Text(
                        "ຂອບໃຈທີ່ໃຊ້ບໍລິການ (SIT Final Project)",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[500],
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 44),
                      backgroundColor: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () {
                      provider.clearCart();
                      Navigator.of(context).popUntil((route) => route.isFirst);
                    },
                    child: Text(
                      "ສຳເລັດການຂາຍ (Close & Clear)",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
