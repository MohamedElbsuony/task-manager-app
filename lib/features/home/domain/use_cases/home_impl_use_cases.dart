import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/features/home/domain/base_repo/home_base_repo.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/project_tasks_model_entity.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/projects_model_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';

import 'home_base_use_cases.dart';

class HomeImplUseCases extends HomeBaseUseCases {}
   // mason-methods-start
class GetProjectsImplUseCase extends GetProjectsBaseUseCases {

  final HomeBaseRepo homeBaseRepo;

  GetProjectsImplUseCase({required this.homeBaseRepo});

  @override
  Future<Either<NetworkException, ProjectsModelEntity>> call(NoParams params) async {
    return await homeBaseRepo.getProjects(params);
  }
}

class GetProjectTasksImplUseCase extends GetProjectTasksBaseUseCases {

  final HomeBaseRepo homeBaseRepo;

  GetProjectTasksImplUseCase({required this.homeBaseRepo});

  @override
  Future<Either<NetworkException, ProjectTasksModelEntity>> call(int params) async {
    return await homeBaseRepo.getProjectTasks(params);
  }
}

class UpdateTaskImplUseCase extends UpdateTaskBaseUseCases {

  final HomeBaseRepo homeBaseRepo;

  UpdateTaskImplUseCase({required this.homeBaseRepo});

  @override
  Future<Either<NetworkException, bool>> call(UpdateTaskInputs params) async {
    return await homeBaseRepo.updateTask(params);
  }
}

class AddTaskImplUseCase extends AddTaskBaseUseCases {

  final HomeBaseRepo homeBaseRepo;

  AddTaskImplUseCase({required this.homeBaseRepo});

  @override
  Future<Either<NetworkException, TodosEntity>> call(AddTaskInputs params) async {
    return await homeBaseRepo.addTask(params);
  }
}

// mason-methods-end