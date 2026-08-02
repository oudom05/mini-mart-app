import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../providers/mini_mart_provider.dart';
import '../constants/app_colors.dart';

class ProductCrudPage extends StatefulWidget {
  final Product? product; // ຖ້າສົ່ງ product ມາສະແດງວ່າເປັນການ "ແກ້ໄຂ", ຖ້າເປັນ null ສະແດງວ່າ "ເພີ່ມใหม่"

  const ProductCrudPage({super.key, this.product});

  @override
  State<ProductCrudPage> createState() => _ProductCrudPageState();
}

class _ProductCrudPageState extends State<ProductCrudPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;
  String? _selectedCategory;
  bool _hasOptions = false; // 👈 ຕົວແປສຳລັບເປີດ-ປິດ ໃຫ້ມີ Pop-up ຄວາມຫວານ/ປະເພດ

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product?.name ?? '');
    _priceController = TextEditingController(text: widget.product?.price != null ? widget.product!.price.toStringAsFixed(0) : '');
    _hasOptions = widget.product?.hasOptions ?? false;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    if (widget.product != null) {
      _selectedCategory = widget.product!.category;
    } else if (provider.categories.isNotEmpty) {
      _selectedCategory = provider.categories.first;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);
    final isEditing = widget.product != null;

    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: Text(isEditing ? 'ແກ້ໄຂຂໍ້ມູນສິນຄ້າ' : 'ເພີ່ມສິນຄ້າໃໝ່', style: const TextStyle(fontWeight: FontWeight.bold)),
      content: SizedBox(
        width: 400,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 📝 ຊື່ສິນຄ້າ
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'ຊື່ສິນຄ້າ',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) => value == null || value.isEmpty ? 'ກະລຸນາປ້ອນຊື່ສິນຄ້າ' : null,
                ),
                const SizedBox(height: 16),

                // 💰 ລາຄາ
                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'ລາຄາ (₭)',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'ກະລຸນາປ້ອນລາຄາ';
                    if (double.tryParse(value) == null) return 'ກະລຸນາປ້ອນຕົວເລກທີ່ຖືກຕ້ອງ';
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // 🏷️ ເລືອກໝວດໝູ່
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: InputDecoration(
                    labelText: 'ໝວດໝູ່',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  items: provider.categories.map((cat) {
                    return DropdownMenuItem(value: cat, child: Text(cat));
                  }).toList(),
                  onChanged: (value) => setState(() => _selectedCategory = value),
                ),
                const SizedBox(height: 16),

                // ⚙️ ປຸ່ມ Switch ຕັ້ງຄ່າ Pop-up ເຄື່ອງດື່ມ (ຄວາມຫວານ/ປະເພດ)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: SwitchListTile(
                    title: const Text('ຕ້ອງການ Pop-up ຄວາມຫວານ', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                    subtitle: const Text('ເປີດໃຊ້ສຳລັບເຄື່ອງດື່ມ/ກາເຟ', style: TextStyle(fontSize: 12, color: Colors.grey)),
                    value: _hasOptions,
                    activeColor: AppColors.primary,
                    onChanged: (bool value) {
                      setState(() {
                        _hasOptions = value;
                      });
                    },
                  ),
                ),
              ],
            ),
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
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              final name = _nameController.text.trim();
              final price = double.parse(_priceController.text);
              final category = _selectedCategory ?? 'ທັງໝົດ';

              if (isEditing) {
                // 🔄 ອັບເດດສິນຄ້າ
                final updatedProduct = Product(
                  id: widget.product!.id,
                  name: name,
                  price: price,
                  category: category,
                  hasOptions: _hasOptions,
                );
                provider.updateProduct(updatedProduct);
              } else {
                // ➕ ເພີ່ມສິນຄ້າໃໝ່
                final newProduct = Product(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  name: name,
                  price: price,
                  category: category,
                  hasOptions: _hasOptions,
                );
                provider.addProduct(newProduct);
              }

              Navigator.pop(context);
            }
          },
          child: Text(isEditing ? 'ບັນທຶກການແກ້ໄຂ' : 'ເພີ່ມສິນຄ້າ', style: const TextStyle(color: Colors.white)),
        ),
      ],
    );
  }
}