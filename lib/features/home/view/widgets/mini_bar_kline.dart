import 'package:flutter/material.dart';
import 'package:sabinance/utils/app_colors.dart';

class MiniBarChart extends StatelessWidget {
  final List<double> chartValues;

  const MiniBarChart({
    super.key,
    required this.chartValues,
  });

  @override
  Widget build(BuildContext context) {
    if (chartValues.isEmpty) {
      return const SizedBox(width: 70, height: 35);
    }

    final minValue = chartValues.reduce(
      (a, b) => a < b ? a : b,
    );

    final maxValue = chartValues.reduce(
      (a, b) => a > b ? a : b,
    );

    final difference = maxValue - minValue;

    return SizedBox(
      width: 70,
      height: 35,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: chartValues.map((value) {
          final height = difference == 0
              ? 17.5
              : 5 + ((value - minValue) / difference) * 30;

          return Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 1),
              height: height,
              decoration: BoxDecoration(
                color: chartValues.last >= chartValues.first
                    ? AppColors.textColorGreen
                    : Colors.red,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}