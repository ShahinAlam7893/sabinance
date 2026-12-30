import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sabinance/core/network/api_client.dart';
import 'package:sabinance/features/market/data/market_data_model.dart';
import 'package:sabinance/features/market/repository/market_data_repository.dart';

// ApiClient Provider
final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient();
});

// Repository Provider
final marketRepositoryProvider = Provider<MarketRepository>((ref) {

  final apiClient = ref.watch(apiClientProvider);

  return MarketRepository(
    apiClient: apiClient,
  );
});

// Market Data Provider
final marketDataProvider = FutureProvider<MarketDataModel>((ref) async {

  final repository = ref.watch(marketRepositoryProvider);

  return repository.getMarketData();
});