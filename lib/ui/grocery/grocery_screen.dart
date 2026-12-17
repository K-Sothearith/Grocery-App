import 'package:flutter/material.dart';
import 'package:grocery_project/models/grocery.dart';
import 'package:grocery_project/service/grocery_service.dart';
import 'package:grocery_project/ui/grocery/grocery_form.dart';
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
  final Set<String> _selectedGroceryIds = {};
  bool _isSelecting = false;

  Future<Grocery?> _showGroceryForm({Grocery? groceryToEdit}) {
    // TODO Task 1.3 : open the GroceryForm in a modal bottom sheet
    return showModalBottomSheet<Grocery>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => GroceryForm(groceryToEdit: groceryToEdit),
    );
  }

  Future<void> onCreateGrocery() async {
    // TODO Part 3 : get the created grocery,
    //   add it using the grocery service and refresh the screen
    final grocery = await _showGroceryForm();
    if (!mounted || grocery == null) return;

    setState(() => widget.groceryService.addGrocery(grocery));
  }

  Future<void> onEditGrocery(Grocery grocery) async {
    final editedGrocery = await _showGroceryForm(groceryToEdit: grocery);
    if (!mounted || editedGrocery == null) return;

    setState(() => widget.groceryService.updateGrocery(editedGrocery));
  }

  // TODO Part 4 : create onRemoveGrocery(Grocery grocery)
  //   remove the grocery using the grocery service and refresh the screen
  void onRemoveGrocery(Grocery grocery) {
    setState(() => widget.groceryService.removeGrocery(grocery.id));
  }

  void onToggleSelection(Grocery grocery) {
    setState(() {
      _isSelecting = true;
      if (!_selectedGroceryIds.add(grocery.id)) {
        _selectedGroceryIds.remove(grocery.id);
      }
    });
  }

  void onExitSelection() {
    setState(() {
      _selectedGroceryIds.clear();
      _isSelecting = false;
    });
  }

  void onRemoveSelectedGroceries() {
    setState(() {
      for (final id in _selectedGroceryIds) {
        widget.groceryService.removeGrocery(id);
      }
      _selectedGroceryIds.clear();
      _isSelecting = false;
    });
  }

  Widget get content {
    final allGrocery = widget.groceryService.groceries;
    if (allGrocery.isEmpty) {
      return const Center(child: Text('No items added yet.'));
    }

    return ReorderableListView.builder(
      itemCount: allGrocery.length,
      buildDefaultDragHandles: false,
      onReorderItem: (oldIndex, newIndex) {
        setState(
          () => widget.groceryService.reorderGrocery(oldIndex, newIndex),
        );
      },
      itemBuilder: (context, index) {
        final grocery = allGrocery[index];
        final key = ValueKey(grocery.id);

        if (_isSelecting) {
          return GroceryTile(
            key: key,
            grocery: grocery,
            leading: Checkbox(
              value: _selectedGroceryIds.contains(grocery.id),
              onChanged: (_) => onToggleSelection(grocery),
            ),
            onTap: () => onToggleSelection(grocery),
          );
        }

        // TODO Part 4 : wrap the tile in a Dismissible to remove it on swipe
        return Dismissible(
          key: key,
          direction: DismissDirection.horizontal,
          onDismissed: (_) => onRemoveGrocery(grocery),
          child: GroceryTile(
            grocery: grocery,
            onTap: () => onEditGrocery(grocery),
            onLongPress: () => onToggleSelection(grocery),
            // Reorder from the handle so a long press on the tile selects it.
            dragHandle: ReorderableDragStartListener(
              index: index,
              child: const Icon(
                Icons.drag_handle,
                semanticLabel: 'Drag to reorder',
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: _isSelecting ? CloseButton(onPressed: onExitSelection) : null,
        actions: [
          if (_isSelecting)
            IconButton(
              tooltip: 'Delete selected',
              onPressed: _selectedGroceryIds.isEmpty
                  ? null
                  : onRemoveSelectedGroceries,
              icon: const Icon(Icons.delete),
            )
          else
            IconButton(onPressed: onCreateGrocery, icon: const Icon(Icons.add)),
        ],
        title: _isSelecting
            ? Text('${_selectedGroceryIds.length} selected')
            : const Text('Your Groceries'),
      ),
      body: content,
    );
  }
}
