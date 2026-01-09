// YOUR CODE
import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/theme.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  final Restaurant restaurant;
  const RestaurantCommentsView({super.key, required this.restaurant});

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  double getAverageStars(List<RestaurantComment> comments) {
    double averageStars = 0;
    for (var comment in comments) {
      averageStars += comment.stars;
    }

    return averageStars / comments.length;
  }

  void onAdd() async {
    RestaurantComment? newComment =
        await showModalBottomSheet<RestaurantComment>(
          context: context,
          builder: (context) => Center(child: RestaurantCommentsForm()),
        );
    if (newComment != null) {
      setState(() {
        widget.restaurant.comment.add(newComment);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(color: AppColors.main),
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  widget.restaurant.name,
                  style: TextStyle(fontSize: AppTexts.large),
                ),
                const SizedBox(height: 10),
                Text(
                  widget.restaurant.address,
                  style: TextStyle(fontSize: AppTexts.normal),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 10,
                  children: [
                    RestaurantTypeChip(restaurant: widget.restaurant),
                    StarsChip(
                      stars: getAverageStars(widget.restaurant.comment),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurant.comment.length,
              itemBuilder: (context, index) {
                final comment = widget.restaurant.comment[index];
                return Padding(
                  padding: const EdgeInsets.all(10),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(comment.feedback),
                        Text("${comment.stars}"),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        child: Icon(Icons.add),
      ),
    );
  }
}
