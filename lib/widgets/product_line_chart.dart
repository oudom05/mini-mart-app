import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class ProductLineChartWidget extends StatelessWidget {
  const ProductLineChartWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ຍອດຂາຍສິນຄ້າຍ້ອນຫຼັງ (7 ວັນລ່າສຸດ)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 220,
              child: LineChart(
                LineChartData(
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 20,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: Colors.grey.shade200,
                        strokeWidth: 1,
                      );
                    },
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        interval: 1,
                        getTitlesWidget: bottomTitleWidgets,
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 20,
                        getTitlesWidget: leftTitleWidgets,
                        reservedSize: 42,
                      ),
                    ),
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border(
                      bottom: BorderSide(color: Colors.grey.shade300, width: 1),
                      left: BorderSide(color: Colors.grey.shade300, width: 1),
                      right: const BorderSide(color: Colors.transparent),
                      top: const BorderSide(color: Colors.transparent),
                    ),
                  ),
                  minX: 0,
                  maxX: 6,
                  minY: 0,
                  maxY: 100,
                  lineBarsData: [
                    LineChartBarData(
                      spots: const [
                        FlSpot(0, 30),
                        FlSpot(1, 45),
                        FlSpot(2, 35),
                        FlSpot(3, 60),
                        FlSpot(4, 75),
                        FlSpot(5, 65),
                        FlSpot(6, 90),
                      ],
                      isCurved: true,
                      color: Colors.blueAccent,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: const FlDotData(show: true),
                      belowBarData: BarAreaData(
                        show: true,
                        // ປ່ຽນຈາກ withOpacity ມາເປັນ withValues ເພື່ອຮອງຮັບ Flutter ເວີຊັນໃໝ່
                        color: Colors.blueAccent.withValues(alpha: 0.15),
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

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey);
    Widget text;
    // ຮັບປະກັນວ່າບໍ່ມີເຄື່ອງໝາຍລົບ (-) ນຳໜ້າຕົວເລກ case
    switch (value.toInt()) {
      case 0: text = const Text('ຈ.', style: style); break;
      case 1: text = const Text('ອ.', style: style); break;
      case 2: text = const Text('ພ.', style: style); break;
      case 3: text = const Text('ພຖ.', style: style); break;
      case 4: text = const Text('ສຸ.', style: style); break;
      case 5: text = const Text('ເສ.', style: style); break;
      case 6: text = const Text('ອາ.', style: style); break;
      default: text = const Text('', style: style); break;
    }
    return SideTitleWidget(axisSide: meta.axisSide, child: text);
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey);
    return Text('${value.toInt()} ₭', style: style, textAlign: TextAlign.left);
  }
}