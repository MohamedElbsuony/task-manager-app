import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/project_tasks_model_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';
import 'package:task_manager/features/home/domain/use_cases/home_base_use_cases.dart';

part 'tasks_bloc_event.dart';
part 'tasks_bloc_state.dart';

class TasksBlocBloc extends Bloc<TasksBlocEvent, TasksBlocState> {
  final GetProjectTasksBaseUseCases getProjectTasksBaseUseCases;
  final UpdateTaskBaseUseCases updateTaskBaseUseCases;
  final AddTaskBaseUseCases addTaskBaseUseCases;
  TasksBlocBloc(
    this.getProjectTasksBaseUseCases,
    this.updateTaskBaseUseCases,
    this.addTaskBaseUseCases,
  ) : super(TasksBlocInitial()) {
    on<TasksBlocEvent>(_onEvent);
  }

  FutureOr<void> _onEvent(
    TasksBlocEvent event,
    Emitter<TasksBlocState> emit,
  ) async {
    return switch (event) {
      final GetTasksByProjectIdEvent e => _getTasksByProjectIdHandler(e, emit),
      final UpdateTaskEvent e => _updateTaskHandler(e, emit),
      final AddTaskEvent e => _addTaskHandler(e, emit),
    };
  }

  FutureOr<void> _getTasksByProjectIdHandler(
    GetTasksByProjectIdEvent e,
    Emitter<TasksBlocState> emit,
  ) async {
    try {
      emit(TasksBlocLoading());
      final result = await getProjectTasksBaseUseCases.call(e.projectId);
      await result.fold(
        (failure) async {
          emit(TasksBlocFailure(failure.message));
        },
        (data) async {
          emit(TasksBlocLoaded(tasks: data));
        },
      );
    } catch (e) {
      emit(TasksBlocFailure(e.toString()));
    }
  }

  FutureOr<void> _updateTaskHandler(
    UpdateTaskEvent e,
    Emitter<TasksBlocState> emit,
  ) async {
    if (state is TasksBlocLoaded) {
      final currentState = state as TasksBlocLoaded;

      final updatedTodos = currentState.tasks.todos?.map((todo) {
        if (todo.id.toString() == e.inputs.taskId.toString()) {
          return todo.copyWith(completed: e.inputs.completed);
        }
        return todo;
      }).toList();

      final updatedEntity = currentState.tasks.copyWith(todos: updatedTodos);

      emit(TasksBlocLoaded(tasks: updatedEntity));

      final result = await updateTaskBaseUseCases.call(e.inputs);

      await result.fold((failure) async {
        final revertedTodos = updatedTodos?.map((todo) {
          if (todo.id.toString() == e.inputs.taskId.toString()) {
            return todo.copyWith(completed: !e.inputs.completed!);
          }
          return todo;
        }).toList();

        emit(
          TasksBlocLoaded(
            tasks: currentState.tasks.copyWith(todos: revertedTodos),
          ),
        );
      }, (successData) async {});
    }
  }

  FutureOr<void> _addTaskHandler(
    AddTaskEvent e,
    Emitter<TasksBlocState> emit,
  ) async {
    if (state is TasksBlocLoaded) {
      final currentState = state as TasksBlocLoaded;

      // 1) Add task immediately to UI (Optimistic update)
      final optimisticTodo = e.inputs.toOptimisticEntity();
      final optimisticTodos = [
        optimisticTodo,
        ...?currentState.tasks.todos,
      ];
      emit(TasksBlocLoaded(tasks: currentState.tasks.copyWith(todos: optimisticTodos)));

      // 2) Send api request
      final result = await addTaskBaseUseCases.call(e.inputs);

      await result.fold(
        (failure) async {
          // If failed: revert to previous state
          emit(TasksBlocLoaded(tasks: currentState.tasks));
          emit(TasksBlocAddTaskFailure(
            failure.message,
            tasks: currentState.tasks,
          ));
        },
        (newTodo) async {
          // If success: replace optimistic entity with real data
          final realTodos = optimisticTodos.map((todo) {
            if (todo.id == -1) return newTodo;
            return todo;
          }).toList();
          emit(TasksBlocLoaded(tasks: currentState.tasks.copyWith(todos: realTodos)));
        },
      );
    }
  }
}
