import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SalesReportScreen extends StatefulWidget {
  const SalesReportScreen({Key? key}) : super(key: key);

  @override
  _SalesReportScreenState createState() => _SalesReportScreenState();
}

class _SalesReportScreenState extends State<SalesReportScreen> {
  late String selectedMonth;
  late List<String> availableMonths;
  
  String selectedDay = 'all';
  List<String> availableDays = [];

  @override
  void initState() {
    super.initState();
    availableMonths = _generateLast6Months();
    selectedMonth = availableMonths.first;
    _updateDaysForSelectedMonth();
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
      backgroundColor: const Color(0xFFF8F9FA),
      
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ================= ຝັ່ງຊ້າຍ: Control Panel & Summary =================
            Expanded(
              flex: 1,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ເລືອກຊ່ວງເວລາ',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A2E2B),
                      ),
                    ),
                    const SizedBox(height: 12),
                    
                    // 1. Dropdown ເລືອກເດືອນ
                    DropdownButtonFormField<String>(
                      value: selectedMonth,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: availableMonths.map((String month) {
                        return DropdownMenuItem<String>(
                          value: month,
                          child: Text(_formatMonthLabel(month)),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedMonth = newValue!;
                          _updateDaysForSelectedMonth();
                        });
                      },
                    ),
                    const SizedBox(height: 16),

                    // 2. Dropdown ເລືອກວັນທີ
                    const Text(
                      'ເລືອກວັນທີ (ເຈາະຈົງ)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A2E2B),
                      ),
                    ),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedDay,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                      items: [
                        const DropdownMenuItem<String>(
                          value: 'all',
                          child: Text('--- ທັງໝົດເດືອນ ---'),
                        ),
                        ...availableDays.map((String day) {
                          String dayNumber = day.split('-').last;
                          return DropdownMenuItem<String>(
                            value: day,
                            child: Text('ວັນທີ $dayNumber/$selectedMonth'),
                          );
                        }).toList(),
                      ],
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedDay = newValue!;
                        });
                      },
                    ),

                    const SizedBox(height: 20),
                    const Divider(),
                    const SizedBox(height: 16),
                    
                    // Summary Card 1: ຍອດຂາຍລວມ (ຈັດເປັນ Card ຍ່ອຍ)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F8E9), // ສີຂຽວอ่อนສະອາດຕາ
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFC8E6C9)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'ຍອດຂາຍລວມທັງໝົດ',
                            style: TextStyle(fontSize: 14, color: Color(0xFF33691E), fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '0 ₭',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2E7D32),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: 16),

                    // Summary Card 2: ຈຳນວນບິນທີ່ຂາຍໄດ້ (ຈັດເປັນ Card ຍ່ອຍ)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3F2FD), // ສີຟ້າອ່ອນສະອາດຕາ
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFBBDEFB)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'ຈຳນວນບິນທີ່ຂາຍໄດ້',
                            style: TextStyle(fontSize: 14, color: Color(0xFF0D47A1), fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '0 ບິນ',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1565C0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 16),

            // ================= ຝັ່ງຂວາ: Transactions Table =================
            Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.all(16.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      selectedDay == 'all'
                          ? 'ປະຫວັດການຂາຍແຕ່ລະບິນ (ເດືອນ $selectedMonth)'
                          : 'ປະຫວັດການຂາຍແຕ່ລະບິນ (ວັນທີ $selectedDay)',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A2E2B),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.receipt_long_outlined, size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 12),
                            Text(
                              'ຍັງບໍ່ມີປະຫວັດການຂາຍໃນຊ່ວງເວລານີ້',
                              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}