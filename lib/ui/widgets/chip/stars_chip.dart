// Widget to disaply a restaurant stars chip
import 'package:final_exam/ui/theme.dart';
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  const StarsChip({super.key, required this.stars});
  final double stars;


  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(stars.toStringAsFixed(1)),
      avatar: Icon(Icons.star, size: AppTexts.normal),
    );
  }
}
