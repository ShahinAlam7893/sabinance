import 'package:flutter/material.dart';
import 'package:sabinance/utils/app_colors.dart';

class CoinFilterPart extends StatefulWidget {
  const new({super.key});

  @override
  State<CoinFilterPart> createState() => _CoinFilterPartState();
}

class _CoinFilterPartState extends State<CoinFilterPart> {
  int selectedIndex = 0;

  final List<String> filters = [
    'All',
    'Gainers',
    'Losers',
    'New',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemBuilder: (BuildContext context, int index){
          final isSelected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              padding: const EdgeInsets.symmetric( horizontal: 18, vertical: 9),
              decoration: BoxDecoration(
                color: isSelected 
                ? AppColors.surface
                : AppColors.cardColor,
                borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : Colors.grey.shade300,
                  ),
              ),
              child: Text(
                filters[index],
              ),
            ),
          );
        }, 
        separatorBuilder: (_,_)=> const SizedBox(width: 10,), 
        itemCount: filters.length),
    );
  }
}