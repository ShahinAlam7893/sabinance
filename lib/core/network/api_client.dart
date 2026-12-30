import 'package:dio/dio.dart';
import 'package:sabinance/core/api/api_urls.dart';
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
}