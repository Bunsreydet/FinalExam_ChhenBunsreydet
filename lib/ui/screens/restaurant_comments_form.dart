import 'package:flutter/material.dart';

import '../../models/restaurant_comment.dart';

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key});

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final TextEditingController _feedbackController = TextEditingController();
  int? _selectedStars;
  bool _showFeedbackError = false;
  bool _showStarsError = false;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() {
      _showFeedbackError = _feedbackController.text.trim().isEmpty;
      _showStarsError = _selectedStars == null;
    });

    if (_showFeedbackError || _showStarsError) return;

    final comment = RestaurantComment(
      stars: _selectedStars!.toDouble(),
      feedback: _feedbackController.text.trim(),
    );

    Navigator.pop<RestaurantComment>(context, comment);
  }

  Widget _buildStarsSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (i) {
        final starIndex = i + 1;
        final filled = _selectedStars != null && starIndex <= _selectedStars!;
        return IconButton(
          onPressed: () => setState(() => _selectedStars = starIndex),
          icon: Icon(
            filled ? Icons.star : Icons.star_border,
            color: filled ? Colors.amber : Colors.grey,
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        left: 16,
        right: 16,
        top: 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Give us a comment',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),

            _buildStarsSelector(),
            if (_showStarsError)
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Text(
                  'Please select stars',
                  style: TextStyle(color: Colors.red[700], fontSize: 12),
                ),
              ),
            const SizedBox(height: 12),

            TextField(
              controller: _feedbackController,

              decoration: InputDecoration(
                labelText: 'Feedback',
                border: OutlineInputBorder(),
                errorText: _showFeedbackError ? 'Please enter feedback' : null,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Comment'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
