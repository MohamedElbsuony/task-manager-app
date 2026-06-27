import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/project_tasks_model_entity.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/projects_model_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';

abstract class HomeBaseRepo {
  // mason-methods-start
Future<Either<NetworkException, ProjectsModelEntity>> getProjects(NoParams params);

Future<Either<NetworkException, ProjectTasksModelEntity>> getProjectTasks(int params);

Future<Either<NetworkException, bool>> updateTask(UpdateTaskInputs params);

Future<Either<NetworkException, TodosEntity>> addTask(AddTaskInputs params);
// mason-methods-end
}
