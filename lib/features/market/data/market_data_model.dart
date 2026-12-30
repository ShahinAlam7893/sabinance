class MarketDataModel {
  final double marketCap;
  final double volume24h;
  final double btcDominance;
  final int fearAndGreed;

  const MarketDataModel({
    required this.marketCap,
    required this.volume24h,
    required this.btcDominance,
    required this.fearAndGreed,
  });

  factory MarketDataModel.fromJson(Map<String, dynamic> json) {
  final data = json['data'] ?? json;

  return MarketDataModel(
    marketCap: (data['total_market_cap']['usd'] as num).toDouble(),
    volume24h: (data['total_volume']['usd'] as num).toDouble(),
    btcDominance:
        (data['market_cap_percentage']['btc'] as num).toDouble(),
    fearAndGreed:
        (data['fear_and_greed_index']['value'] as num).toInt(),
  );
}

Map<String, dynamic> toJson() {
  return {
    'marketCap': marketCap,
    'volume24h': volume24h,
    'btcDominance': btcDominance,
    'fearAndGreed': fearAndGreed,
  };
}
}