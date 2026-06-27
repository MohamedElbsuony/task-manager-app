import 'package:equatable/equatable.dart';

class TodosEntity extends Equatable {
  final int? id;
  final String? todo;
  final bool? completed;
  final int? userId;

  const TodosEntity({
    this.id,
    this.todo,
    this.completed,
    this.userId,
  });

  @override
  List<Object?> get props => [
    id,
    todo,
    completed,
    userId,

  ];

  TodosEntity copyWith({
    int? id,
    String? todo,
    bool? completed,
    int? userId,
  }) {
    return TodosEntity(
      id: id ?? this.id,
      todo: todo ?? this.todo,
      completed: completed ?? this.completed,
      userId: userId ?? this.userId,
    );
  }
}
