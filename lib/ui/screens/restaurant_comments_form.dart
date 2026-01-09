import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../../models/restaurant_comment.dart';
import '../theme.dart';

class RestaurantCommentForm extends StatefulWidget {
  final Restaurant restaurant;
  final Function(RestaurantComment) onCommentAdded;

  const RestaurantCommentForm({
    super.key,
    required this.restaurant,
    required this.onCommentAdded,
  });

  @override
  State<RestaurantCommentForm> createState() => _RestaurantCommentFormState();
}

class _RestaurantCommentFormState extends State<RestaurantCommentForm> {
  final _feedbackController = TextEditingController();
  int _selectedStars = 0;
  bool _feedbackError = false;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submitComment() {
    if (_feedbackController.text.isEmpty) {
      setState(() => _feedbackError = true);
      return;
    }

    setState(() => _feedbackError = false);
    final comment = RestaurantComment(
      stars: _selectedStars,
      feedback: _feedbackController.text,
    );

    widget.onCommentAdded(comment);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.restaurant.name,
                style: TextStyle(
                  fontSize: AppTexts.large,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'How was your dinner?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: List.generate(5, (index) {
                  final starNumber = index + 1;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedStars = starNumber;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Icon(
                        Icons.star,
                        size: 32,
                        color: starNumber <= _selectedStars
                            ? Colors.yellow
                            : Colors.grey,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 12),
              DropdownButton<int>(
                value: _selectedStars,
                isExpanded: true,
                items: List.generate(6, (i) => DropdownMenuItem(value: i, child: Text('$i'))),
                onChanged: (v) => setState(() => _selectedStars = v ?? 0),
              ),
              const SizedBox(height: 20),
              Text(
                'Any feedback?',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: _feedbackError ? Colors.red : Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _feedbackController,
                maxLines: 5,
                maxLength: 50,
                onChanged: (_) => setState(() {}),
                decoration: InputDecoration(
                  hintText: 'Enter your feedback',
                  counterText: '${_feedbackController.text.length}/50',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: BorderSide(
                      color: _feedbackError ? Colors.red : Colors.grey,
                    ),
                  ),
                  errorText: _feedbackError ? 'Must be entered' : null,
                  fillColor: _feedbackError
                      ? Colors.red
                      : Colors.transparent,
                  filled: _feedbackError,
                ),
              ),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.main,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  onPressed: _submitComment,
                  child: const Text(
                    'Comment',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}