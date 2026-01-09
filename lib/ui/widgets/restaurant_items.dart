import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../screens/restaurant_detail_view.dart';
import '../theme.dart';
import 'chip/restaurant_type_chip.dart';
import 'chip/stars_chip.dart';

class RestaurantItems extends StatelessWidget {
  final Restaurant restaurant;
  final List<RestaurantComment> comments;

  const RestaurantItems({
    super.key,
    required this.restaurant,
    required this.comments,
  });

  @override
  Widget build(BuildContext context) {
    double average = 0.0;
    if (comments.isNotEmpty) {
      final total = comments.fold<int>(0, (sum, c) => sum + c.stars);
      average = total / comments.length;
    }
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => RestaurantDetailView(
              restaurant: restaurant,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.all(12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Restaurant name
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  restaurant.name,
                  style: TextStyle(
                    fontSize: AppTexts.normal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                StarsChip(rating: average),
                const SizedBox(width: 8),
                RestaurantTypeChip(type: restaurant.type),
              ],
            ),
            const SizedBox(height: 8),
            // Address
            Text(
              restaurant.address,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}