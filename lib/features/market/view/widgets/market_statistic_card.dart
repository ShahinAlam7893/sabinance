import 'package:flutter/material.dart';
import 'package:sabinance/utils/app_colors.dart';

class MarketStatisticCard extends StatelessWidget {
  const MarketStatisticCard({super.key});

  @override
  Widget build(BuildContext context) {

// https://api.coingecko.com/api/v3/global 
// ei api theke data gula asbe mainly

    final statistic = [
  ('Market cap', r'$3.43T'),
  ('24h vol', r'$128.4B'),
  ('BTC dom.', r'$3.89T'),
  ('Fear & Greed', '19.8M'),
];
    return Container(
  width: double.infinity,
  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22),
  decoration: BoxDecoration(
    color: AppColors.cardColor,
    borderRadius: BorderRadius.circular(28),
  ),
  child: Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 12,
    children: [
      for (final (label, value) in statistic)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 12),
              Text(value, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 18, color: AppColors.textPrimary)),
            ],
          ),
        ),
    ],
  ),
);
  }
}