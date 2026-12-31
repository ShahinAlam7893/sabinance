class StreamResponseModel {
  final String symbol;
  final double price;
  final double change;
  final double changePercent;
  final double high;
  final double low;
  final double volume;

  const StreamResponseModel({
    required this.symbol,
    required this.price,
    required this.change,
    required this.changePercent,
    required this.high,
    required this.low,
    required this.volume
  });

  factory StreamResponseModel.fromJson(Map<String, dynamic> json) {
    return StreamResponseModel(
      symbol: json['s'] as String,
      price: double.parse(json['c'] as String),
      change: double.parse(json['p'] as String),
      changePercent: double.parse(json['P'] as String),
      high: double.parse(json['h'] as String),
      low: double.parse(json['l'] as String),
      volume: double.parse(json['v'] as String),
    );
  }
    Map<String, dynamic> toJson() {
    return {
      's': symbol,
      'c': price.toString(),
      'p': change.toString(),
      'P': changePercent.toString(),
      'h': high.toString(),
      'l': low.toString(),
      'v': volume.toString(),
    };
  }
}

