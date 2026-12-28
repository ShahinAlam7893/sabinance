
import 'package:flutter/material.dart';
import 'package:sabinance/features/home/data/coin_model.dart';
import 'package:sabinance/features/home/data/demo_coin_data.dart';
import 'package:sabinance/features/home/view/widgets/balance_card.dart';
import 'package:sabinance/features/home/view/widgets/coin_card.dart';
import 'package:sabinance/utils/app_colors.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        leading: const Icon(Icons.support_rounded),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi I'm",
              style: TextStyle(
                fontSize: 16,
                color: AppColors.textSecondary,
              ),
            ),
            Text(
              "Shahin Alam",
              style: TextStyle(
                fontSize: 24,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const BalanceCard(),

            const SizedBox(height: 10),

            Text(
              "Top holdings",
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 24,
              ),
            ),

            const SizedBox(height: 10),

            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: coinList.length,
              itemBuilder: (context, index) {

                final CoinModel coinModel = coinList[index];

                return CoinCard(
                  coin: coinModel,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
