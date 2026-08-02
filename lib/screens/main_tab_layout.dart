import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import 'main_dashboard.dart';
import 'product_management_screen.dart'; // 👈 ເຊັກແຖວນີ້ດີໆວ່າຂຽນຖືກບໍ
import 'customer_crud_page.dart';

class MainTabLayout extends StatelessWidget {
  const MainTabLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Column(
          children: [
            // 🔝 Custom Header
            Container(
              color: AppColors.primary,
              width: double.infinity,
              padding: const EdgeInsets.only(top: 12, left: 16, right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '☕ Coffee POS System',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // TabBar 3 ເມນູ
                  const TabBar(
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    indicatorColor: Colors.white,
                    indicatorWeight: 3,
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.white60,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                    tabs: [
                      Tab(
                        icon: Icon(Icons.point_of_sale),
                        text: 'ໜ້າ POS ຂາຍ',
                      ),
                      Tab(
                        icon: Icon(Icons.inventory_2_outlined),
                        text: 'ຈັດການສິນຄ້າ',
                      ),
                      Tab(
                        icon: Icon(Icons.people),
                        text: 'ຈັດການລູກຄ້າ',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 📱 ສ່ວນສະແດງເນື້ອຫາ (ເອົາ const ຢູ່ໜ້າ Expanded ອອກແລ້ວ)
            Expanded(
              child: TabBarView(
                children: [
                  const MainDashboard(),
                  const ProductManagementScreen(),
                  const CustomerCrudPage(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}