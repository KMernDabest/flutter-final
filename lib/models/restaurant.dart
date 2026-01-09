import 'package:final_exam/models/restaurant_comment.dart';
import 'restaurant_type.dart';

class Restaurant {
  final String name;
  final String address;
  final RestaurantType type;
  final List<RestaurantComment> comments;

  Restaurant({
    required this.name,
    required this.address,
    required this.type,
    this.comments = const [],
  });

  double get averageRating {
    if (comments.isEmpty) return 0.0;
    final total = comments.fold<int>(0, (sum, c) => sum + c.stars);
    return total / comments.length;
  }
}