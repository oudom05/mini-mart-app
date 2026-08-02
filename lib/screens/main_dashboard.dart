import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/mini_mart_provider.dart';
import '../constants/app_colors.dart';
import '../services/receipt_service.dart';

// ============================================================================
// 📍 [MODULE 1: MAIN DASHBOARD CLASS] ໜ້າ POS ຂາຍສິນຄ້າ (ສິນຄ້າ + ຕະກ້າ)
// ============================================================================
class MainDashboard extends StatefulWidget {
  const MainDashboard({super.key});

  @override
  State<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends State<MainDashboard> {
  String _selectedCategory = "ທັງໝົດ";

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);

    // ກັ່ນຕອງສິນຄ້າຕາມໝວດໝູ່ທີ່ເລືອກ
    final filteredProducts = _selectedCategory == "ທັງໝົດ"
        ? provider.products
        : provider.products.where((p) => p.category == _selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Row(
        children: [
          // ------------------------------------------------------------------
          // 🛍️ [LEFT SIDE] ສ່ວນສະແດງໝວດໝູ່ ແລະ ລາຍການສິນຄ້າ
          // ------------------------------------------------------------------
          Expanded(
            flex: 2,
            child: Column(
              children: [
                // 🏷️ ແຖບເລືອກໝວດໝູ່ (Category Bar)
                Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  color: Colors.white,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildCategoryChip("ທັງໝົດ"),
                      ...provider.categories.map((cat) => _buildCategoryChip(cat)),
                    ],
                  ),
                ),
                const Divider(height: 1),

                // ☕ Grid ສະແດງລາຍການສິນຄ້າ (Product Grid)
                Expanded(
                  child: filteredProducts.isEmpty
                      ? const Center(child: Text("ບໍ່ມີສິນຄ້າໃນໝວດໝູ່ນີ້"))
                      : GridView.builder(
                          padding: const EdgeInsets.all(12),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            childAspectRatio: 0.85,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: filteredProducts.length,
                          itemBuilder: (context, index) {
                            final product = filteredProducts[index];
                            return Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(12),
                                  onTap: () {
                                    // 💡 ກວດສອບຈາກຄ່າທີ່ຕັ້ງຄ່າໄວ້ໃນ Product ໂດຍກົງ (hasOptions ຫຼື isDrink)
                                    // ຖ້າ Admin ຕັ້ງຄ່າໄວ້ວ່າໃຫ້ມີ Options ➔ ເດັ້ງ Pop-up, وإلا ➔ ລົງຕະກ້າທັນທີ
                                    bool needsOptions = product.hasOptions; // ຫຼື product.isDrink (ຂຶ້ນກັບຊື່ຕົວແປໃນ Product Model ຂອງເຈົ້າ)

                                    if (needsOptions) {
                                      showDrinkOptionsDialog(context, product);
                                    } else {
                                      provider.addToCart(product);
                                    }
                                  },
                                child: Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      CircleAvatar(
                                        backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                                        child: Icon(Icons.local_cafe, color: AppColors.primary),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        product.name,
                                        style: const TextStyle(fontWeight: FontWeight.bold),
                                        textAlign: TextAlign.center,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${product.price.toStringAsFixed(0)} ₭',
                                        style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),

          // ------------------------------------------------------------------
          // 🛒 [RIGHT SIDE] ສ່ວນຕະກ້າສິນຄ້າ, ຍອດລວມ ແລະ ປຸ່ມຄິດເງິນ
          // ------------------------------------------------------------------
          Container(
            width: 380,
            color: Colors.white,
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: const Color.fromARGB(255, 104, 83, 82),
                  child: const Row(
                    children: [
                      Icon(Icons.shopping_cart, color: Colors.white),
                      SizedBox(width: 8),
                      Text('ລາຍການສິນຄ້າໃນຕະກ້າ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                ),
                Expanded(
                  child: provider.cart.isEmpty
                      ? const Center(child: Text("ຍັງບໍ່ມີສິນຄ້າໃນຕະກ້າ", style: TextStyle(color: Colors.grey)))
                      : ListView.separated(
                          padding: const EdgeInsets.all(8),
                          itemCount: provider.cart.length,
                          separatorBuilder: (_, __) => const Divider(),
                          itemBuilder: (context, index) {
                            final item = provider.cart.values.toList()[index];
                            return ListTile(
                              title: Text(item.product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                              subtitle: Text('${item.product.price.toStringAsFixed(0)} ₭'),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                                    onPressed: () => provider.removeFromCart(item.product),
                                  ),
                                  Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline, color: Colors.green),
                                    onPressed: () => provider.addToCart(item.product),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    border: Border(top: BorderSide(color: Colors.grey.shade200)),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('ຍອດລວມທັງໝົດ:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                          Text('${provider.grandTotal.toStringAsFixed(0)} ₭', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green)),
                        ],
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color.fromARGB(255, 104, 83, 82),
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        onPressed: provider.cart.isEmpty
                            ? null
                            : () => showCheckoutDialog(context),
                        child: const Text('ຄິດເງິນ / ຊຳລະເງິນ', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryChip(String category) {
    final isSelected = _selectedCategory == category;
    return Padding(
      padding: const EdgeInsets.only(right: 8.0),
      child: ChoiceChip(
        label: Text(category),
        selected: isSelected,
        selectedColor: AppColors.primary,
        labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black),
        onSelected: (selected) {
          if (selected) setState(() => _selectedCategory = category);
        },
      ),
    );
  }
}

// ============================================================================
// 📍 [MODULE 1.5: DRINK OPTIONS DIALOG] Pop-up ເລືອກປະເພດ ແລະ ຄວາມຫວານ
// ============================================================================
void showDrinkOptionsDialog(BuildContext context, Product product) {
  String selectedType = 'ເຢັນ'; // ເຢັນ / ຮ້ອນ / ປັ່ນ
  String selectedSweetness = '100%'; // 0%, 25%, 50%, 100%

  showDialog(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('ເລືອກຣູບແບບ: ${product.name}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        content: SizedBox(
          width: 320,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('ປະເພດເຄື່ອງດື່ມ:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 6),
              Row(
                children: ['ຮ້ອນ', 'ເຢັນ', 'ປັ່ນ'].map((type) {
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2.0),
                      child: ChoiceChip(
                        label: Center(child: Text(type)),
                        selected: selectedType == type,
                        selectedColor: AppColors.primary.withValues(alpha: 0.2),
                        onSelected: (selected) {
                          if (selected) setState(() => selectedType = type);
                        },
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              const Text('ລະດັບຄວາມຫວານ:', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 6,
                children: ['0%', '25%', '50%', '100%'].map((sweet) {
                  return ChoiceChip(
                    label: Text(sweet),
                    selected: selectedSweetness == sweet,
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    onSelected: (selected) {
                      if (selected) setState(() => selectedSweetness = sweet);
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('ຍົກເລີກ', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              final provider = Provider.of<MiniMartProvider>(context, listen: false);
              
              // 💡 ສ້າງ Product ໃໝ່ທີ່ຕື່ມ Options ໃສ່ຊື່ ເພື່ອໃຫ້ເວລາພິມໃບບິນອອກມາ Barista ເຫັນຊັດເຈນ
              final customizedProduct = Product(
                id: product.id,
                name: '${product.name} ($selectedType, ຫວານ $selectedSweetness)',
                price: product.price,
                category: product.category,
              );

              provider.addToCart(customizedProduct);
              Navigator.pop(context);
            },
            child: const Text('ຢືນຢັນເພີ່ມລົງຕະກ້າ', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    ),
  );
}

// ============================================================================
// 📍 [MODULE 2: CHECKOUT DIALOG] Pop-up ຊຳລະເງິນ + ສະສົມແຕ້ມ + ສັ່ງພິມໃບບິນ
// ============================================================================
void showCheckoutDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const CheckoutDialog(),
  );
}

class CheckoutDialog extends StatefulWidget {
  const CheckoutDialog({super.key});

  @override
  State<CheckoutDialog> createState() => _CheckoutDialogState();
}

class _CheckoutDialogState extends State<CheckoutDialog> {
  final TextEditingController _cashController = TextEditingController();
  String _paymentMethod = 'cash';
  Customer? _selectedCustomer;

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    _selectedCustomer = provider.selectedCustomer;
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);
    final grandTotal = provider.grandTotal;
    final earnedPoints = provider.calculateEarnedPoints(grandTotal);

    double cashReceived = double.tryParse(_cashController.text) ?? 0;
    double change = cashReceived - grandTotal;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      titlePadding: EdgeInsets.zero,
      title: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            const Text('ຊຳລະເງິນ (Checkout)', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('${grandTotal.toStringAsFixed(0)} ₭', style: const TextStyle(color: Colors.amberAccent, fontSize: 28, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      content: SingleChildScrollView(
        child: SizedBox(
          width: 400,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('ລະຫັດສະມາຊິກ:', style: TextStyle(fontWeight: FontWeight.bold)),
                  const Spacer(),
                  if (_selectedCustomer != null)
                    TextButton.icon(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () {
                        setState(() {
                          _selectedCustomer = null;
                          provider.selectCustomer(null);
                        });
                      },
                      icon: const Icon(Icons.clear, size: 16, color: Colors.red),
                      label: const Text('ລູກຄ້າທົ່ວໄປ', style: TextStyle(color: Colors.red, fontSize: 12)),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Autocomplete<Customer>(
                initialValue: TextEditingValue(
                  text: _selectedCustomer != null 
                      ? '${_selectedCustomer!.name} (${_selectedCustomer!.phone})' 
                      : '',
                ),
                displayStringForOption: (Customer cust) => '${cust.name} (${cust.phone})',
                optionsBuilder: (TextEditingValue textEditingValue) {
                  if (textEditingValue.text.isEmpty) {
                    return const Iterable<Customer>.empty();
                  }
                  return provider.customers.where((Customer cust) {
                    final query = textEditingValue.text.toLowerCase();
                    return cust.phone.toLowerCase().contains(query) ||
                           cust.name.toLowerCase().contains(query);
                  });
                },
                onSelected: (Customer selection) {
                  setState(() {
                    _selectedCustomer = selection;
                    provider.selectCustomer(selection);
                  });
                },
                fieldViewBuilder: (context, controller, focusNode, onFieldSubmitted) {
                  return TextField(
                    controller: controller,
                    focusNode: focusNode,
                    decoration: InputDecoration(
                      hintText: 'ປ້ອນເບີໂທ ຫຼື ຊື່ລູກຄ້າ...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: controller.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.cancel, size: 18),
                              onPressed: () {
                                controller.clear();
                                setState(() {
                                  _selectedCustomer = null;
                                  provider.selectCustomer(null);
                                });
                              },
                            )
                          : null,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  );
                },
              ),
              if (_selectedCustomer != null) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      const Icon(Icons.stars, color: Colors.amber, size: 18),
                      const SizedBox(width: 6),
                      Text('ລູກຄ້າຈະໄດ້ຮັບ +$earnedPoints ແຕ້ມ (ແຕ້ມປະຈຸບັນ: ${_selectedCustomer!.points})',
                          style: TextStyle(fontSize: 12, color: Colors.amber.shade900, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
              const Divider(height: 24),
              const Text('ວິທີຊຳລະເງິນ:', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: ChoiceChip(
                      label: const Center(child: Text('ເງິນສົດ')),
                      selected: _paymentMethod == 'cash',
                      selectedColor: AppColors.primary.withValues(alpha: 0.2),
                      onSelected: (selected) {
                        if (selected) setState(() => _paymentMethod = 'cash');
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ChoiceChip(
                      label: const Center(child: Text(' ໂອນ QR')),
                      selected: _paymentMethod == 'qr',
                      selectedColor: Colors.blue.shade100,
                      onSelected: (selected) {
                        if (selected) setState(() => _paymentMethod = 'qr');
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (_paymentMethod == 'cash') ...[
                TextField(
                  controller: _cashController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'ເງິນສົດທີ່ຮັບມາ (₭)',
                    prefixIcon: const Icon(Icons.payments_outlined),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 10),
                Text('ເງິນທອນ: ${change >= 0 ? change.toStringAsFixed(0) : 0} ₭',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: change >= 0 ? Colors.green.shade700 : Colors.red)),
              ] else ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(10)),
                  child: const Column(
                    children: [
                      Icon(Icons.qr_code_2, size: 48, color: Colors.blue),
                      SizedBox(height: 4),
                      Text('ໃຫ້ລູກຄ້າສະແກນ QR ຢູ່ໜ້າຈໍ/ປ້າຍ', style: TextStyle(fontSize: 12, color: Colors.blue)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context), 
          child: const Text('ຍົກເລີກ', style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary, 
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
          onPressed: () {
            if (_paymentMethod == 'cash' && cashReceived < grandTotal) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('ຈຳນວນເງິນສົດບໍ່ພໍກັບຍອດຊຳລະ!'), backgroundColor: Colors.red),
              );
              return;
            }

            final cartItems = provider.cart.values.toList();
            final currentCustomer = _selectedCustomer;
            final currentGrandTotal = grandTotal;
            final earnedPoints = provider.calculateEarnedPoints(grandTotal);

            provider.processCheckout(
              paymentMethod: _paymentMethod, 
              cashReceived: _paymentMethod == 'cash' ? cashReceived : currentGrandTotal,
            );

            Navigator.pop(context);

            ReceiptService.showReceiptPreview(
              context,
              queueNumber: DateTime.now().second + 1,
              items: cartItems,
              grandTotal: currentGrandTotal,
              cashReceived: _paymentMethod == 'cash' ? cashReceived : currentGrandTotal,
              change: change >= 0 ? change : 0,
              paymentMethod: _paymentMethod,
              customer: currentCustomer,
              earnedPoints: earnedPoints,
            );
          },
          child: const Text('ຢືນຢັນການຊຳລະ & ສະແດງໃບບິນ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}