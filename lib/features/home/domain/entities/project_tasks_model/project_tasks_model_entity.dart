import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';

class ProjectTasksModelEntity extends Equatable {
  final List<TodosEntity>? todos;
  final int? total;
  final int? skip;
  final int? limit;

  const ProjectTasksModelEntity({
    this.todos,
    this.total,
    this.skip,
    this.limit,
  });

  @override
  List<Object?> get props => [
    todos,
    total,
    skip,
    limit,

  ];

  ProjectTasksModelEntity copyWith({
    List<TodosEntity>? todos,
    int? total,
    int? skip,
    int? limit,
  }) {
    return ProjectTasksModelEntity(
      todos: todos ?? this.todos,
      total: total ?? this.total,
      skip: skip ?? this.skip,
      limit: limit ?? this.limit,
    );
  }
}
