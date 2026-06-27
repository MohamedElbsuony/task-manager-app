import 'package:task_manager/features/home/data/mappers/projects_model/users_mapper.dart';

import '../../models/projects_model/projects_model.dart';
import '../../../domain/entities/projects_model/projects_model_entity.dart';

extension ProjectsModelMapper on ProjectsModelEntity {
  ProjectsModel toModel() {
    return ProjectsModel(
      users: users?.map((e) => e.toModel()).toList(),
      total: total,
      skip: skip,
      limit: limit,
    );
  }
}
