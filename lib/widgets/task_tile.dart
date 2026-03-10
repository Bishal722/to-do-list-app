import 'package:flutter/material.dart';

class TaskTile extends StatelessWidget {
  final String title;
  final bool completed;
  final Function onDelete;
  final Function onToggle;

  const TaskTile({
    super.key,
    required this.title,
    required this.completed,
    required this.onDelete,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          decoration: completed
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),

      leading: Checkbox(value: completed, onChanged: (_) => onToggle()),

      trailing: IconButton(
        icon: const Icon(Icons.delete),
        onPressed: () => onDelete(),
      ),
    );
  }
}
