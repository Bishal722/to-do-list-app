class TaskModel {
  String id;
  String title;
  bool completed;

  TaskModel({required this.id, required this.title, required this.completed});

  Map<String, dynamic> toJson() {
    return {"title": title, "completed": completed};
  }

  factory TaskModel.fromJson(String id, Map data) {
    return TaskModel(
      id: id,
      title: data["title"],
      completed: data["completed"],
    );
  }
}
