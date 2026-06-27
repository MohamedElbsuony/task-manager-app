import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/project_tasks_model_entity.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/projects_model_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';

import '../../domain/base_repo/home_base_repo.dart';
import '../datasource/home_base_datasource.dart';

class HomeImplRepo extends HomeBaseRepo {
  final HomeBaseDatasource homeBaseDatasource;

  HomeImplRepo(this.homeBaseDatasource);

  // mason-methods-start
  @override
  Future<Either<NetworkException, ProjectsModelEntity>> getProjects(
    NoParams params,
  ) async {
    try {
      final model = await homeBaseDatasource.getProjects(params);
      final entity = model.toEntity();
      return Right(entity);
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        NetworkException(message: e.toString(), type: NetworkErrorType.unknown),
      );
    }
  }

  @override
  Future<Either<NetworkException, ProjectTasksModelEntity>> getProjectTasks(
    int params,
  ) async {
    try {
      final model = await homeBaseDatasource.getProjectTasks(params);
      final entity = model.toEntity();
      return Right(entity);
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        NetworkException(message: e.toString(), type: NetworkErrorType.unknown),
      );
    }
  }

  @override
  Future<Either<NetworkException, bool>> updateTask(
    UpdateTaskInputs params,
  ) async {
    try {
      final model = await homeBaseDatasource.updateTask(params);
      final entity = model;
      return Right(entity);
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        NetworkException(message: e.toString(), type: NetworkErrorType.unknown),
      );
    }
  }

  @override
  Future<Either<NetworkException, TodosEntity>> addTask(
    AddTaskInputs params,
  ) async {
    try {
      final model = await homeBaseDatasource.addTask(params);
      return Right(model.toEntity());
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        NetworkException(message: e.toString(), type: NetworkErrorType.unknown),
      );
    }
  }

  // mason-methods-end
}
