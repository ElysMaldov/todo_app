import 'package:flutter/material.dart';
import 'package:todo_app/util/button.dart';

class TodoAddDialog extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSave;
  final VoidCallback onCancel;

  const TodoAddDialog({
    super.key,
    required this.controller,
    required this.onCancel,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      // backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      content: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: "Add a new task",
                labelText: "New Task",
              ),
              controller: controller,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,

              children: [
                Button(name: "Cancel", onPressed: onCancel),
                const SizedBox(width: 8),
                Button(name: "Save", onPressed: onSave),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
