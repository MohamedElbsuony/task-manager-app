import 'package:equatable/equatable.dart';
import 'package:task_manager/features/home/data/models/projects_model/users.dart';
import '../../../domain/entities/projects_model/projects_model_entity.dart';

class ProjectsModel extends Equatable {
  final List<Users>? users;
  final int? total;
  final int? skip;
  final int? limit;

  const ProjectsModel({
    this.users,
    this.total,
    this.skip,
    this.limit,
  });

  ProjectsModel copyWith({
  List<Users>? users,
  int? total,
  int? skip,
  int? limit,
  }) {
    return ProjectsModel(
      users: users ?? this.users,
      total: total ?? this.total,
      skip: skip ?? this.skip,
      limit: limit ?? this.limit,

    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'users': users,
      'total': total,
      'skip': skip,
      'limit': limit,

    };
  }

  ProjectsModelEntity toEntity() {
    return ProjectsModelEntity(
      users: users?.map((e) => e.toEntity()).toList(),
      total: total,
      skip: skip,
      limit: limit,
    );
  }

  factory ProjectsModel.fromMap(Map<String, dynamic> map) {
    return ProjectsModel(
      users: map['users'] != null ? List<Users>.from(map['users'].map((x) => Users.fromMap(x))) : null,
      total: map['total']?.toInt() as int?,
      skip: map['skip']?.toInt() as int?,
      limit: map['limit']?.toInt() as int?,

    );
  }

  @override
  List<Object?> get props => [
    users,
    total,
    skip,
    limit,

  ];
}
