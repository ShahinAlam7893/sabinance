import 'package:flutter/material.dart';
import 'package:sabinance/utils/app_colors.dart';

class BalanceCard extends StatelessWidget {
  const BalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.cardColor,
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Balance', style: TextStyle(color: AppColors.textSecondary)),
            Text(
              '\$120001.02',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, color: AppColors.textPrimary),
            ),
            Text(
              '+\$2,845.20 (+2.4%) today',
              style: TextStyle(color: AppColors.textColorGreen, fontSize: 16),
            ),
            SizedBox(height: 5,),
            ClipRect(
              child: Container(
                
                height: 10,
                width: double.infinity,
                decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10)),
              ),
            ),
            SizedBox(height: 5,),
            Row(
              children: List.generate(4, (index) {
                return Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.circle,
                        size: 8,
                        color: AppColors.surface,
                      ),
                      const SizedBox(width: 5),
                      const Text('BTC 47%', style: TextStyle(color: AppColors.textSecondary),),
                    ],
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
