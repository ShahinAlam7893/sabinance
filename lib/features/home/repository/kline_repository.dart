
import 'package:sabinance/core/network/api_client.dart';
import 'package:sabinance/features/home/data/kline_chart_model.dart';

class KlineRepository {
  final ApiClient apiClient;

  KlineRepository({
    required this.apiClient,
  });

  Future<List<KlineModel>> getKlines({
    required String symbol,
    String interval = '1h',
    int limit = 10,
  }) async {
    return apiClient.getKlines(
      symbol: symbol,
      interval: interval,
      limit: limit,
    );
  }
}
