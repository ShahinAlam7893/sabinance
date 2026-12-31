import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sabinance/features/home/view/providers/kline_provider.dart';
import 'package:sabinance/features/home/view/providers/websocket_provider.dart';
import 'package:sabinance/features/home/view/widgets/kline_chart.dart';
import 'package:sabinance/utils/app_colors.dart';

class CoinDetailsScreen extends ConsumerWidget {
  final String symbol;
  final double initialPrice;
  final double initialChange;

  const CoinDetailsScreen({
    super.key,
    required this.symbol,
    required this.initialPrice,
    required this.initialChange,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final detailsAsync = ref.watch(coinDetailsProvider(symbol));
    final klineAsync = ref.watch(coinKlineProvider(symbol));

    // Listen to selected coin's live ticker
    final ticker = ref.watch(tickerBySymbolProvider(symbol));

    final price = ticker?.price ?? initialPrice;
    final change = ticker?.changePercent ?? initialChange;
    final high = ticker?.high ?? '--';
    final low = ticker?.low ?? '--';
    final volume = ticker?.volume ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text(symbol.replaceAll('USDT', '')),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.star_border)),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Coin information
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  child: Text(
                    symbol.replaceAll('USDT', '').substring(0, 1),
                    style: const TextStyle(fontSize: 22),
                  ),
                ),

                const SizedBox(width: 12),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      symbol.replaceAll('USDT', ''),
                      style: const TextStyle(fontSize: 16),
                    ),

                    Text(
                      '\$${price.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      '${change >= 0 ? '+' : ''}${change.toStringAsFixed(2)}% today',
                      style: TextStyle(
                        color: change >= 0 ? Colors.green : Colors.red,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),

            // spike chart data will come from "https://data-api.binance.vision/api/v3/klines?symbol=BTCUSDT&interval=1h&limit=24" this api.
            Container(
              height: 240,
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(16),
              ),
              child: klineAsync.when(
                data: (candles) {
                  return KlineChart(candles: candles);
                },
                loading: () {
                  return const Center(child: CircularProgressIndicator());
                },
                error: (error, stackTrace) {
                  return Center(child: Text('Chart error: $error'));
                },
              ),
            ),

            const SizedBox(height: 16),

            // Time selection
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['1D', '1W', '1M', '1Y'].map((period) {
                return TextButton(onPressed: () {}, child: Text(period));
              }).toList(),
            ),

            const SizedBox(height: 20),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,

              childAspectRatio: 1.8,
              children: [
                _StatisticCard(
                  title: '24h High',
                  // value: '\$${details.highPrice}',
                  value: high.toString(),
                ),
                _StatisticCard(
                  title: '24h Low',
                  // value: '\$${details.lowPrice}',
                  value: low.toString(),
                ),
                _StatisticCard(
                  title: '24h Volume',
                  // value: '\$${details.quoteVolume.toStringAsFixed(2)}',
                  value: '\$${(volume as num).toStringAsFixed(2)}',
                ),
                _StatisticCard(title: 'Total Trades', value: '--'),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _StatisticCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatisticCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardColor,

        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
