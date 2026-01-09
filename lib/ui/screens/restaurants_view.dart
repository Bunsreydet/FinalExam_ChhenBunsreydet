import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/models/restaurant_type.dart';
import 'package:final_exam/ui/screens/restaurant_comments_view.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  bool isChecked = false;

  void onChecked(bool? newValue) {
    setState(() {
      isChecked = newValue!;
    });
  }

  Widget _getkhmerChipOnly(Restaurant restaurant) {
    if (restaurant.type == RestaurantType.khmer) {
      return RestaurantList(restaurant: restaurant);
    }
    return SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Checkbox(value: isChecked, onChanged: onChecked),
                Text("Show only Khmer resturant"),
              ],
            ),
          ),

          ListView.builder(
            itemCount: widget.restaurants.length,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return isChecked
                  ? _getkhmerChipOnly(widget.restaurants[index])
                  : RestaurantList(restaurant: widget.restaurants[index]);
            },
          ),
        ],
      ),
    );
  }
}

class RestaurantList extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantList({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    void onClick() {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (BuildContext context) =>
              RestaurantCommentsView(restaurant: restaurant),
        ),
      );
    }

    double getAverageStars(List<RestaurantComment> comments) {
      double averageStars = 0;
      for (var comment in comments) {
        averageStars += comment.stars;
      }

      return averageStars / comments.length;
    }

    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      child: TextButton(
        onPressed: () {
          onClick();
        },
        style: TextButton.styleFrom(
          backgroundColor: Colors.green.shade100,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          alignment: Alignment(-1, 0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Colors.grey.shade300, width: 1.5),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(restaurant.name, style: TextStyle(color: Colors.black)),
              Row(
                spacing: 10,
                children: [
                  StarsChip(stars: getAverageStars(restaurant.comment)),
                  RestaurantTypeChip(restaurant: restaurant),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
