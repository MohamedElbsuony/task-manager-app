import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/core/utils/use_case_base.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/project_tasks_model_entity.dart';
import 'package:task_manager/features/home/domain/entities/project_tasks_model/todos_entity.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/projects_model_entity.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';

abstract class HomeBaseUseCases {
  
}
   // mason-methods-start
abstract class GetProjectsBaseUseCases implements BaseUseCases<ProjectsModelEntity, NoParams> {}

abstract class GetProjectTasksBaseUseCases implements BaseUseCases<ProjectTasksModelEntity, int> {}

abstract class UpdateTaskBaseUseCases implements BaseUseCases<bool, UpdateTaskInputs> {}

abstract class AddTaskBaseUseCases implements BaseUseCases<TodosEntity, AddTaskInputs> {}
// mason-methods-end