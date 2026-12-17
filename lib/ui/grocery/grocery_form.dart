import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:grocery_project/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key, this.groceryToEdit});

  final Grocery? groceryToEdit;

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = "";
  late final TextEditingController _nameController;
  late final TextEditingController _quantityController;

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid =>
      itemName == widget.groceryToEdit?.name ||
      (itemName.length >= 5 && itemName.contains("ronan"));

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  // TODO Task 2.1 : add the quantity state + its validation (between 5 and 10)
  String itemQuantity = "";
  int? get quantity => int.tryParse(itemQuantity);

  bool get isQuantityValid {
    final value = quantity;
    return value != null &&
        (value == widget.groceryToEdit?.quantity ||
            (value >= 5 && value <= 10));
  }

  // TODO Task 2.2 : add the selected category state
  GroceryCategory itemCategory = GroceryCategory.fruit;

  // TODO Task 2.3 : add a getter isFormValid
  bool get isFormValid => isValueValid && isQuantityValid;

  @override
  void initState() {
    super.initState();
    final grocery = widget.groceryToEdit;
    if (grocery != null) {
      itemName = grocery.name;
      itemQuantity = grocery.quantity.toString();
      itemCategory = grocery.category;
    }
    _nameController = TextEditingController(text: itemName);
    _quantityController = TextEditingController(text: itemQuantity);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  void onCreate() {
    // TODO Task 2.4 :
    //  1 - Create a grocery with the name, quantity and category
    //  2 - Send it back to the GroceryScreen and close the form
    if (!isFormValid) return;

    final grocery = Grocery(
      id: widget.groceryToEdit?.id,
      name: itemName,
      quantity: quantity!,
      category: itemCategory,
    );
    Navigator.pop<Grocery>(context, grocery);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.groceryToEdit != null;
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + keyboardInset + bottomPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                Text(
                  isEditing ? "Edit item" : "Add a new item",
                  style: const TextStyle(fontSize: 20),
                ),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(label: Text("Title")),
                  onChanged: onNameChanged,
                ),
                if (showMessage)
                  Text(messageText, style: TextStyle(color: messageColor)),

                // TODO Task 2.1 : add the quantity TextField (digits only) + its message
                TextField(
                  controller: _quantityController,
                  decoration: const InputDecoration(label: Text("Quantity")),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (value) => setState(() => itemQuantity = value),
                ),
                if (itemQuantity.isNotEmpty)
                  Text(
                    isQuantityValid
                        ? "Valid"
                        : "Quantity must be between 5 and 10",
                    style: TextStyle(
                      color: isQuantityValid ? Colors.green : Colors.red,
                    ),
                  ),

                // TODO Task 2.2 : add the category DropdownButton
                DropdownButton<GroceryCategory>(
                  value: itemCategory,
                  isExpanded: true,
                  items: [
                    for (final category in GroceryCategory.values)
                      DropdownMenuItem(
                        value: category,
                        child: Row(
                          children: [
                            Container(
                              width: 16,
                              height: 16,
                              color: category.color,
                            ),
                            const SizedBox(width: 10),
                            Text(category.label),
                          ],
                        ),
                      ),
                  ],
                  onChanged: (category) {
                    if (category == null) return;
                    setState(() => itemCategory = category);
                  },
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: const Text("Cancel")),
              const SizedBox(width: 10),
              // TODO Task 2.3 : disable this button when the form is invalid
              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text(isEditing ? "Save" : "Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
