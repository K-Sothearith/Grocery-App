import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_tile.dart';

class GroceryScreen extends StatefulWidget {
  const GroceryScreen({super.key, required this.groceryService});

  final GroceryService groceryService;

  @override
  State<GroceryScreen> createState() {
    return _GroceryScreenState();
  }
}

class _GroceryScreenState extends State<GroceryScreen> {
  void onCreateGrocery() {
    // TODO Task 1.3 : open the GroceryForm in a modal bottom sheet

    // TODO Part 3 : get the created grocery,
    //   add it using the grocery service and refresh the screen
  }

  // TODO Part 4 : create onRemoveGrocery(Grocery grocery)
  //   remove the grocery using the grocery service and refresh the screen

  Widget get content {
    Widget content = const Center(child: Text('No items added yet.'));

    List<Grocery> allGrocery = widget.groceryService.groceries;
    if (allGrocery.isNotEmpty) {
      content = ListView.builder(
        itemCount: widget.groceryService.groceries.length,
        itemBuilder: (context, index) {
          Grocery grocery = widget.groceryService.groceries[index];

          // TODO Part 4 : wrap the tile in a Dismissible to remove it on swipe
          return GroceryTile(grocery: grocery);
        },
      );
    }
    return content;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(onPressed: onCreateGrocery, icon: Icon(Icons.add)),
        ],
        title: const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}
