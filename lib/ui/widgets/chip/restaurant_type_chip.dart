// Widget to disaply a restaurant type chip

import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_type.dart';
import 'package:flutter/material.dart';

class RestaurantTypeChip extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantTypeChip({super.key, required this.restaurant});

  Color get typeColor {
    switch (restaurant.type) {
      case RestaurantType.french:
        return RestaurantType.french.color;
      case RestaurantType.streetfood:
        return RestaurantType.streetfood.color;

      case RestaurantType.italian:
        return RestaurantType.italian.color;

      case RestaurantType.mexican:
        return RestaurantType.mexican.color;

      case RestaurantType.khmer:
        return RestaurantType.khmer.color;
    }
  }

  String get typeName {
    switch (restaurant.type) {
      case RestaurantType.streetfood:
        return "Street Food";
      case RestaurantType.french:
        return "French";

      case RestaurantType.italian:
        return "Italian";

      case RestaurantType.mexican:
        return "Maxican";

      case RestaurantType.khmer:
        return "Khmer";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Chip(label: Text(typeName), backgroundColor: typeColor);
  }
}
