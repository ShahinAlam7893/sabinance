import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:sabinance/features/home/view/screen/home_view.dart';
import 'package:sabinance/features/market/view/screen/market_view.dart';
import 'package:sabinance/features/market/view/screen/test_page.dart';

final GoRouter router =GoRouter(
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
  ]
  );