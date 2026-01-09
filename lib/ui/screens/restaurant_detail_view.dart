import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../theme.dart';
import '../widgets/chip/stars_chip.dart';
import '../widgets/chip/restaurant_type_chip.dart';
import 'restaurant_comments_form.dart';

class RestaurantDetailView extends StatefulWidget {
  final Restaurant restaurant;

  const RestaurantDetailView({
    super.key,
    required this.restaurant,
  });

  @override
  State<RestaurantDetailView> createState() => _RestaurantDetailViewState();
}

class _RestaurantDetailViewState extends State<RestaurantDetailView> {
  late List<RestaurantComment> _comments;

  @override
  void initState() {
    super.initState();
    _comments = List.from(widget.restaurant.comments);
  }

  void _addComment(RestaurantComment comment) {
    setState(() {
      _comments.add(comment);
    });
  }

  @override
  Widget build(BuildContext context) {
    final double average = _comments.isEmpty
        ? 0.0
        : _comments.fold<int>(0, (s, c) => s + c.stars) / _comments.length;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: Text(widget.restaurant.name),
      ),
      body: Column(
        children: [
          Container(
            color: AppColors.main,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.restaurant.name,
                  style: TextStyle(
                    fontSize: AppTexts.large,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.restaurant.address,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    RestaurantTypeChip(type: widget.restaurant.type),
                    const SizedBox(width: 8),
                    StarsChip(rating: average),
                  ],
                ),
              ],
            ),
          ),
          // Comments list
          Expanded(
            child: _comments.isEmpty
                ? const Center(
                    child: Text('No comments yet'),
                  )
                : ListView.builder(
                    itemCount: _comments.length,
                    itemBuilder: (context, index) {
                      final comment = _comments[index];
                      return Container(
                        margin: const EdgeInsets.all(12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '${comment.stars}',
                                  style: const TextStyle(fontSize: 16),
                                ),
                                Text(
                                  '${comment.stars}/5',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              comment.feedback,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.main,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) => RestaurantCommentForm(
              restaurant: widget.restaurant,
              onCommentAdded: _addComment,
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}