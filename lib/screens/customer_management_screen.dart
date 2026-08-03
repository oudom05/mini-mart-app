import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../models/models.dart';
import '../providers/mini_mart_provider.dart';

class CustomerManagementScreen extends StatefulWidget {
  const CustomerManagementScreen({super.key});

  @override
  State<CustomerManagementScreen> createState() => _CustomerManagementScreenState();
}

class _CustomerManagementScreenState extends State<CustomerManagementScreen> {
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // 🔔 SnackBar ແຈ້ງເຕືອນ ( Toast Notification )
  void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(Icons.check_circle_outline, color: Colors.white),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
              ),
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

  // 👤 Pop-up ຟອມ ເພີ່ມ / ແກ້ໄຂ ລູກຄ້າ
  void showCustomerForm(BuildContext context, {Customer? customer}) {
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    final nameController = TextEditingController(text: customer?.name ?? '');
    final phoneController = TextEditingController(text: customer?.phone ?? '');
    final pointsController = TextEditingController(text: (customer?.points ?? 0).toString());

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
              Text(
                customer == null ? ' ເພີ່ມລູກຄ້າໃໝ່' : ' ແກ້ໄຂຂໍ້ມູນລູກຄ້າ',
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
                    labelText: 'ຊື່ ແລະ ນາມສະກຸນ',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'ເບີໂທລະສັບ (Phone Number)',
                    prefixIcon: Icon(Icons.phone),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: pointsController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'ແຕ້ມສະສົມ (Points)',
                    prefixIcon: Icon(Icons.star, color: Colors.amber),
                    border: OutlineInputBorder(),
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
                final name = nameController.text.trim();
                final phone = phoneController.text.trim();
                final points = int.tryParse(pointsController.text.trim()) ?? 0;

                if (name.isEmpty || phone.isEmpty) return;

                final isEdit = customer != null;
                final newCustomer = Customer(
                  id: customer?.id ?? "C${DateTime.now().millisecondsSinceEpoch}",
                  name: name,
                  phone: phone,
                  points: points,
                );

                provider.saveCustomer(newCustomer, isEdit);
                Navigator.pop(dialogContext);

                _showSuccessSnackBar(
                  context,
                  isEdit ? 'ອັບເດດຂໍ້ມູນລູກຄ້າ "$name" ສຳເລັດ!' : 'ເພີ່ມລູກຄ້າ "$name" ສຳເລັດແລ້ວ!',
                );
              },
              child: Text(
                customer == null ? 'ບັນທຶກ' : 'ອັບເດດ',
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  // ⚠️ Pop-up ຢືນຢັນການລົບລູກຄ້າ
  void deleteCustomer(BuildContext context, Customer customer) {
    final provider = Provider.of<MiniMartProvider>(context, listen: false);
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text('ຢືນຢັນການລົບ', style: TextStyle(fontWeight: FontWeight.bold)),
          content: Text('ທ່ານຕ້ອງການລົບລູກຄ້າ "${customer.name}" ແທ້ບໍ?'),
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
                provider.deleteCustomer(customer.id);
                Navigator.pop(dialogContext);
                _showSuccessSnackBar(context, 'ລົບລູກຄ້າ "${customer.name}" ສຳເລັດແລ້ວ!');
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
        final filteredCustomers = provider.customers.where((c) {
          final query = _searchQuery.toLowerCase();
          return c.name.toLowerCase().contains(query) || c.phone.contains(query);
        }).toList();

        return Scaffold(
          body: Column(
            children: [
              // 🔍 ປຸ່ມເພີ່ມລູກຄ້າໃໝ່ ແລະ ຊ່ອງຄົ້ນຫາ ຢູ່ດ້ານເທິງນອກຕາຕະລາງໃນແຖວດຽວກັນ
              // 🔍 ປຸ່ມເພີ່ມລູກຄ້າໃໝ່ ແລະ ຊ່ອງຄົ້ນຫາ ມາລຽງຢູ່ຝ່າຍຊ້າຍມືນຳກັນ
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    // 1. ປຸ່ມເພີ່ມລູກຄ້າໃໝ່
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: () => showCustomerForm(context),
                      icon: const Icon(Icons.person_add, color: Colors.white, size: 16),
                      label: const Text('ເພີ່ມລູກຄ້າໃໝ່', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                    ),
                    const SizedBox(width: 12), // 👈 เว้นระยะห่างระหว่างปุ่มกับช่องค้นหา

                    // 2. ຊ່ອງຄົ້ນຫາ (ຢູ່ທາງຊ້າຍຄຽງຄູ່ກັນ)
                    SizedBox(
                      width: 250,
                      height: 40,
                      child: TextField(
                        controller: _searchController,
                        onChanged: (val) {
                          setState(() {
                            _searchQuery = val;
                          });
                        },
                        decoration: InputDecoration(
                          hintText: 'ຄົ້ນຫາດ້ວຍຊື່ ຫຼື ເບີໂທ...',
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

              // 📊 ຕາຕະລາງ DataTable ທີ່ມີຂອບ ແລະ ຍືດເຕັມຈໍດ້ານລ่าง
              Expanded(
                child: Container(
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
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
                    child: filteredCustomers.isEmpty
                        ? const Center(
                            child: Text('ບໍ່ພົບຂໍ້ມູນລູກຄ້າ', style: TextStyle(color: Colors.grey, fontSize: 16)),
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
                                      horizontalMargin: 16,
                                      columnSpacing: 24,
                                      columns: const [
                                        DataColumn(label: Text('ລະຫັດ', style: TextStyle(fontWeight: FontWeight.bold))),
                                        DataColumn(label: Text('ຊື່ລູກຄ້າ', style: TextStyle(fontWeight: FontWeight.bold))),
                                        DataColumn(label: Text('ເບີໂທລະສັບ', style: TextStyle(fontWeight: FontWeight.bold))),
                                        DataColumn(label: Text('ແຕ້ມສະສົມ', style: TextStyle(fontWeight: FontWeight.bold))),
                                        DataColumn(label: Text('ຈັດການ', style: TextStyle(fontWeight: FontWeight.bold))),
                                      ],
                                      rows: filteredCustomers.map((customer) {
                                        return DataRow(
                                          cells: [
                                            DataCell(
                                              Text(
                                                customer.id,
                                                style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                                              ),
                                            ),
                                            DataCell(
                                              Row(
                                                children: [
                                                  CircleAvatar(
                                                    radius: 16,
                                                    backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                                                    child: Text(
                                                      customer.name.isNotEmpty ? customer.name.substring(0, 1) : '?',
                                                      style: const TextStyle(
                                                        color: AppColors.primary,
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 12,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(customer.name, style: const TextStyle(fontWeight: FontWeight.w500)),
                                                ],
                                              ),
                                            ),
                                            DataCell(Text(customer.phone)),
                                            DataCell(
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: Colors.amber.shade50,
                                                  borderRadius: BorderRadius.circular(12),
                                                  border: Border.all(color: Colors.amber.shade300),
                                                ),
                                                child: Row(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    const Icon(Icons.star, color: Colors.amber, size: 16),
                                                    const SizedBox(width: 4),
                                                    Text(
                                                      '${customer.points} pt',
                                                      style: TextStyle(
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.amber.shade900,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                            DataCell(
                                              Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  IconButton(
                                                    icon: const Icon(Icons.edit_outlined, color: Colors.blue, size: 20),
                                                    onPressed: () => showCustomerForm(context, customer: customer),
                                                    tooltip: 'ແກ້ໄຂ',
                                                  ),
                                                  IconButton(
                                                    icon: const Icon(Icons.delete_outline, color: Colors.redAccent, size: 20),
                                                    onPressed: () => deleteCustomer(context, customer),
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
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}