
import 'package:flutter/material.dart';

class CoinModel {
  final String name;
  final String symbol;
  final double price;
  final double balance;
  final double changePercentage;
  final List<double> chartValues;
  final IconData icon;

  const CoinModel({
    required this.name,
    required this.symbol,
    required this.price,
    required this.balance,
    required this.changePercentage,
    required this.chartValues,
    required this.icon,
  });
}
