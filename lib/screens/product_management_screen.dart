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
    ScaffoldMessenger.of(context).hideCurrentSnackBar(); // ປິດອັນເກົ່າກ່ອນ (ຖ້າມີ)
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
        behavior: SnackBarBehavior.floating, // ເຮັດໃຫ້ SnackBar ລອຍງາມໆ
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2), // ແສດງ 2 ວິນາທີ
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
                              // 🔔 ສະແດງແຈ້ງເຕືອນ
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
                // 🔔 ສະແດງແຈ້ງເຕືອນ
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
                  // 🔔 ສະແດງແຈ້ງເຕືອນ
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
 // 📌 NOTE: 📦 Pop-up ຟອມເພີ່ມ / ແກ້ໄຂ ສິນຄ້າ
  void showProductForm(BuildContext context, {Product? product}) {
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    final nameController = TextEditingController(text: product?.name ?? '');
    final priceController = TextEditingController(text: product != null ? product.price.toStringAsFixed(0) : '');
    
    // ⚙️ ຕົວແປສຳລັບ Switch ຕັ້ງຄ່າ Pop-up ຄວາມຫວານ (ຄ່າເລີ່ມຕົ້ນດຶງຈາກສິນຄ້າເດີມ ຫຼື false)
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
                    // ⚙️ ປຸ່ມ Switch ສຳລັບຕັ້ງຄ່າ Pop-up ຄວາມຫວານ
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
                      hasOptions: hasOptions, // 👈 ບັນທຶກຄ່າ hasOptions ທີ່ຕັ້ງຄ່າ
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
                // 🔔 ສະແດງແຈ້ງເຕືອນ ລົບສິນຄ້າສຳເລັດ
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
          floatingActionButton: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              FloatingActionButton.extended(
                heroTag: 'btnCategory',
                backgroundColor: Colors.blueGrey.shade700,
                onPressed: () => showCategoryManagerDialog(context),
                icon: const Icon(Icons.category, color: Colors.white),
                label: const Text(' ຈັດການໝວດໝູ່', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 12),
              FloatingActionButton.extended(
                heroTag: 'btnProduct',
                backgroundColor: AppColors.primary,
                onPressed: () => showProductForm(context),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('ເພີ່ມສິນຄ້າໃໝ່', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          body: Column(
            children: [
              // 🔍 Search Bar
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (val) {
                    setState(() {
                      _searchQuery = val;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'ຄົ້ນຫາຊື່ສິນຄ້າ...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear, color: Colors.grey),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {
                                _searchQuery = '';
                              });
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),

              // 🏷️ Category Filter Chips
              SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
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
                          ),
                        ),
                        selectedColor: AppColors.primary,
                        backgroundColor: Colors.grey.shade200,
                        checkmarkColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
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

              const Divider(height: 16, thickness: 1),

              // 📱 Product Cards List
              Expanded(
                child: filteredProducts.isEmpty
                    ? const Center(
                        child: Text(
                          'ບໍ່ພົບລາຍການສິນຄ້າ',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          final p = filteredProducts[index];

                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withValues(alpha: 0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        p.name.isNotEmpty ? p.name.substring(0, 1) : '?',
                                        style: const TextStyle(
                                          color: AppColors.primary,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 18,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          p.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                          decoration: BoxDecoration(
                                            color: Colors.grey.shade100,
                                            borderRadius: BorderRadius.circular(20),
                                            border: Border.all(color: Colors.grey.shade300),
                                          ),
                                          child: Text(
                                            p.category,
                                            style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Text(
                                    '${p.price.toStringAsFixed(0)} ₭',
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.green,
                                    ),
                                  ),
                                  const SizedBox(width: 12),

                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                                        onPressed: () => showProductForm(context, product: p),
                                        tooltip: 'ແກ້ໄຂ',
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                        onPressed: () => deleteProduct(context, p),
                                        tooltip: 'ລົບ',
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
        );
      },
    );
  }
}