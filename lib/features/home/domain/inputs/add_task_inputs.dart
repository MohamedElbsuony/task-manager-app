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

  /// Creates a temporary entity with id = -1 for optimistic UI updates
  TodosEntity toOptimisticEntity() {
    return TodosEntity(
      id: -1,
      todo: todo,
      completed: completed,
      userId: userId,
    );
  }
}
