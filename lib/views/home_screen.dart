import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/task_controller.dart';
import '../widgets/task_card.dart';

class HomeScreen extends StatelessWidget {
  final taskController = Get.put(TaskController());

  final taskText = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Tasks"), centerTitle: true),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: taskText,
              decoration: InputDecoration(
                hintText: "Add new task",
                suffixIcon: IconButton(
                  icon: Icon(Icons.add),
                  onPressed: () {
                    taskController.addTask(taskText.text);
                    taskText.clear();
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: taskController.tasks.length,

                  itemBuilder: (context, index) {
                    final task = taskController.tasks[index];

                    return TaskCard(
                      title: task.title,
                      completed: task.completed,

                      onDelete: () {
                        taskController.deleteTask(task.id);
                      },

                      onToggle: () {
                        taskController.toggleTask(task);
                      },
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
