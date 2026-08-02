import 'package:flutter/material.dart';
import '../screens/main_dashboard.dart'; // 💡 Import หน้าร้าน POS เพิ่มเข้ามา
import '../screens/product_crud_page.dart';
import '../screens/customer_crud_page.dart';
import '../screens/product_management_screen.dart';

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

          // 🛒 1. เมนู หน้า POS ขาย (Dashboard หลัก)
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

          // 📦 2. เมนู จัดการสินค้า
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

          const Divider(), // เส้นแบ่งกลุ่มเมนู

          // 📝 3. ฟอมสินค้า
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

          // 👥 4. ฟอมลูกค้า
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