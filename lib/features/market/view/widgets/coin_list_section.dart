import 'package:flutter/material.dart';
import 'package:sabinance/features/home/data/coin_model.dart';
import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:sabinance/features/home/view/widgets/coin_card.dart';
import 'package:sabinance/features/market/view/widgets/coin_filter_part.dart';

class CoinListSection extends StatelessWidget {
  final List<StreamResponseModel> coin;
  const CoinListSection({super.key, required this.coin});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CoinFilterPart(),
        const SizedBox(height: 28),

        const Text(
          'Top coins',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
          ),
        ),

        const SizedBox(height: 12),

        Expanded(
          child: ListView.builder(
            itemCount: coin.length,
            itemBuilder: (BuildContext context, int index){
              return CoinCard(coin: coin[index]);
            }
            )
        ),
      ],
    );
  }
}