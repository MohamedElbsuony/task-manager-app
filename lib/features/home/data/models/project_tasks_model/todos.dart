import 'package:equatable/equatable.dart';
import '../../../domain/entities/project_tasks_model/todos_entity.dart';

class Todos extends Equatable {
  final int? id;
  final String? todo;
  final bool? completed;
  final int? userId;

  const Todos({
    this.id,
    this.todo,
    this.completed,
    this.userId,
  });

  Todos copyWith({
  int? id,
  String? todo,
  bool? completed,
  int? userId,
  }) {
    return Todos(
      id: id ?? this.id,
      todo: todo ?? this.todo,
      completed: completed ?? this.completed,
      userId: userId ?? this.userId,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'todo': todo,
      'completed': completed,
      'userId': userId,

    };
  }

  TodosEntity toEntity() {
    return TodosEntity(
      id: id,
      todo: todo,
      completed: completed,
      userId: userId,
    );
  }

  factory Todos.fromMap(Map<String, dynamic> map) {
    return Todos(
      id: map['id']?.toInt() as int?,
      todo: map['todo'] as String?,
      completed: map['completed'] as bool?,
      userId: map['userId']?.toInt() as int?,

    );
  }

  @override
  List<Object?> get props => [
    id,
    todo,
    completed,
    userId,

  ];
}
