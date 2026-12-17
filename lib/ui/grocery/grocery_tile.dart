import 'package:flutter/material.dart';

import '../../models/grocery.dart';

class GroceryTile extends StatelessWidget {
  const GroceryTile({
    super.key,
    required this.grocery,
    this.leading,
    this.dragHandle,
    this.onTap,
    this.onLongPress,
  });

  final Grocery grocery;
  final Widget? leading;
  final Widget? dragHandle;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final handle = dragHandle;
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListTile(
        onTap: onTap,
        onLongPress: onLongPress,
        // TODO Task 1.1 : display a 20x20 square with the category color
        leading:
            leading ??
            Container(height: 20, width: 20, color: grocery.category.color),
        title: Text(grocery.name),

        // TODO Task 1.2 : display the grocery quantity
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('${grocery.quantity}'),
            if (handle != null) ...[const SizedBox(width: 12), handle],
          ],
        ),
      ),
    );
  }
}
