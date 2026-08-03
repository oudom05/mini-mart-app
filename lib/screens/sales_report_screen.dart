import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widgets/category_pie_chart.dart';
import '../widgets/product_line_chart.dart';

class SalesReportScreen extends StatefulWidget {
  const SalesReportScreen({Key? key}) : super(key: key);

  @override
  _SalesReportScreenState createState() => _SalesReportScreenState();
}

class _SalesReportScreenState extends State<SalesReportScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  late String selectedMonth;
  late List<String> availableMonths;
  String selectedDay = 'all';
  List<String> availableDays = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    availableMonths = _generateLast6Months();
    selectedMonth = availableMonths.first;
    _updateDaysForSelectedMonth();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<String> _generateLast6Months() {
    List<String> months = [];
    DateTime now = DateTime.now();
    for (int i = 0; i < 6; i++) {
      DateTime d = DateTime(now.year, now.month - i, 1);
      months.add(DateFormat('yyyy-MM').format(d));
    }
    return months;
  }

  void _updateDaysForSelectedMonth() {
    DateTime parsedMonth = DateFormat('yyyy-MM').parse(selectedMonth);
    int year = parsedMonth.year;
    int month = parsedMonth.month;
    int daysInMonth = DateTime(year, month + 1, 0).day;

    availableDays.clear();
    for (int i = 1; i <= daysInMonth; i++) {
      String dayFormatted = '$selectedMonth-${i.toString().padLeft(2, '0')}';
      availableDays.add(dayFormatted);
    }
    selectedDay = 'all';
  }
  
  String _formatMonthLabel(String yyyyMM) {
    DateTime parsedDate = DateFormat('yyyy-MM').parse(yyyyMM);
    String monthStr = DateFormat('MM').format(parsedDate);
    String yearStr = DateFormat('yyyy').format(parsedDate);
    if (yyyyMM == availableMonths.first) {
      return 'ເດືອນ $monthStr/$yearStr (ເດືອນປັດຈຸບັນ)';
    }
    return 'ເດືອນ $monthStr/$yearStr';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF), 
      body: Column(
        children: [
          // =================================================================
          // 🔘 ແຖບເລືອກແບບ Animated TabBar ທີ່ເລື່ອນສະມູທເຕັມປຸ່ມ
          // =================================================================
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            height: 50,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.grey.shade200, // ພື້ນຫຼັງແຖບສີເທົາອ່ອນ
              borderRadius: BorderRadius.circular(30),
            ),
            child: TabBar(
              controller: _tabController,
              indicatorSize: TabBarIndicatorSize.tab, // ໃຫ້ປຸ່ມສີນ້ຳຕານຍືດເຕັມຂະໜາດຊ່ອງ
              dividerColor: Colors.transparent, // ປິດເສັ້ນຂີດລຸ່ມມາດຕະຖານ
              indicator: BoxDecoration(
                color: const Color(0xFF4A2E2B), // ສີນ້ຳຕານເຂັ້ມ
                borderRadius: BorderRadius.circular(25),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey.shade700,
              labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              tabs: const [
                Tab(text: 'ສະຫຼຸບປະຈຳວັນ'),
                Tab(text: 'ປະຫວັດການຂາຍ'),
                Tab(text: 'ສິນຄ້າຂາຍດີ'),
              ],
            ),
          ),

          // =================================================================
          // 📄 ສ່ວນເນື້ອຫາ TabBarView (ປັດຈໍຊ້າຍ-ຂວາໄດ້ແບບສະມູທ)
          // =================================================================
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildTab1DailySummary(),
                _buildTab2TransactionHistory(),
                _buildTab3TopProducts(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // 📊 ຫນ້າ 1: ສະຫຼຸບປະຈຳວັນ & ກຣາບວົງມົມ
  // =========================================================================
  Widget _buildTab1DailySummary() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('ພາບລວມຍອດຂາຍ', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A2E2B))),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade100),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('ຍອດຂາຍລວມທັງໝົດ', style: TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.w500)),
                        SizedBox(height: 6),
                        Text('0 ₭', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(flex: 2, child: CategoryPieChartWidget()),
        ],
      ),
    );
  }

  // =========================================================================
  // 🧾 ຫນ້າ 2: ປະຫວັດການຂາຍແຕ່ລະບິນ
  // =========================================================================
  Widget _buildTab2TransactionHistory() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('ເລືອກຊ່ວງເວລາ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF4A2E2B))),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: selectedMonth,
                    decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)), contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8)),
                    items: availableMonths.map((String month) {
                      return DropdownMenuItem<String>(value: month, child: Text(_formatMonthLabel(month)));
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedMonth = newValue!;
                        _updateDaysForSelectedMonth();
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('ປະຫວັດການຂາຍແຕ່ລະບິນ ($selectedMonth)', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF4A2E2B))),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // 🏆 ຫນ້າ 3: ສິນຄ້າຂາຍດີ
  // =========================================================================
  Widget _buildTab3TopProducts() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4))]),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('🏆 5 ອັນດັບສິນຄ້າຂາຍດີ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF4A2E2B))),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(flex: 2, child: ProductLineChartWidget()),
        ],
      ),
    );
  }
}