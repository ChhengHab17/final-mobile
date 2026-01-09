import 'package:final_exam/ui/theme.dart';
import 'package:flutter/material.dart';

class RestaurantCommentWidget extends StatelessWidget {
  const RestaurantCommentWidget({super.key, required this.comment, required this.star});
  final String comment;
  final int star;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.grey
      ),
      child: ListTile(
        leading: Text(comment, style: TextStyle(color: Colors.white, fontSize: AppTexts.normal)),
        trailing: Text(star.toString(), style: TextStyle(color: Colors.white, fontSize: AppTexts.normal)),
      ),
    );
  }
}