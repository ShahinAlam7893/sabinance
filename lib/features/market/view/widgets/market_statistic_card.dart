import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sabinance/features/market/view/providers/market_data_provider.dart';

import 'package:sabinance/utils/app_colors.dart';
import 'package:sabinance/utils/formatter.dart';

class MarketStatisticCard extends ConsumerWidget {
  const MarketStatisticCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final marketData = ref.watch(marketDataProvider);

    return marketData.when(

      // Loading state
      loading: () {
        return const Center(
          child: CircularProgressIndicator(),
        );
      },

      // Error state
      error: (error, stackTrace) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Text(
            'Failed to load market data: $error',
            style: const TextStyle(color: Colors.red),
          ),
        );
      },

      // Success state
      data: (data) {

        final statistic = [
          (
            'Market cap',
            MarketFormatter.formatCurrency(data.marketCap),
          ),
          (
            '24h vol',
            MarketFormatter.formatCurrency(data.volume24h),
          ),
          (
            'BTC dom.',
            MarketFormatter.formatPercentage(data.btcDominance),
          ),
          (
            'Fear & Greed',
            '${data.fearAndGreed}',
          ),
        ];

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 22,
          ),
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

                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 13,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Text(
                        value,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 18,
                          color: AppColors.textPrimary,
                        ),
                      ),

                    ],
                  ),
                ),

            ],
          ),
        );
      },
    );
  }
}