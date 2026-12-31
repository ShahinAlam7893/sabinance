
class KlineModel {
  final DateTime openTime;
  final double openPrice;
  final double highPrice;
  final double lowPrice;
  final double closePrice;
  final double volume;

  const KlineModel({
    required this.openTime,
    required this.openPrice,
    required this.highPrice,
    required this.lowPrice,
    required this.closePrice,
    required this.volume,
  });

  factory KlineModel.fromJson(List<dynamic> json) {
    return KlineModel(
      openTime: DateTime.fromMillisecondsSinceEpoch(
        (json[0] as num).toInt(),
      ),
      openPrice: double.parse(json[1].toString()),
      highPrice: double.parse(json[2].toString()),
      lowPrice: double.parse(json[3].toString()),
      closePrice: double.parse(json[4].toString()),
      volume: double.parse(json[5].toString()),
    );
  }
}
