import 'package:task_manager/features/home/data/mappers/project_tasks_model/todos_mapper.dart';

import '../../models/project_tasks_model/project_tasks_model.dart';
import '../../../domain/entities/project_tasks_model/project_tasks_model_entity.dart';

extension ProjectTasksModelMapper on ProjectTasksModelEntity {
  ProjectTasksModel toModel() {
    return ProjectTasksModel(
      todos: todos?.map((e) => e.toModel()).toList(),
      total: total,
      skip: skip,
      limit: limit,
    );
  }
}
