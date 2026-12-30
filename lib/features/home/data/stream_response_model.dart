class StreamResponseModel {
  final String symbol;
  final double price;
  final double change;
  final double changePercent;

  const StreamResponseModel({
    required this.symbol,
    required this.price,
    required this.change,
    required this.changePercent,
  });

  factory StreamResponseModel.fromJson(Map<String, dynamic> json) {
    return StreamResponseModel(
      symbol: json['s'] as String,
      price: double.parse(json['c'] as String),
      change: double.parse(json['p'] as String),
      changePercent: double.parse(json['P'] as String),
    );
  }
    Map<String, dynamic> toJson() {
    return {
      's': symbol,
      'c': price.toString(),
      'p': change.toString(),
      'P': changePercent.toString(),
    };
  }
}

