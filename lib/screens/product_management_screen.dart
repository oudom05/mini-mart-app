import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../models/models.dart';
import '../providers/mini_mart_provider.dart';

class ProductManagementScreen extends StatefulWidget {
  const ProductManagementScreen({super.key});

  @override
  State<ProductManagementScreen> createState() => _ProductManagementScreenState();
}

class _ProductManagementScreenState extends State<ProductManagementScreen> {
  String _selectedCategory = 'ທັງໝົດ';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // 📌 NOTE: 🔔 ຟັງຊັນສຳລັບສະແດງ SnackBar ແຈ້ງເຕືອນ ( Toast Message )
  void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar( 
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 10),
            Text(
              message,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
        backgroundColor: Colors.green.shade700,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // 📌 NOTE: 🏷️ Pop-up Dialog ຈັດການໝວດໝູ່
  void showCategoryManagerDialog(BuildContext context) {
    final categoryController = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Consumer<MiniMartProvider>(
          builder: (context, provider, child) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              titlePadding: const EdgeInsets.only(top: 8, left: 8, right: 16, bottom: 8),
              title: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(dialogContext),
                    tooltip: 'ປິດ',
                  ),
                  const SizedBox(width: 4),
                  const Icon(Icons.category, color: AppColors.primary),
                  const SizedBox(width: 8),
                  const Text('ຈັດການໝວດໝູ່ສິນຄ້າ', style: TextStyle(fontSize: 18)),
                ],
              ),
              content: SizedBox(
                width: 400,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: categoryController,
                            decoration: const InputDecoration(
                              labelText: 'ຊື່ໝວດໝູ່ໃໝ່',
                              border: OutlineInputBorder(),
                              isDense: true,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                          ),
                          onPressed: () {
                            final name = categoryController.text.trim();
                            if (name.isNotEmpty) {
                              provider.addCategory(name);
                              categoryController.clear();
                              _showSuccessSnackBar(context, 'ເພີ່ມໝວດໝູ່ "$name" ສຳເລັດແລ້ວ!');
                            }
                          },
                          child: const Text('ເພີ່ມ', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Divider(),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('ລາຍຊື່ໝວດໝູ່ທີ່ມີ:', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    const SizedBox(height: 8),
                    Flexible(
                      child: provider.categories.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(16.0),
                              child: Text('ຍັງບໍ່ມີໝວດໝູ່', style: TextStyle(color: Colors.grey)),
                            )
                          : ListView.builder(
                              shrinkWrap: true,
                              itemCount: provider.categories.length,
                              itemBuilder: (context, index) {
                                final cat = provider.categories[index];
                                return ListTile(
                                  dense: true,
                                  title: Text(cat, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500)),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit, size: 20, color: Colors.blue),
                                        onPressed: () => showEditCategoryDialog(context, provider, cat),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline, size: 20, color: Colors.red),
                                        onPressed: () => showDeleteCategoryDialog(context, provider, cat),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // 📌 NOTE: ⚠️ Pop-up ຢືນຢັນການລົບໝວດໝູ່
  void showDeleteCategoryDialog(BuildContext context, MiniMartProvider provider, String categoryName) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('ຢືນຢັນການລົບ', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text('ທ່ານຕ້ອງການລົບໝວດໝູ່ "$categoryName" ແທ້ບໍ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('ຍົກເລີກ', style: TextStyle(color: Colors.grey, fontSize: 16)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF44336),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                provider.deleteCategory(categoryName);
                if (_selectedCategory == categoryName) {
                  setState(() {
                    _selectedCategory = 'ທັງໝົດ';
                  });
                }
                Navigator.pop(dialogContext);
                _showSuccessSnackBar(context, 'ລົບໝວດໝູ່ "$categoryName" ສຳເລັດແລ້ວ!');
              },
              child: const Text('ລົບ', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  // 📌 NOTE: Dialog ແກ້ໄຂຊື່ໝວດໝູ່
  void showEditCategoryDialog(BuildContext context, MiniMartProvider provider, String currentName) {
    final editController = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          titlePadding: const EdgeInsets.only(top: 8, left: 8, right: 16, bottom: 8),
          title: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(dialogContext),
              ),
              const SizedBox(width: 4),
              const Text(' ແກ້ໄຂຊື່ໝວດໝູ່', style: TextStyle(fontSize: 18)),
            ],
          ),
          content: TextField(
            controller: editController,
            autofocus: true,
            decoration: const InputDecoration(border: OutlineInputBorder()),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('ຍົກເລີກ'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
              onPressed: () {
                final newName = editController.text.trim();
                if (newName.isNotEmpty) {
                  provider.editCategory(currentName, newName);
                  Navigator.pop(dialogContext);
                  _showSuccessSnackBar(context, 'ອັບເດດໝວດໝູ່ເປັນ "$newName" ສຳເລັດແລ້ວ!');
                }
              },
              child: const Text('ບັນທຶກ', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // 📌 NOTE: 📦 Pop-up ຟອມເພີ່ມ / ແກ້ໄຂ ສິນຄ້າ
  void showProductForm(BuildContext context, {Product? product}) {
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    final nameController = TextEditingController(text: product?.name ?? '');
    final priceController = TextEditingController(text: product != null ? product.price.toStringAsFixed(0) : '');
    
    bool hasOptions = product?.hasOptions ?? false;

    String selectedCat = (product != null && provider.categories.contains(product.category))
        ? product.category
        : (provider.categories.isNotEmpty ? provider.categories.first : '');

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              titlePadding: const EdgeInsets.only(top: 8, left: 8, right: 16, bottom: 8),
              title: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(dialogContext),
                    tooltip: 'ປິດ',
                  ),
                  const SizedBox(width: 4),
                  Text(
                    product == null ? ' ເພີ່ມສິນຄ້າໃໝ່' : ' ແກ້ໄຂສິນຄ້າ',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        labelText: 'ຊື່ສິນຄ້າ (Product Name)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: priceController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'ລາຄາ (Price ₭)',
                        border: OutlineInputBorder(),
                        suffixText: '₭',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: selectedCat.isNotEmpty ? selectedCat : null,
                      decoration: const InputDecoration(
                        labelText: 'ໝວດໝູ່ (Category)',
                        border: OutlineInputBorder(),
                      ),
                      items: provider.categories.map((cat) {
                        return DropdownMenuItem(value: cat, child: Text(cat));
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setDialogState(() {
                            selectedCat = value;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: SwitchListTile(
                        title: const Text('ຕ້ອງການ Pop-up ຄວາມຫວານ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                        subtitle: const Text('ສຳລັບເຄື່ອງດື່ມ/ກາເຟ', style: TextStyle(fontSize: 12)),
                        value: hasOptions,
                        activeColor: AppColors.primary,
                        onChanged: (bool value) {
                          setDialogState(() {
                            hasOptions = value;
                          });
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('ຍົກເລີກ'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                  onPressed: () {
                    if (nameController.text.isEmpty || priceController.text.isEmpty) return;

                    final productName = nameController.text.trim();
                    final newProduct = Product(
                      id: product?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                      name: productName,
                      price: double.tryParse(priceController.text) ?? 0,
                      category: selectedCat,
                      hasOptions: hasOptions,
                    );

                    if (product == null) {
                      provider.addProduct(newProduct);
                      Navigator.pop(dialogContext);
                      _showSuccessSnackBar(context, 'ເພີ່ມສິນຄ້າ "$productName" ສຳເລັດແລ້ວ!');
                    } else {
                      provider.updateProduct(newProduct);
                      Navigator.pop(dialogContext);
                      _showSuccessSnackBar(context, 'ອັບເດດສິນຄ້າ "$productName" ສຳເລັດແລ້ວ!');
                    }
                  },
                  child: Text(
                    product == null ? 'ບັນທຶກ' : 'ອັບເດດ',
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // 📌 NOTE: Pop-up ຢືນຢັນການລົບສິນຄ້າ
  void deleteProduct(BuildContext context, Product product) {
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('ຢືນຢັນການລົບ', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text('ທ່ານຕ້ອງການລົບລາຍການ "${product.name}" ແທ້ບໍ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('ຍົກເລີກ', style: TextStyle(color: Colors.grey, fontSize: 16)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF44336),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () {
                provider.deleteProduct(product.id);
                Navigator.pop(dialogContext);
                _showSuccessSnackBar(context, 'ລົບສິນຄ້າ "${product.name}" ສຳເລັດແລ້ວ!');
              },
              child: const Text('ລົບ', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<MiniMartProvider>(
      builder: (context, provider, child) {
        final filteredProducts = provider.products.where((p) {
          final matchesCategory = (_selectedCategory == 'ທັງໝົດ') || (p.category == _selectedCategory);
          final matchesSearch = p.name.toLowerCase().contains(_searchQuery.toLowerCase());
          return matchesCategory && matchesSearch;
        }).toList();

        final filterCategories = ['ທັງໝົດ', ...provider.categories];

        return Scaffold(
          body: Column(
            children: [
              // 🔍 ປຸ່ມຈັດການໝວດໝູ່ ແລະ ເພີ່ມສິນຄ້າ (ຍັງຄົງໄວ້ດ້ານເທິງນອກຕາຕະລາງ)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => showCategoryManagerDialog(context),
                      icon: const Icon(Icons.category, color: Colors.white, size: 16),
                      label: const Text('ຈັດການໝວດໝູ່', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => showProductForm(context),
                      icon: const Icon(Icons.add_shopping_cart, color: Colors.white, size: 16),
                      label: const Text('ເພີ່ມສິນຄ້າໃໝ່', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                  ],
                ),
              ),

              // 📱 ຕາຕະລາງຫຼັກທີ່ຫໍ່ຫຸ້ມດ້ວຍ Container ເພື່ອໃຫ້ເຫັນຂອບ ແລະ ເຕັມຈໍ
              Expanded(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300), // 👈 ເຮັດໃຫ້ເຫັນຂອບຕາຕະລາງ
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.02),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Column(
                      children: [
                        // 🏷️ ຫົວຕາຕະລາງ: ເອົາ Filter Chips ທັງ 5 ອັນ ແລະ ຊ່ອງຄົ້ນຫາມາວາງໄວ້ນຳກັນ
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          color: Colors.grey.shade50,
                          child: Row(
                            children: [
                              // Filter Chips 5 ອັນ
                              Expanded(
                                child: SizedBox(
                                  height: 40,
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: filterCategories.length,
                                    itemBuilder: (context, index) {
                                      final cat = filterCategories[index];
                                      final isSelected = cat == _selectedCategory;

                                      return Padding(
                                        padding: const EdgeInsets.only(right: 8.0),
                                        child: FilterChip(
                                          selected: isSelected,
                                          label: Text(
                                            cat,
                                            style: TextStyle(
                                              color: isSelected ? Colors.white : Colors.black87,
                                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                              fontSize: 13,
                                            ),
                                          ),
                                          selectedColor: AppColors.primary,
                                          backgroundColor: Colors.white,
                                          checkmarkColor: Colors.white,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(20),
                                            side: BorderSide(
                                              color: isSelected ? AppColors.primary : Colors.grey.shade300,
                                            ),
                                          ),
                                          onSelected: (selected) {
                                            setState(() {
                                              _selectedCategory = cat;
                                            });
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),

                              // ຊ່ອງຄົ້ນຫາສິນຄ້າຢູ່ຂວາສຸດ
                              SizedBox(
                                width: 250,
                                height: 38,
                                child: TextField(
                                  controller: _searchController,
                                  onChanged: (val) {
                                    setState(() {
                                      _searchQuery = val;
                                    });
                                  },
                                  decoration: InputDecoration(
                                    hintText: 'ຄົ້ນຫາສິນຄ້າ...',
                                    hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                                    prefixIcon: const Icon(Icons.search, size: 16, color: AppColors.primary),
                                    suffixIcon: _searchQuery.isNotEmpty
                                        ? IconButton(
                                            icon: const Icon(Icons.clear, color: Colors.grey, size: 14),
                                            onPressed: () {
                                              _searchController.clear();
                                              setState(() {
                                                _searchQuery = '';
                                              });
                                            },
                                          )
                                        : null,
                                    filled: true,
                                    fillColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey.shade400),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      borderSide: BorderSide(color: Colors.grey.shade300),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(height: 1, thickness: 1, color: Colors.grey),

                        // 📊 ເນື້ອໃນ DataTable ຍືດເຕັມพื้นที่
                        Expanded(
                          child: filteredProducts.isEmpty
                              ? const Center(
                                  child: Text(
                                    'ບໍ່ພົບລາຍການສິນຄ້າ',
                                    style: TextStyle(color: Colors.grey, fontSize: 16),
                                  ),
                                )
                              : LayoutBuilder(
                                  builder: (context, constraints) {
                                    return SingleChildScrollView(
                                      scrollDirection: Axis.vertical,
                                      child: SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: ConstrainedBox(
                                          constraints: BoxConstraints(minWidth: constraints.maxWidth),
                                          child: DataTable(
                                            headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
                                            border: TableBorder(
                                              horizontalInside: BorderSide(color: Colors.grey.shade200, width: 1),
                                            ),
                                            columns: const [
                                              DataColumn(label: Text('ຊື່ສິນຄ້າ', style: TextStyle(fontWeight: FontWeight.bold))),
                                              DataColumn(label: Text('ຄົງເຫຼືອ', style: TextStyle(fontWeight: FontWeight.bold))),
                                              DataColumn(label: Text('ຕົ້ນທຶນ / ລາຄາ', style: TextStyle(fontWeight: FontWeight.bold))),
                                              DataColumn(label: Text('ໝວດໝູ່', style: TextStyle(fontWeight: FontWeight.bold))),
                                              DataColumn(label: Text('ຈັດການ', style: TextStyle(fontWeight: FontWeight.bold))),
                                            ],
                                            rows: filteredProducts.map((p) {
                                              return DataRow(
                                                cells: [
                                                  DataCell(
                                                    Row(
                                                      children: [
                                                        Container(
                                                          width: 36,
                                                          height: 36,
                                                          decoration: BoxDecoration(
                                                            color: AppColors.primary.withValues(alpha: 0.1),
                                                            borderRadius: BorderRadius.circular(8),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              p.name.isNotEmpty ? p.name.substring(0, 1) : '?',
                                                              style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(width: 10),
                                                        Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                                                      ],
                                                    ),
                                                  ),
                                                  const DataCell(Text('-')),
                                                  DataCell(
                                                    Text(
                                                      '${p.price.toStringAsFixed(0)} ₭',
                                                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Container(
                                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                                      decoration: BoxDecoration(
                                                        color: Colors.grey.shade100,
                                                        borderRadius: BorderRadius.circular(12),
                                                        border: Border.all(color: Colors.grey.shade300),
                                                      ),
                                                      child: Text(p.category, style: const TextStyle(fontSize: 12)),
                                                    ),
                                                  ),
                                                  DataCell(
                                                    Row(
                                                      mainAxisSize: MainAxisSize.min,
                                                      children: [
                                                        IconButton(
                                                          icon: const Icon(Icons.edit_outlined, color: Colors.blue, size: 20),
                                                          onPressed: () => showProductForm(context, product: p),
                                                          tooltip: 'ແກ້ໄຂ',
                                                        ),
                                                        IconButton(
                                                          icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                                                          onPressed: () => deleteProduct(context, p),
                                                          tooltip: 'ລົບ',
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              );
                                            }).toList(),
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}