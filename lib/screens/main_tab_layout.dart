import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../constants/app_colors.dart';
import '../providers/auth_provider.dart';
import 'main_dashboard.dart';
import 'product_management_screen.dart';
import 'customer_management_screen.dart';
import 'sales_report_screen.dart'; // ໃຫ້ກວດເບິ່ງວ່າ path ເປັນຫຍັງ (ເຊັ່ນ '../screens/sales_report_screen.dart')

class MainTabLayout extends StatelessWidget {
  const MainTabLayout({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔍 ດຶງຂໍ້ມູນ Auth ເພື່ອກວດສອບ Role (Admin ຫຼື Staff)
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;
    final bool isAdmin = user?.role.toLowerCase() == 'admin';

    // 📋 ກຳນົດ Tabs ແລະ Screens ຕາມສິດຂອງ User
    // ຖ້າເປັນ Admin ເຫັນ 3 탭 (POS, ຈັດການສິນຄ້າ, ຈັດການລູກຄ້າ)
    // ຖ້າເປັນ Staff ເຫັນສະເພາະ POS ແລະ ຈັດການລູກຄ້າ (ຫຼື ປັບປ່ຽນຕາມຕ້ອງການ)
    final List<Widget> tabs = isAdmin
        ? const [
            Tab(
              child: Row(
                children: [
                  Icon(Icons.point_of_sale_rounded, size: 18),
                  SizedBox(width: 8),
                  Text('ໜ້າ POS ຂາຍ'),
                ],
              ),
            ),
            Tab(
              child: Row(
                children: [
                  Icon(Icons.inventory_2_rounded, size: 18),
                  SizedBox(width: 8),
                  Text('ຈັດການສິນຄ້າ'),
                ],
              ),
            ),
            Tab(
              child: Row(
                children: [
                  Icon(Icons.people_alt_rounded, size: 18),
                  SizedBox(width: 8),
                  Text('ຈັດການລູກຄ້າ'),
                ],
              ),
            ),
            // 📊 ເພີ່ມ Tab ນີ້ເຂົ້າມາໃຫ້ຄົບ 4 ໂຕ
            Tab(
              child: Row(
                children: [
                  Icon(Icons.bar_chart_rounded, size: 18),
                  SizedBox(width: 8),
                  Text('ລາຍງານຍອດຂາຍ'),
                ],
              ),
            ),
          ]
        : const [
            Tab(
              child: Row(
                children: [
                  Icon(Icons.point_of_sale_rounded, size: 18),
                  SizedBox(width: 8),
                  Text('ໜ້າ POS ຂາຍ'),
                ],
              ),
            ),
            Tab(
              child: Row(
                children: [
                  Icon(Icons.people_alt_rounded, size: 18),
                  SizedBox(width: 8),
                  Text('ຈັດການລູກຄ້າ'),
                ],
              ),
            ),
          ];   

    final List<Widget> screens = isAdmin
        ? const [
            MainDashboard(),
            ProductManagementScreen(),
            CustomerManagementScreen(),
            SalesReportScreen(),
          ]
        : const [
            MainDashboard(),
            CustomerManagementScreen(),
          ];

    return DefaultTabController(
      length: tabs.length, // 🔢 ປັບຈຳນວນ Tab ຕາມສິດອັດຕະໂນມັດ
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: Column(
          children: [
            // 🔝 Custom Header ດີໄຊໃຫມ່
            Container(
              decoration: BoxDecoration(
                color: AppColors.primary,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.only(top: 16, left: 20, right: 20, bottom: 8),
              child: Column(
                children: [
                  // ☕ Top Bar: Logo + User Profile
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // ☕ Logo & App Name
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.local_cafe_rounded,
                              color: Colors.amberAccent,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Coffee POS',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 20,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),

                      // 👤 User Profile Card & Logout
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.2),
                          ),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundColor: Colors.amber.shade400,
                              child: Text(
                                user != null && user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                                style: TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user?.name ?? 'User',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  user?.role ?? 'Staff',
                                  style: const TextStyle(
                                    color: Colors.amberAccent,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 8),
                            Container(
                              height: 20,
                              width: 1,
                              color: Colors.white24,
                            ),
                            const SizedBox(width: 4),
                            // 🚪 Logout Icon
                            InkWell(
                              borderRadius: BorderRadius.circular(20),
                              onTap: () => authProvider.logout(),
                              child: const Padding(
                                padding: EdgeInsets.all(4.0),
                                child: Icon(
                                  Icons.logout_rounded,
                                  color: Colors.white70,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // 🏷️ TabBar ດີໄຊໃຫມ່ ແບບ Capsule Tabs (ປັບຕາມ Role)
                  Container(
                    height: 42,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(3),
                    child: TabBar(
                      isScrollable: false, // 👈 1. ປ່ຽນຈາກ true ເປັນ false
                      tabAlignment: TabAlignment.fill,
                      dividerColor: Colors.transparent,
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      labelColor: AppColors.primary,
                      unselectedLabelColor: Colors.white70,
                      labelStyle: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                      unselectedLabelStyle: const TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 13,
                      ),
                      tabs: tabs, // 👈 ໂຫລດລາຍຊື່ Tab ຕາມສິດ
                    ),
                  ),
                ],
              ),
            ),

            // 📱 ສ່ວນສະແດງເນື້ອຫາ (TabBarView)
            Expanded(
              child: TabBarView(
                children: screens, // 👈 ໂຫລດໜ້າຈໍຕາມສິດ
              ),
            ),
          ],
        ),
      ),
    );
  }
}