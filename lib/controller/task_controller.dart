import 'package:get/get.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:todo_list_app/models/task_models.dart';

class TaskController extends GetxController {
  final db = FirebaseDatabase.instance.ref("tasks");

  var tasks = <TaskModel>[].obs;

  @override
  void onInit() {
    fetchTasks();
    super.onInit();
  }

  void fetchTasks() {
    db.onValue.listen((event) {
      tasks.clear();

      final data = event.snapshot.value;

      if (data != null) {
        Map map = data as Map;

        map.forEach((key, value) {
          tasks.add(TaskModel.fromJson(key, value));
        });
      }
    });
  }

  void addTask(String title) {
    db.push().set({"title": title, "completed": false});
  }

  void deleteTask(String id) {
    db.child(id).remove();
  }

  void toggleTask(TaskModel task) {
    db.child(task.id).update({"completed": !task.completed});
  }
}
