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
  bool isCheck = false;

  List<Restaurant> get filteredRes {
    List<Restaurant> khmerRes = [];
    for( var r in widget.restaurants){
      if(r.type == RestaurantType.khmer){
        khmerRes.add(r);
      }
    }
    return khmerRes;
  }

  double avgRestaurantStar(List<RestaurantComment> comments) {
    int total = 0;
    for(var c in comments){
      total += c.stars;
    }
    return total / comments.length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Center(
        child: Column(
          children: [
            Row(
              children: [
                Checkbox(
                  value: isCheck,
                  onChanged: (bool? newValue) {
                    setState(() {
                      isCheck = newValue!;
                    });
                  },
                ),
                SizedBox(width: 5),
                Text("Show only Khmer restaurants"),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: isCheck ? filteredRes.length : widget.restaurants.length,
                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.all(10),
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.grey,
                    ),
                    child: ListTile(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => RestaurantCommentsView(
                              restaurant: widget.restaurants[index],
                              star: avgRestaurantStar(widget.restaurants[index].comments)
                            ),
                          ),
                        );
                      },
                      title: Text(isCheck ? filteredRes[index].name : widget.restaurants[index].name),
                      subtitle: Row(
                        children: [
                          StarsChip(stars: isCheck? avgRestaurantStar(filteredRes[index].comments) : avgRestaurantStar(widget.restaurants[index].comments)),
                          SizedBox(width: 10),
                          RestaurantTypeChip(
                            restaurantType: isCheck ? filteredRes[index].type : widget.restaurants[index].type,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
