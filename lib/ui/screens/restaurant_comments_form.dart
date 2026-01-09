// YOUR CODE
import 'package:flutter/material.dart';

List<int> starChoice = [0, 1, 2, 3, 4, 5];

class RestaurantCommentsForm extends StatefulWidget {
  const RestaurantCommentsForm({super.key, required this.addComment});
  final Function(int, String) addComment;

  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {
  final _formKey = GlobalKey<FormState>();
  final feedbackController = TextEditingController();
  int starSelected = starChoice[0];

  void setStar(value) {
    setState(() {
      starSelected = value;
    });
  }

  String? validateFeedback(String? value) {
    if (value == null || value.isEmpty) {
      return "The name needs to be filled";
    }

    return null;
  }

  @override
  void dispose() {
    super.dispose();

    feedbackController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButton<int>(
                value: starSelected,
                isExpanded: true,
                items: starChoice.map((star) {
                  return DropdownMenuItem(
                    value: star,
                    child: Text(star.toString()),
                  );
                }).toList(),
                onChanged: setStar,
              ),
              TextFormField(
                validator: validateFeedback,
                controller: feedbackController,
                decoration: InputDecoration(labelText: "Any Feedbackk???"),
                maxLength: 50,
              ),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final star = starSelected;
                    final feedback = feedbackController.text;
                    widget.addComment(star, feedback);
                    Navigator.pop(context);
                  }
                },
                child: Text("Comment"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
