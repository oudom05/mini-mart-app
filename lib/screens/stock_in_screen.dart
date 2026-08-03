import 'package:flutter/material.dart';

class StockInScreen extends StatefulWidget {
  const StockInScreen({super.key});

  @override
  State<StockInScreen> createState() => _StockInScreenState();
}

class _StockInScreenState extends State<StockInScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _qtyController = TextEditingController();
  final TextEditingController _costController = TextEditingController();
  final TextEditingController _supplierController = TextEditingController();
  final TextEditingController _invoiceController = TextEditingController();

  String? _selectedProduct;

    @override
    void dispose() {
      _qtyController.dispose();
      _costController.dispose();
      _supplierController.dispose();
      _invoiceController.dispose();
      super.dispose();
    }

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      // 🔙 ເພີ່ມ AppBar ພ້ອມປຸ່ມຍ້ອນກັບຢູ່ມຸມຊ້າຍເທິງ
      appBar: AppBar(
        title: const Text(
          'ຟອມບັນທຶກນຳເຂົ້າສິນຄ້າ',
          style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 81, 48, 46),
        iconTheme: const IconThemeData(color: Colors.white), // ໃຫ້ລູກສອນຍ້ອນກັບເປັນສີຂາວ
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 600),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ... (ໂຄ້ດຟອມປ້ອນຂໍ້ມູນດ້ານໃນຄືເກົ່າ) ...
                  const Text(
                    '📥 ລະບຸລາຍລະອຽດການນຳເຂົ້າ',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 81, 48, 46),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 1. ເລືອກສິນຄ້າ
                  DropdownButtonFormField<String>(
                    decoration: InputDecoration(
                      labelText: 'ເລືອກລາຍການສິນຄ້າ / ວັດຖຸດີບ',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    items: const [
                      DropdownMenuItem(value: '1', child: Text('ເມັດກາເຟ Arabica')),
                      DropdownMenuItem(value: '2', child: Text('ນົມສົດ (Lactose Free)')),
                      DropdownMenuItem(value: '3', child: Text('ແກ້ວ ແລະ ຝາປິດ 16 oz')),
                    ],
                    onChanged: (val) {
                      setState(() {
                        _selectedProduct = val;
                      });
                    },
                    validator: (val) => val == null ? 'ກະລຸນາເລືອກສິນຄ້າ' : null,
                  ),
                  const SizedBox(height: 16),

                  // 2. ຈຳນວນທີ່ນຳເຂົ້າ
                  TextFormField(
                    controller: _qtyController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'ຈຳນວນທີ່ນຳເຂົ້າເພີ່ມ (+)',
                      hintText: 'ເຊັ່ນ: 50',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    validator: (val) => (val == null || val.isEmpty) ? 'ກະລຸນາໃສ່ຈຳນວນ' : null,
                  ),
                  const SizedBox(height: 16),

                  // 3. ລາຄາຕົ້ນທຶນຕໍ່ໜ່ວຍ
                  TextFormField(
                    controller: _costController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'ລາຄາຕົ້ນທຶນຕໍ່ໜ່ວຍ (ກີບ)',
                      hintText: 'ເຊັ່ນ: 25000',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 4. ຊື່ຜູ້ສະໜອງ
                  TextFormField(
                    controller: _supplierController,
                    decoration: InputDecoration(
                      labelText: 'ຜູ້ສະໜອງ (Supplier / ຜູ້ມາສົ່ງ)',
                      hintText: 'ຊື່ຮ້ານ ຫຼື ບໍລິສັດ',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 5. ເລກທີໃບບິນ
                  TextFormField(
                    controller: _invoiceController,
                    decoration: InputDecoration(
                      labelText: 'ເລກທີໃບບິນ / ໃບສົ່ງຂອງ (ຖ້າມີ)',
                      hintText: 'INV-2026-001',
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 💾 ປຸ່ມບັນທຶກ
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 81, 48, 46),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('ບັນທຶກການນຳເຂົ້າສິນຄ້າສຳເລັດ!')),
                          );
                          Navigator.pop(context); // ບັນທຶກແລ້ວຣີບາຍກັບໜ້າເກົ່າ
                        }
                      },
                      child: const Text(
                        'ບັນທຶກການນຳເຂົ້າ',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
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