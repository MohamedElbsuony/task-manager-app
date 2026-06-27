import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/data/models/project_tasks_model/todos.dart';
import '../../../domain/entities/project_tasks_model/project_tasks_model_entity.dart';

class ProjectTasksModel extends Equatable {
  final List<Todos>? todos;
  final int? total;
  final int? skip;
  final int? limit;

  const ProjectTasksModel({
    this.todos,
    this.total,
    this.skip,
    this.limit,
  });

  ProjectTasksModel copyWith({
  List<Todos>? todos,
  int? total,
  int? skip,
  int? limit,
  }) {
    return ProjectTasksModel(
      todos: todos ?? this.todos,
      total: total ?? this.total,
      skip: skip ?? this.skip,
      limit: limit ?? this.limit,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'todos': todos,
      'total': total,
      'skip': skip,
      'limit': limit,

    };
  }

  ProjectTasksModelEntity toEntity() {
    return ProjectTasksModelEntity(
      todos: todos?.map((e) => e.toEntity()).toList(),
      total: total,
      skip: skip,
      limit: limit,
    );
  }

  factory ProjectTasksModel.fromMap(Map<String, dynamic> map) {
    return ProjectTasksModel(
      todos: map['todos'] != null ? List<Todos>.from(map['todos'].map((x) => Todos.fromMap(x))) : null,
      total: map['total']?.toInt() as int?,
      skip: map['skip']?.toInt() as int?,
      limit: map['limit']?.toInt() as int?,

    );
  }

  @override
  List<Object?> get props => [
    todos,
    total,
    skip,
    limit,

  ];
}
