import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';
import '../widgets/restaurant_items.dart';

class RestaurantsView extends StatefulWidget {
  final List<Restaurant> restaurants;

  const RestaurantsView({
    super.key,
    required this.restaurants,
  });

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool _onlyKhmer = false;

  @override
  Widget build(BuildContext context) {
    final restaurantsToShow = _onlyKhmer
        ? widget.restaurants
            .where((r) => r.type.name == 'khmer')
            .toList()
        : widget.restaurants;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Row(
              children: [
                Checkbox(
                  value: _onlyKhmer,
                  onChanged: (v) => setState(() => _onlyKhmer = v ?? false),
                ),
                const Text('Show only Khmer restaurants'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: restaurantsToShow.length,
              itemBuilder: (context, index) {
                final restaurant = restaurantsToShow[index];
                return RestaurantItems(
                  restaurant: restaurant,
                  comments: restaurant.comments,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}