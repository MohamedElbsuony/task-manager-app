import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/users_entity.dart';

class ProjectsModelEntity extends Equatable {
  final List<UsersEntity>? users;
  final int? total;
  final int? skip;
  final int? limit;

  const ProjectsModelEntity({
    this.users,
    this.total,
    this.skip,
    this.limit,
  });

  @override
  List<Object?> get props => [
    users,
    total,
    skip,
    limit,

  ];
}
