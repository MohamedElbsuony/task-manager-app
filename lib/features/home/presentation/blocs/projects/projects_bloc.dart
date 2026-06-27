import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/features/home/domain/entities/projects_model/projects_model_entity.dart';
import 'package:task_manager/features/home/domain/use_cases/home_base_use_cases.dart';

part 'projects_event.dart';
part 'projects_state.dart';

class ProjectsBloc extends Bloc<ProjectsEvent, ProjectsState> {
  final GetProjectsBaseUseCases getProjectsBaseUseCases;
  ProjectsBloc(this.getProjectsBaseUseCases) : super(ProjectsInitial()) {
    on<ProjectsEvent>(_onEvent);
  }

  FutureOr<void> _onEvent(
    ProjectsEvent event,
    Emitter<ProjectsState> emit,
  ) async {
    return switch (event) {
      final GetProjectsEvent e => _fetchProjectsHandler(e, emit),
    };
  }

  FutureOr<void> _fetchProjectsHandler(
    GetProjectsEvent e,
    Emitter<ProjectsState> emit,
  ) async {
    try {
      emit(ProjectsLoading());
      final result = await getProjectsBaseUseCases.call(NoParams());
      await result.fold(
        (failure) async {
          emit(ProjectsFailure(failure.message));
        },
        (data) async {
          emit(ProjectsLoaded(data));
        },
      );
    } catch (e) {
      emit(ProjectsFailure(e.toString()));
    }
  }
}
