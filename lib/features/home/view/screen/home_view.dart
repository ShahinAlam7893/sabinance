import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:sabinance/features/home/data/coin_model.dart';
import 'package:sabinance/features/home/data/demo_coin_data.dart';
import 'package:sabinance/features/home/view/providers/websocket_provider.dart';
import 'package:sabinance/features/home/view/widgets/balance_card.dart';
import 'package:sabinance/features/home/view/widgets/coin_card.dart';
import 'package:sabinance/service/websocket_service.dart';
import 'package:sabinance/utils/app_colors.dart';

class HomeView extends ConsumerStatefulWidget {
  const HomeView({super.key});

  @override
  ConsumerState<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<HomeView> {

  late final WebsocketService websocketService;

@override
void initState() {
  super.initState();

  Future.microtask(() {
    ref.read(websocketServiceProvider).connect();
  });
}

@override
void dispose() {
  ref.read(websocketServiceProvider).dispose();
  print("websocket is disposed");

  super.dispose();
}


  @override
  Widget build(BuildContext context) {
    final coins = ref.watch(coinProvider);
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        leading: const Icon(Icons.support_rounded),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hi I'm",
              style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
            ),
            Text(
              "Shahin Alam",
              style: TextStyle(fontSize: 24, color: AppColors.textPrimary),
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

            TextButton(
                  onPressed: () {
                    context.pushNamed('test');
                  },
                  child: Text(
                    "test page",
                    style: TextStyle(color: AppColors.yollow, fontSize: 16),
                  ),
                ),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Top holdings",
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 24),
                ),

                TextButton(
                  onPressed: () {
                    context.pushNamed('market');
                  },
                  child: Text(
                    "See all",
                    style: TextStyle(color: AppColors.yollow, fontSize: 16),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            //show coin card list limited
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: coins.length,
              itemBuilder: (context, index) {
                final coin = coins.values.elementAt(index);
                

                return InkWell(
                  child: CoinCard(coin: coin,));
              },
            ),
          ],
        ),
      ),
    );
  }
}
