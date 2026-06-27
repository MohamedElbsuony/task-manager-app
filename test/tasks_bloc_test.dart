import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/project_tasks_model_entity.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';
import 'package:task_manager/features/home/domain/use_cases/home_base_use_cases.dart';
import 'package:task_manager/features/home/presentation/blocs/bloc/tasks_bloc_bloc.dart';

class MockGetProjectTasksUseCase implements GetProjectTasksBaseUseCases {
  ProjectTasksModelEntity? resultData;
  NetworkException? failure;

  @override
  Future<Either<NetworkException, ProjectTasksModelEntity>> call(int params) async {
    if (failure != null) return Left(failure!);
    return Right(resultData ?? const ProjectTasksModelEntity(todos: []));
  }
}

class MockUpdateTaskUseCase implements UpdateTaskBaseUseCases {
  bool result = true;
  @override
  Future<Either<NetworkException, bool>> call(UpdateTaskInputs params) async {
    return Right(result);
  }
}

class MockAddTaskUseCase implements AddTaskBaseUseCases {
  TodosEntity? resultData;
  @override
  Future<Either<NetworkException, TodosEntity>> call(AddTaskInputs params) async {
    return Right(resultData ?? TodosEntity(id: 1, todo: params.todo, completed: params.completed, userId: params.userId));
  }
}

void main() {
  late MockGetProjectTasksUseCase mockGetProjectTasksUseCase;
  late MockUpdateTaskUseCase mockUpdateTaskUseCase;
  late MockAddTaskUseCase mockAddTaskUseCase;
  late TasksBlocBloc bloc;

  setUp(() {
    mockGetProjectTasksUseCase = MockGetProjectTasksUseCase();
    mockUpdateTaskUseCase = MockUpdateTaskUseCase();
    mockAddTaskUseCase = MockAddTaskUseCase();
    bloc = TasksBlocBloc(
      mockGetProjectTasksUseCase,
      mockUpdateTaskUseCase,
      mockAddTaskUseCase,
    );
  });

  tearDown(() {
    bloc.close();
  });

  test('initial state is TasksBlocInitial', () {
    expect(bloc.state, isA<TasksBlocInitial>());
  });

  test('GetTasksByProjectIdEvent emits TasksBlocLoading and then TasksBlocLoaded', () async {
    const dummyEntity = ProjectTasksModelEntity(
      todos: [TodosEntity(id: 1, todo: "Test task", completed: false, userId: 1)],
    );
    mockGetProjectTasksUseCase.resultData = dummyEntity;

    bloc.add(const GetTasksByProjectIdEvent(projectId: 1));

    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<TasksBlocLoading>(),
        isA<TasksBlocLoaded>(),
      ]),
    );

    final loadedState = bloc.state as TasksBlocLoaded;
    expect(loadedState.tasks.todos?.first.todo, "Test task");
  });
}
