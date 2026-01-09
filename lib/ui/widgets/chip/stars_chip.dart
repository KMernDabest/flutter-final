import 'package:flutter/material.dart';

class StarsChip extends StatelessWidget {
  final double rating;

  const StarsChip({
    super.key,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Colors.grey[40],
      label: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.star, size: 16, color: Colors.yellow),
          const SizedBox(width: 4),
          Text(
            rating.toStringAsFixed(1),
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}