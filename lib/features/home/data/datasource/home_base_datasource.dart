import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/features/home/data/models/project_tasks_model/project_tasks_model.dart';
import 'package:task_manager/features/home/data/models/project_tasks_model/todos.dart';
import 'package:task_manager/features/home/data/models/projects_model/projects_model.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';

abstract class HomeBaseDatasource {
   // mason-methods-start
Future<ProjectsModel> getProjects(NoParams params);

Future<ProjectTasksModel> getProjectTasks(int params);

Future<bool> updateTask(UpdateTaskInputs params);

Future<Todos> addTask(AddTaskInputs params);
// mason-methods-end
}
