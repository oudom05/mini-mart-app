import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../providers/mini_mart_provider.dart';

class MiniMartReceiptPage extends StatelessWidget {
  const MiniMartReceiptPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MiniMartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("ໃບບິນຮັບເງິນ (Receipt)"),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              provider.clearCart();
              Navigator.popUntil(context, (route) => route.isFirst);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Icon(
                      Icons.storefront,
                      size: 48,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "SIT Pro Mini Mart",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      "ໃບບິນຊຳລະເງິນຢ່າງເປັນທາງການ",
                      style: TextStyle(color: Colors.grey),
                    ),
                    const Divider(height: 30),
                    if (provider.selectedCustomer != null) ...[
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "ລູກຄ້າ: ${provider.selectedCustomer!.name}",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "ເບີໂທ: ${provider.selectedCustomer!.phone}",
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                      const Divider(height: 20),
                    ],
                    ...provider.cart.values.map(
                      (item) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "${item.product.name} (x${item.quantity})",
                                style: const TextStyle(fontSize: 14),
                              ),
                            ),
                            Text(
                              "${(item.product.price * item.quantity).toStringAsFixed(0)} ₭",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("ລວມຍອດກ່ອນ VAT:"),
                        Text("${provider.subTotal.toStringAsFixed(0)} ₭"),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text("ອາກອນມູນຄ່າເພີ່ມ VAT (10%):"),
                        Text("${provider.tax.toStringAsFixed(0)} ₭"),
                      ],
                    ),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "ຍອດລວມສຸດທິ:",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "${provider.grandTotal.toStringAsFixed(0)} ₭",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.done_all),
                label: const Text(
                  "ສຳເລັດລາຍການ (Done)",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  provider.clearCart();
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}