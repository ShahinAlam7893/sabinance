import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:sabinance/features/home/view/providers/websocket_provider.dart';
import 'package:sabinance/features/market/view/screen/coin_details_screen.dart';
import 'package:sabinance/utils/app_colors.dart';

class CoinCard extends ConsumerWidget {
  final StreamResponseModel coin;
  const CoinCard({super.key, required this.coin,});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ticker = ref.watch(tickerBySymbolProvider(coin.symbol));

    final livePrice = ticker?.price ?? coin.price;
    final liveChange = ticker?.changePercent ?? coin.changePercent;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => CoinDetailsScreen(
        //       symbol: coin.symbol,
        //       initialPrice: livePrice,
        //       initialChange: liveChange,
        //     ),
        //   ),
        // );
        context.pushNamed(
    'coin-details',
    extra: {
      'symbol': coin.symbol,
      'initialPrice': livePrice,
      'initialChange': liveChange,
    },
  );
      },
      child: Card(
        color: AppColors.background,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.yollow,
                child: Icon(Icons.wallet),
              ),

              // const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    coin.symbol.replaceAll('USDT', ''),
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    '${liveChange >= 0 ? '+' : ''}${liveChange.toStringAsFixed(2)}%',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),

//kline small chart
              // SizedBox(
              //   width: 70,
              //   height: 35,
              //   child: Row(
              //     crossAxisAlignment: CrossAxisAlignment.end,
              //     children: kline.chartValues.map((height) {
              //       return Expanded(
              //         child: Container(
              //           margin: const EdgeInsets.symmetric(horizontal: 2),
              //           height: height.toDouble(),
              //           decoration: BoxDecoration(
              //             color: AppColors.textColorGreen,
              //             borderRadius: BorderRadius.circular(5),
              //           ),
              //         ),
              //       );
              //     }).toList(),
              //   ),
              // ),
              const SizedBox(width: 16),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$${livePrice.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    "${coin.changePercent}",
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
