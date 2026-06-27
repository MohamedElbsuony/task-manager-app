part of 'projects_bloc.dart';

sealed class ProjectsState extends Equatable {
  const ProjectsState();

  @override
  List<Object> get props => [];
}

final class ProjectsInitial extends ProjectsState {}

final class ProjectsLoading extends ProjectsState {}

final class ProjectsLoaded extends ProjectsState {
  final ProjectsModelEntity projects;

  const ProjectsLoaded(this.projects);

  @override
  List<Object> get props => [projects];

  //copyWith
  ProjectsLoaded copyWith({ProjectsModelEntity? projects}) {
    return ProjectsLoaded(projects ?? this.projects);
  }
}

final class ProjectsFailure extends ProjectsState {
  final String message;

  const ProjectsFailure(this.message);

  @override
  List<Object> get props => [message];
}
