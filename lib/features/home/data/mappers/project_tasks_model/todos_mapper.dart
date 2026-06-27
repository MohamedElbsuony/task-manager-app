import '../../models/project_tasks_model/todos.dart';
import '../../../domain/entities/project_tasks_model/todos_entity.dart';

extension TodosMapper on TodosEntity {
  Todos toModel() {
    return Todos(
      id: id,
      todo: todo,
      completed: completed,
      userId: userId,
    );
  }
}
