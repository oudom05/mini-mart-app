import 'package:flutter/material.dart';
import '../screens/main_dashboard.dart'; 
import '../screens/product_crud_page.dart';
import '../screens/customer_crud_page.dart';
import '../screens/product_management_screen.dart';
import '../screens/stock_report_screen.dart';
import '../screens/stock_in_screen.dart'; // 💡 1. Import ໜ້າ Stock ທີ່ເຮົາສ້າງໃຫມ່ເຂົ້າມາ

class NavigationDrawerWidget extends StatelessWidget {
  const NavigationDrawerWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blueGrey[900]),
            child: const Column(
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

          // 🛒 1. ເມນູ ໜ້າ POS ຂາຍ (Dashboard หลัก)
          ListTile(
            leading: const Icon(Icons.point_of_sale, color: Colors.blueGrey),
            title: const Text("ໜ້າ POS ຂາຍ"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CheckoutDialog()),
              );
            },
          ),

          // 📦 2. ເມນູ ຈັດການສິນຄ້າ
          ListTile(
            leading: const Icon(Icons.inventory_2_outlined, color: Colors.blueGrey),
            title: const Text('ຈັດການສິນຄ້າ'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const ProductManagementScreen()),
              );
            },
          ),

          // 📊 3. ເມນູ ຈັດການສະຕ໊ອກ ແລະ ລາຍງານ (ທີ່ເພີ່ມໃໝ່)
          // 📊 3. ເມນູ ຈັດການສະຕ໊ອກ ແລະ ລາຍງານ
          ListTile(
            leading: const Icon(Icons.assessment, color: Colors.blueGrey),
            title: const Text('ລາຍງານ ແລະ ຈັດການສະຕ໊ອກ'),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const StockReportScreen()),
              );
            },
          ),

          // 📥 3.1 ເມນູ ນຳເຂົ້າສິນຄ້າ (ເພີ່ມໃໝ່ຢູ່ບ່ອນນີ້)
         

          const Divider(), // ເສັ້ນແບ່ງກຸ່ມເມນູ

          // 📝 4. ຟອມສິນຄ້າ
          ListTile(
            leading: const Icon(Icons.inventory, color: Colors.blueGrey),
            title: const Text("ຈັດການຟອມສິນຄ້າ (Product Form)"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProductCrudPage()),
              );
            },
          ),

          // 👥 5. ຟອມລູກຄ້າ
          ListTile(
            leading: const Icon(Icons.people, color: Colors.blueGrey),
            title: const Text("ຈັດການຟອມລູກຄ້າ (Customer Form)"),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CustomerCrudPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}