import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import 'restaurant_detail_view.dart';

class RestaurantCommentsView extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantCommentsView({
    super.key,
    required this.restaurant,
  });

  @override
  Widget build(BuildContext context) {
    return RestaurantDetailView(
      restaurant: restaurant,
    );
  }
}