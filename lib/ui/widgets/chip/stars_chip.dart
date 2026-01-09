// Widget to disaply a restaurant stars chip
import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double stars;
  const StarsChip({super.key, required this.stars});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(stars.toStringAsFixed(1)),
      avatar: Icon(Icons.star),
    );
  }
}
