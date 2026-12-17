import 'package:flutter/material.dart';

import '../../models/grocery.dart';

class GroceryTile extends StatelessWidget {
  const GroceryTile({super.key, required this.grocery});

  final Grocery grocery;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        // TODO Task 1.1 : display a 20x20 square with the category color

        title: Text(grocery.name),

        // TODO Task 1.2 : display the grocery quantity
      ),
    );
  }
}
