// 📂 lib/widgets/category_pie_chart.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class CategoryPieChartWidget extends StatefulWidget {
  const CategoryPieChartWidget({super.key});

  @override
  State<CategoryPieChartWidget> createState() => _CategoryPieChartWidgetState();
}

class _CategoryPieChartWidgetState extends State<CategoryPieChartWidget> {
  int touchedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ສັດສ່ວນຍອດຂາຍຕາມໝວດໝູ່',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF4A2E2B)),
            ),
            const SizedBox(height: 16),
            
            // 👈 ใช้ Expanded ເພື່ອให้ກຣາບດຶງພື້ນທີ່ວ່າງທີ່ເຫຼືອທັງໝົດລົງມາແບບສົມສ່ວນ
            Expanded(
              child: Row(
                children: [
                  // ຝັ່ງຊ້າຍ: ສະແດງ Pie Chart ໃຫ້ໃຫຍ່ຂຶ້ນ
                  Expanded(
                    flex: 3,
                    child: PieChart(
                      PieChartData(
                        pieTouchData: PieTouchData(
                          touchCallback: (FlTouchEvent event, pieTouchResponse) {
                            setState(() {
                              if (!event.isInterestedForInteractions ||
                                  pieTouchResponse == null ||
                                  pieTouchResponse.touchedSection == null) {
                                touchedIndex = -1;
                                return;
                              }
                              touchedIndex =
                                  pieTouchResponse.touchedSection!.touchedSectionIndex;
                            });
                          },
                        ),
                        borderData: FlBorderData(show: false),
                        sectionsSpace: 3,
                        centerSpaceRadius: 50, // ເພີ່ມຂະໜາດວົງກົມກາງ
                        sections: showingSections(),
                      ),
                    ),
                  ),
                  
                  // ຝັ່ງຂວາ: ປ່ຽນ Indicator ມາເປັນ List ທາງຂວາຈະງາມກວ່າວາງລຸ່ມ
                  Expanded(
                    flex: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        _Indicator(color: Colors.blue, text: 'ເຄື່ອງດື່ມ (40%)', isSquare: false),
                        SizedBox(height: 12),
                        _Indicator(color: Colors.orange, text: 'ອາຫານ (25%)', isSquare: false),
                        SizedBox(height: 12),
                        _Indicator(color: Colors.purple, text: 'ຂອງຫວານ (20%)', isSquare: false),
                        SizedBox(height: 12),
                        _Indicator(color: Colors.green, text: 'ອື່ນໆ (15%)', isSquare: false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> showingSections() {
    return List.generate(4, (i) {
      final isTouched = i == touchedIndex;
      final fontSize = isTouched ? 18.0 : 14.0;
      final radius = isTouched ? 65.0 : 55.0;
      
      switch (i) {
        case 0:
          return PieChartSectionData(color: Colors.blue, value: 40, title: '40%', radius: radius, titleStyle: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.white));
        case 1:
          return PieChartSectionData(color: Colors.orange, value: 25, title: '25%', radius: radius, titleStyle: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.white));
        case 2:
          return PieChartSectionData(color: Colors.purple, value: 20, title: '20%', radius: radius, titleStyle: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.white));
        case 3:
          return PieChartSectionData(color: Colors.green, value: 15, title: '15%', radius: radius, titleStyle: TextStyle(fontSize: fontSize, fontWeight: FontWeight.bold, color: Colors.white));
        default:
          throw Error();
      }
    });
  }
}

class _Indicator extends StatelessWidget {
  final Color color;
  final String text;
  final bool isSquare;

  const _Indicator({required this.color, required this.text, required this.isSquare});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(shape: isSquare ? BoxShape.rectangle : BoxShape.circle, color: color),
        ),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF4A2E2B))),
      ],
    );
  }
}