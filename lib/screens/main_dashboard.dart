import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/models.dart';
import '../widgets/product_card.dart';

class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  // =========================================================================
  // 🚨 TODO: MOCK DATA (ລົບ/ແທນທີ່ດ້ວຍ API ໃນ Step 4)
  // =========================================================================
  String selectedCategory = 'ທັງໝົດ';
  final List<String> categories = ['ທັງໝົດ', 'ກາເຟ', 'ຊາ/ນົມ', 'ເບເກີຣີ','ເຄື່ອງດື່ມ','ຂອງຫວານ',];

  final List<Product> products = [
    Product(id: '1', name: 'Espresso', price: 25000, category: 'ກາເຟ'),
    Product(id: '2', name: 'Iced Latte', price: 30000, category: 'ກາເຟ'),
    Product(id: '3', name: 'Cappuccino', price: 30000, category: 'ກາເຟ'),
    Product(id: '4', name: 'Matcha Latte', price: 35000, category: 'ຊາ/ນົມ'),
    Product(id: '5', name: 'Thai Tea', price: 28000, category: 'ຊາ/ນົມ'),
    Product(id: '6', name: 'Croissant', price: 22000, category: 'ເບເກີຣີ'),
    Product(id: '7', name: 'pepsi', price: 15000, category: 'ເຄື່ອງດື່ມ'),
    Product(id: '8', name: 'wator', price: 30000, category: 'ເຄື່ອງດື່ມ'),
    Product(id: '9', name: 'Coca Cola', price: 15000, category: 'ເຄື່ອງດື່ມ'),
    Product(id: '10', name: 'cupcake', price: 45000, category: 'ຂອງຫວານ'),
    Product(id: '11', name: 'Honey Toast', price: 40000, category: 'ຂອງຫວານ'),
    Product(id: '12', name: 'Ice Cream Vanilla', price: 20000, category: 'ຂອງຫວານ'),
  ];
  // =========================================================================

  // 🛒 ຕະກ້າສິນຄ້າ (State ພາຍໃນ Flutter)
  final List<Map<String, dynamic>> cartItems = [];

  // 1. Show Pop-up ເລືອກ Detail ເຄື່ອງດື່ມ (ຫວານ / ຮ້ອນ-ເຢັນ)
  void showProductOptions(Product product) {
    if (product.category == 'ເບເກີຣີ' || product.category == 'ຂອງຫວານ'|| product.category == 'ເຄື່ອງດື່ມ') {
      addToCart(product, 'ປົກຕິ', '100%', 0);
      return;
    }

    String selectedType = 'ເຢັນ';
    String selectedSweetness = '100%';
    double extraPrice = 0;

    showDialog(
      context: context,
      builder: (context) {
        // 💥 ແກ້ໄຂຈາກ StatefulWidget ເປັນ StatefulBuilder
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text('ເລືອກ Option: ${product.name}'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ປະເພດເຄື່ອງດື່ມ:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Wrap(
                    spacing: 8,
                    children: ['ຮ້ອນ', 'ເຢັນ', 'ປັ່ນ (+5,000₭)'].map((type) {
                      final isSelected = (type.contains('ປັ່ນ') && selectedType == 'ປັ່ນ') ||
                          (type == selectedType);
                      return ChoiceChip(
                        label: Text(type),
                        selected: isSelected,
                        onSelected: (selected) {
                          setDialogState(() {
                            if (type.contains('ປັ່ນ')) {
                              selectedType = 'ປັ່ນ';
                              extraPrice = 5000;
                            } else {
                              selectedType = type;
                              extraPrice = 0;
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 12),
                  const Text('ລະດັບຄວາມຫວານ:', style: TextStyle(fontWeight: FontWeight.bold)),
                  Wrap(
                    spacing: 8,
                    children: ['0%', '25%', '50%', '100%'].map((sweet) {
                      return ChoiceChip(
                        label: Text(sweet),
                        selected: selectedSweetness == sweet,
                        onSelected: (selected) {
                          setDialogState(() {
                            selectedSweetness = sweet;
                          });
                        },
                      );
                    }).toList(),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ຍົກເລີກ'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  onPressed: () {
                    addToCart(product, selectedType, selectedSweetness, extraPrice);
                    Navigator.pop(context);
                  },
                  child: const Text('ເພີ່ມເຂົ້າຕະກ້າ', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // 2. ເພີ່ມສິນຄ້າເຂົ້າຕະກ້າ
  void addToCart(Product product, String type, String sweetness, double extraPrice) {
    setState(() {
      final finalPrice = product.price + extraPrice;
      final itemIndex = cartItems.indexWhere((item) =>
          item['product'].id == product.id &&
          item['type'] == type &&
          item['sweetness'] == sweetness);

      if (itemIndex >= 0) {
        cartItems[itemIndex]['quantity']++;
      } else {
        cartItems.add({
          'product': product,
          'type': type,
          'sweetness': sweetness,
          'price': finalPrice,
          'quantity': 1,
        });
      }
    });
  }

  // ຄິດໄລ່ເງິນລວມ
  double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));
  }

  // 3. Show Pop-up ຄິດເງິນ (Checkout & Cash Calculator)
  void showCheckoutDialog() {
    final TextEditingController cashController = TextEditingController();
    double cashGiven = 0;
    double change = 0;

    showDialog(
      context: context,
      builder: (context) {
        // 💥 ແກ້ໄຂຈາກ StatefulWidget ເປັນ StatefulBuilder
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('ຄິດໄລ່ເງິນ (Checkout)'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('ຍອດລວມຕ້ອງຈ່າຍ:', style: TextStyle(fontSize: 16)),
                      Text(
                        '${totalPrice.toStringAsFixed(0)} ₭',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  TextField(
                    controller: cashController,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'ຈຳນວນເງິນສົດທີ່ຮັບມາ (₭)',
                      border: OutlineInputBorder(),
                      suffixText: '₭',
                    ),
                    onChanged: (value) {
                      setDialogState(() {
                        cashGiven = double.tryParse(value) ?? 0;
                        change = cashGiven - totalPrice;
                      });
                    },
                  ),
                  const SizedBox(height: 15),
                  Container(
                    padding: const EdgeInsets.all(12),
                    color: change < 0 ? Colors.red[50] : Colors.green[50],
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          change < 0 ? 'ເງິນຍັງຂາດ:' : 'ເງິນທອນ:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: change < 0 ? Colors.red : Colors.green[800],
                          ),
                        ),
                        Text(
                          '${change.abs().toStringAsFixed(0)} ₭',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: change < 0 ? Colors.red : Colors.green[800],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('ຍົກເລີກ'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: cashGiven >= totalPrice ? Colors.green : Colors.grey,
                  ),
                  onPressed: cashGiven >= totalPrice
                      ? () {
                          // =========================================================================
                          // 🚨 TODO: MOCK DATA - ສຳເລັດການຂາຍ (ຍິງ API ບັນທຶກ Order ໃນ Step 4)
                          // =========================================================================
                          setState(() {
                            cartItems.clear();
                          });
                          Navigator.pop(context);
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('ຂາຍສຳເລັດ! ບັນທຶກອໍເດີ້ແລ້ວ')),
                          );
                        }
                      : null,
                  child: const Text('ຢືນຢັນການຊຳລະ', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredProducts = selectedCategory == 'ທັງໝົດ'
        ? products
        : products.where((p) => p.category == selectedCategory).toList();

    return Scaffold(
      // ❌ ບໍ່ຕ້ອງໃສ່ appBar ແລະ drawer ແລ້ວ 
      // ເພາະ MainTabLayout ເປັນຄົນຄຸມໃຫ້ແລ້ວ
      
      body: Row(
        children: [
          // -------------------------------------------------------------
          // ຝັ່ງຊ້າຍ: ເມນູ + Category (65%)
          // -------------------------------------------------------------
          Expanded(
            flex: 65,
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 45,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: categories.length,
                      itemBuilder: (context, index) {
                        final cat = categories[index];
                        final isSelected = cat == selectedCategory;
                        return Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ChoiceChip(
                            label: Text(cat),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: isSelected ? Colors.white : Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                            onSelected: (selected) {
                              setState(() {
                                selectedCategory = cat;
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        childAspectRatio: 0.8,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),
                      itemCount: filteredProducts.length,
                      itemBuilder: (context, index) {
                        final product = filteredProducts[index];
                        return ProductCard(
                          product: product,
                          onAddToCart: () => showProductOptions(product),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          const VerticalDivider(width: 1, thickness: 1),

          // -------------------------------------------------------------
          // ຝັ່ງຂວາ: ຕະກ້າ & Checkout (35%)
          // -------------------------------------------------------------
          Expanded(
            flex: 35,
            child: Container(
              color: Colors.grey[50],
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.shopping_cart, color: AppColors.primary),
                      SizedBox(width: 8),
                      Text('ລາຍການອໍເດີ້', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const Divider(),
                  Expanded(
                    child: cartItems.isEmpty
                        ? const Center(child: Text('ຍັງບໍ່ມີລາຍການໃນຕະກ້າ'))
                        : ListView.builder(
                            itemCount: cartItems.length,
                            itemBuilder: (context, index) {
                              final item = cartItems[index];
                              final Product p = item['product'];
                              final int qty = item['quantity'];
                              final double itemPrice = item['price'];

                              return ListTile(
                                dense: true,
                                title: Text('${p.name} (${item['type']})', style: const TextStyle(fontWeight: FontWeight.bold)),
                                subtitle: Text('ຫວານ ${item['sweetness']} | ${itemPrice.toStringAsFixed(0)} ₭ x $qty'),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '${(itemPrice * qty).toStringAsFixed(0)} ₭',
                                      style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary),
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                                      onPressed: () {
                                        setState(() {
                                          cartItems.removeAt(index);
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                  const Divider(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('ລວມທັງໝົດ:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text(
                        '${totalPrice.toStringAsFixed(0)} ₭',
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: cartItems.isEmpty ? null : showCheckoutDialog,
                      child: const Text(
                        'ຄິດເງິນ (Pay)',
                        style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}