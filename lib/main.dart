import 'package:flutter/material.dart';
import 'package:grocery_project/service/grocery_service.dart';

import 'ui/grocery/grocery_screen.dart';

void main() {
  // Create the services
  GroceryService groceryService = GroceryService();

  // Create the GUI
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Groceries',
      theme: ThemeData.dark().copyWith(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 147, 229, 250),
          brightness: Brightness.dark,
          surface: const Color.fromARGB(255, 42, 51, 59),
        ),
        scaffoldBackgroundColor: const Color.fromARGB(255, 50, 58, 60),
      ),
      home: GroceryScreen(groceryService: groceryService),
    ),
  );
}
