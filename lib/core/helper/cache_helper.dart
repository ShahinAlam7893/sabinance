import 'dart:convert';
import 'package:sabinance/features/home/data/stream_response_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TickerCacheService {
  static const _cacheKey = 'cached_binance_tickers';

  Future<void> saveTickers(Map<String, StreamResponseModel> tickers) async {
    if (tickers.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    
    // Convert Map<String, StreamResponseModel> -> Map<String, dynamic> -> JSON String
    final jsonMap = tickers.map((key, value) => MapEntry(key, value.toJson()));
    await prefs.setString(_cacheKey, jsonEncode(jsonMap));
  }

  Future<Map<String, StreamResponseModel>> loadTickers() async {
    final prefs = await SharedPreferences.getInstance();
    final rawJson = prefs.getString(_cacheKey);
    if (rawJson == null) return {};

    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    return decoded.map(
      (key, value) => MapEntry(
        key,
        StreamResponseModel.fromJson(value as Map<String, dynamic>),
      ),
    );
  }
}
