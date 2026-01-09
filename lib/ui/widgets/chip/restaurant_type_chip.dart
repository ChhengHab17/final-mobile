// Widget to disaply a restaurant type chip
import 'package:final_exam/models/restaurant_type.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  const RestaurantTypeChip({super.key, required this.restaurantType});
  final RestaurantType restaurantType;

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(restaurantType.name),
      backgroundColor: restaurantType.color,
    );
  }
}