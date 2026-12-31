
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sabinance/features/home/data/kline_chart_model.dart';

class KlineChart extends StatelessWidget {
  final List<KlineModel> candles;

  const KlineChart({
    super.key,
    required this.candles,
  });

  @override
  Widget build(BuildContext context) {
    if (candles.isEmpty) {
      return const Center(
        child: Text('No chart data available'),
      );
    }

    final prices = candles.map((data) => data.closePrice).toList();

    final minPrice = prices.reduce((a, b) => a < b ? a : b);
    final maxPrice = prices.reduce((a, b) => a > b ? a : b);

    final difference = maxPrice - minPrice;
    final padding = difference == 0 ? maxPrice * 0.01 : difference * 0.15;

    final spots = candles.asMap().entries.map((entry) {
      return FlSpot(
        entry.key.toDouble(),
        entry.value.closePrice,
      );
    }).toList();

    return SizedBox(
      height: 220,
      width: double.infinity,
      child: LineChart(
        LineChartData(
          minY: minPrice - padding,
          maxY: maxPrice + padding,

          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval:
                difference == 0 ? null : difference / 4,
          ),

          borderData: FlBorderData(show: false),

          titlesData: const FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            rightTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            topTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
          ),

          lineTouchData: LineTouchData(
            handleBuiltInTouches: true,
            touchTooltipData: LineTouchTooltipData(
              getTooltipItems: (touchedSpots) {
                return touchedSpots.map((spot) {
                  return LineTooltipItem(
                    '\$${spot.y.toStringAsFixed(2)}',
                    const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  );
                }).toList();
              },
            ),
          ),

          lineBarsData: [
            LineChartBarData(
              spots: spots,
              isCurved: true,
              color: Colors.blue,
              barWidth: 2.5,
              isStrokeCapRound: true,
              dotData: const FlDotData(show: false),
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue.withValues(alpha: 0.12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
