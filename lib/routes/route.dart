import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:sabinance/features/home/view/providers/websocket_provider.dart';
import 'package:sabinance/features/home/view/screen/home_view.dart';
import 'package:sabinance/features/market/view/screen/coin_details_screen.dart';
import 'package:sabinance/features/market/view/screen/market_view.dart';
import 'package:sabinance/features/market/view/screen/test_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (BuildContext context, GoRouterState state) {
        return HomeView();
      },
    ),
    GoRoute(
      path: '/market',
      name: 'market',
      builder: (BuildContext context, GoRouterState state) {
        return MarketView();
      },
    ),
    GoRoute(
      path: '/test',
      name: 'test',
      builder: (BuildContext context, GoRouterState state) {
        return TestPage();
      },
    ),
    GoRoute(
      path: '/coin-details',
      name: 'coin-details',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;

        return CoinDetailsScreen(
          symbol: data['symbol'] as String,
          initialPrice: (data['initialPrice'] as num).toDouble(),
          initialChange: (data['initialChange'] as num).toDouble(),
        );
      },
    ),
  ],
);
