import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';

class AddTaskInputs {
  final String todo;
  final bool completed;
  final int userId;

  AddTaskInputs({
    required this.todo,
    this.completed = false,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'todo': todo,
      'completed': completed,
      'userId': userId,
    };
  }

  /// بيعمل entity مؤقتة بـ id = -1 عشان الـ optimistic update
  TodosEntity toOptimisticEntity() {
    return TodosEntity(
      id: -1,
      todo: todo,
      completed: completed,
      userId: userId,
    );
  }
}
