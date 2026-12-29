import 'package:flutter/material.dart';
import 'package:sabinance/features/home/data/coin_model.dart';
import 'package:sabinance/utils/app_colors.dart';

class CoinCard extends StatelessWidget {
  final CoinModel coin;
  const CoinCard({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {


    
    return Card(
      color: AppColors.background,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.yollow,
              child: Icon(Icons.wallet),
            ),
        
            const SizedBox(width: 16),
        
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coin.name,
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
                ),
                Text(
                  coin.balance.toStringAsFixed(2),
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(width: 12),
        
            SizedBox(
              width: 70,
              height: 35,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: coin.chartValues.map((height) {
                  return Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2),
                      height: height.toDouble(),
                      decoration: BoxDecoration(
                        color: AppColors.textColorGreen,
                        borderRadius: BorderRadius.circular(5),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
        
            const SizedBox(width: 16),
        
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${coin.price}",
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 16),
                ),
                Text(
                  "${coin.changePercentage}",
                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
