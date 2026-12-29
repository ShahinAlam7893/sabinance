class Ticker {
  final String symbol;
  final double price;
  final double changePercent;

  const Ticker({
    required this.symbol,
    required this.price,
    required this.changePercent,
  });

  factory Ticker.fromJson(Map<String, dynamic> json) => Ticker(
        symbol: json['s'] as String,
        price: double.parse(json['c'] as String),
        changePercent: double.parse(json['P'] as String),
      );
}