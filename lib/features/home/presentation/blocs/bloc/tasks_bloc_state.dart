part of 'tasks_bloc_bloc.dart';

sealed class TasksBlocState extends Equatable {
  const TasksBlocState();

  @override
  List<Object> get props => [];
}

final class TasksBlocInitial extends TasksBlocState {}

final class TasksBlocLoading extends TasksBlocState {}

final class TasksBlocLoaded extends TasksBlocState {
  final ProjectTasksModelEntity tasks;

  const TasksBlocLoaded({required this.tasks});

  @override
  List<Object> get props => [tasks];

  //copyWith
  TasksBlocLoaded copyWith({ProjectTasksModelEntity? tasks}) {
    return TasksBlocLoaded(tasks: tasks ?? this.tasks);
  }
}


final class TasksBlocFailure extends TasksBlocState {
  final String message;

  const TasksBlocFailure(this.message);

  @override
  List<Object> get props => [message];
}

final class TasksBlocAddTaskFailure extends TasksBlocState {
  final String message;
  final ProjectTasksModelEntity tasks;

  const TasksBlocAddTaskFailure(this.message, {required this.tasks});

  @override
  List<Object> get props => [message, tasks];
}