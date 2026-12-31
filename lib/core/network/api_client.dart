import 'package:dio/dio.dart';
import 'package:sabinance/core/api/api_urls.dart';
import 'package:sabinance/features/home/data/kline_chart_model.dart';
import 'package:sabinance/features/market/data/market_data_model.dart';

class ApiClient {
  final Dio dio = Dio();

  Future<MarketDataModel> getMarketData() async {
    try {
      final response = await dio.get(
        ApiUrls.marketDataUrl,
      );

      print("Market data response: ${response.data}");

      final marketData = MarketDataModel.fromJson(
        response.data,
      );

      return marketData;

    } on DioException catch (e) {
      print("Dio error: ${e.message}");
      rethrow;

    } catch (e) {
      print("Unexpected error: $e");
      rethrow;
    }
  }


Future<List<KlineModel>> getKlines({
  required String symbol,
  String interval = '1h',
  int limit = 24,
}) async {
  try {
    final response = await dio.get(
      ApiUrls.binanceKlinesUrl,
      queryParameters: {
        'symbol': symbol,
        'interval': interval,
        'limit': limit,
      },
    );

    final List<dynamic> responseData = response.data;

    return responseData
        .map((candle) => KlineModel.fromJson(candle as List<dynamic>))
        .toList();

  } on DioException catch (e) {
    print('Klines API Error: ${e.message}');
    rethrow;
  } catch (e) {
    print('Unexpected Klines Error: $e');
    rethrow;
  }
}
}