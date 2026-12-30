import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sabinance/features/home/data/demo_coin_data.dart';
import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:sabinance/features/home/view/providers/websocket_provider.dart';
import 'package:sabinance/features/market/view/widgets/coin_list_section.dart';
import 'package:sabinance/features/market/view/widgets/market_statistic_card.dart';
import 'package:sabinance/utils/app_colors.dart';

class MarketView extends ConsumerStatefulWidget {
  const MarketView({super.key});

  @override
  ConsumerState<MarketView> createState() => _MarketViewState();
}

class _MarketViewState extends ConsumerState<MarketView> {
  final TextEditingController _controller = TextEditingController();
  String _searchQuery = '';

  void _onSearchChange(String query){
    setState(() {
      _searchQuery = query.toLowerCase().trim();
    });

  }
  @override
  void initState(){
    super.initState();
  }

  @override
  void dispose(){
    _controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final coins = ref.watch(coinProvider);
    final coinList = coins.values.toList();
    final filteredCoin = coinList.where((coin){
      return coin.symbol.toLowerCase().contains(_searchQuery);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: context.pop,
          icon: Icon(Icons.arrow_back_ios_new,),
          ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Market",
              style: TextStyle(
                fontSize: 24,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [

            // coin search bar
            TextField(
              controller: _controller,
              onChanged: _onSearchChange,
              decoration: InputDecoration(
                hintText: 'Search coin...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.background
                  )
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide(
                    color: AppColors.primary,
                    width: 1.5
                  )
                ),
                suffixIcon: IconButton(
                  onPressed: () {
                    _controller.clear();
                    _onSearchChange('');
                  },
                  icon: const Icon(Icons.clear),
                ),
              ),
            ),
            SizedBox(height: 10,),
// market statistic card 
            MarketStatisticCard(),

            SizedBox(height: 10,),

            Expanded(
              child: CoinListSection(coin: filteredCoin)
              )
          ],
        ),
      ),
    );
  }
}