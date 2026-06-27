part of 'tasks_bloc_bloc.dart';

sealed class TasksBlocEvent extends Equatable {
  const TasksBlocEvent();

  @override
  List<Object> get props => [];
}

class GetTasksByProjectIdEvent extends TasksBlocEvent {
  final int projectId;
  const GetTasksByProjectIdEvent({required this.projectId});

  @override
  List<Object> get props => [projectId];
}

class UpdateTaskEvent extends TasksBlocEvent {
  final UpdateTaskInputs inputs;
  const UpdateTaskEvent({required this.inputs});

  @override
  List<Object> get props => [inputs];
}

class AddTaskEvent extends TasksBlocEvent {
  final AddTaskInputs inputs;
  const AddTaskEvent({required this.inputs});

  @override
  List<Object> get props => [inputs];
}