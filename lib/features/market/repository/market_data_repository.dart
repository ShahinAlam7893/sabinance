
import 'package:sabinance/core/network/api_client.dart';
import 'package:sabinance/features/market/data/market_data_model.dart';

class MarketRepository {
  final ApiClient apiClient;

  MarketRepository({
    required this.apiClient,
  });

  Future<MarketDataModel> getMarketData() async {
    try {
      final marketData = await apiClient.getMarketData();

      return marketData;

    } catch (e) {
      print('Repository Error: $e');
      rethrow;
    }
  }
}