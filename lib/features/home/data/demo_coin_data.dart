

//demo data

import 'package:flutter/material.dart';
import 'package:sabinance/features/home/data/coin_model.dart';

final List<CoinModel> coinList = [
  CoinModel(
    name: 'Bitcoin',
    symbol: 'BTC',
    price: 97842.00,
    balance: 60662.04,
    changePercentage: 2.4,
    chartValues: [18, 25, 32, 27, 38, 48, 55],
    icon: Icons.currency_bitcoin,
  ),

  CoinModel(
    name: 'Ethereum',
    symbol: 'ETH',
    price: 3245.50,
    balance: 12500.50,
    changePercentage: 3.2,
    chartValues: [20, 28, 22, 35, 42, 38, 55],
    icon: Icons.currency_exchange,
  ),

  CoinModel(
    name: 'Solana',
    symbol: 'SOL',
    price: 185.25,
    balance: 8200.75,
    changePercentage: -1.5,
    chartValues: [48, 40, 45, 30, 35, 25, 18],
    icon: Icons.currency_exchange,
  ),
];
