
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sabinance/features/home/data/kline_chart_model.dart';
import 'package:sabinance/features/home/repository/kline_repository.dart';
import 'package:sabinance/features/market/view/providers/market_data_provider.dart';


final klineRepositoryProvider = Provider<KlineRepository>((ref) {
  final apiClient = ref.watch(apiClientProvider);

  return KlineRepository(
    apiClient: apiClient,
  );
});

final coinKlineProvider =
    FutureProvider.family<List<KlineModel>, String>((ref, symbol) async {
  final repository = ref.watch(klineRepositoryProvider);

  return repository.getKlines(
    symbol: symbol,
    interval: '1h',
    limit: 10,
  );
});
