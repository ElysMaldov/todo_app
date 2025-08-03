import 'package:hive_flutter/hive_flutter.dart';

mixin TodoDataBase {
  final todoBox = Hive.box("todobox");
  List todoList = [];

  /// For first time app runs
  void createInitialData() {
    todoList = [
      ["Make Tutorial", false],
      ["Do Exercise", false],
    ];
  }

  void loadData() {
    todoList = todoBox.get("TODO_LIST");
  }

  void updateData() {
    todoBox.put("TODO_LIST", todoList);
  }
}
