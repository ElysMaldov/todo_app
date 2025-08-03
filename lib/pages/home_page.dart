import 'package:flutter/material.dart';
import 'package:todo_app/data/database.dart';
import 'package:todo_app/util/todo_add_dialog.dart';
import 'package:todo_app/util/todo_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TodoDataBase {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (todoBox.get("TODO_LIST") == null) {
      createInitialData();
    } else {
      loadData();
    }
  }

  void checkboxChanged(bool value, int index) {
    setState(() {
      todoList[index][1] = !todoList[index][1];
    });

    updateData();
  }

  void saveNewTask() {
    setState(() {
      todoList.add([_controller.text, false]);
    });

    updateData();

    Navigator.of(context).pop();

    _controller.clear();
  }

  void deleteTask(BuildContext context, int index) {
    setState(() {
      todoList.removeAt(index);
    });

    updateData();
  }

  void createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return TodoAddDialog(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("To Do")),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        child: Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context, index) {
          final todo = todoList[index];

          return TodoTile(
            taskName: todo[0],
            isFinished: todo[1],
            onChanged: (value) => checkboxChanged(value ?? false, index),
            deleteTodo: (context) => deleteTask(context, index),
          );
        },
      ),
    );
  }
}
