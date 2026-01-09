// YOUR CODE
import 'package:final_exam/models/restaurant.dart';
import 'package:final_exam/ui/screens/restaurant_comments_form.dart';
import 'package:final_exam/ui/theme.dart';
import 'package:final_exam/ui/widgets/chip/restaurant_type_chip.dart';
import 'package:final_exam/ui/widgets/chip/stars_chip.dart';
import 'package:final_exam/models/restaurant_comment.dart';
import 'package:final_exam/ui/widgets/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget {
  const RestaurantCommentsView({super.key, required this.restaurant, required this.star});
  final Restaurant restaurant;
  final double star;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void openAddCommentOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (c) => RestaurantCommentsForm(addComment: addComment,),
    );
  }
  void addComment (int star, String comment){
    setState(() {
      widget.restaurant.comments.add(
        RestaurantComment(stars: star, feedback: comment)
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.all(20),
            color: Colors.blue,
            child: Center(
              child: Column(
                children: [
                  Text(
                    widget.restaurant.name,
                    style: TextStyle(fontSize: AppTexts.large),
                  ),
                  Text(widget.restaurant.address),
                  SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      RestaurantTypeChip(restaurantType: widget.restaurant.type),
                      SizedBox(width: 10),
                      StarsChip(stars: widget.star),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: widget.restaurant.comments.length,
              itemBuilder: (context, index) => RestaurantCommentWidget(
                comment: widget.restaurant.comments[index].feedback,
                star: widget.restaurant.comments[index].stars,
              ),
            ),
          ),

          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.main,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  openAddCommentOverlay();
                },
                child: Icon(Icons.add),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
