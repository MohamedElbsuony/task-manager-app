import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/errors/dio_error_mapper.dart';
import 'package:task_manager/core/network/base_api_service.dart';
import 'package:task_manager/core/network/constants_network.dart';
import 'package:task_manager/core/utils/no_params.dart';
import 'package:task_manager/features/home/data/models/project_tasks_model/project_tasks_model.dart';
import 'package:task_manager/features/home/data/models/project_tasks_model/todos.dart';
import 'package:task_manager/features/home/data/models/projects_model/projects_model.dart';
import 'package:task_manager/features/home/domain/inputs/add_task_inputs.dart';
import 'package:task_manager/features/home/domain/inputs/update_task_inputs.dart';

import 'home_base_datasource.dart';

class HomeImplDatasource extends HomeBaseDatasource {
  final BaseApiService baseApiService;
  HomeImplDatasource(this.baseApiService);

  // mason-methods-start
  @override
  Future<ProjectsModel> getProjects(NoParams params) async {
    try {
      final response = await baseApiService.get(ConstantsNetwork.projects);

      // Cache the raw response map in Hive for offline support
      final box = Hive.box('cache_box');
      await box.put('projects_cache', json.encode(response));

      return ProjectsModel.fromMap(response as Map<String, dynamic>);
    } catch (e) {
      // Try to load cached data from Hive box when offline/failed
      final box = Hive.box('cache_box');
      final String? cachedData = box.get('projects_cache') as String?;
      if (cachedData != null) {
        try {
          final decoded = json.decode(cachedData) as Map<String, dynamic>;
          return ProjectsModel.fromMap(decoded);
        } catch (_) {}
      }

      if (e is DioException) {
        throw handleDioException(e);
      }
      if (e is NetworkException) rethrow;
      throw NetworkException(
        message: e.toString(),
        type: NetworkErrorType.unknown,
      );
    }
  }

  @override
  Future<ProjectTasksModel> getProjectTasks(int params) async {
    try {
      final response = await baseApiService.get(
        '${ConstantsNetwork.tasks}/${params.toString()}',
      );

      // Cache the raw response map in Hive for offline support
      final box = Hive.box('cache_box');
      await box.put('tasks_cache_$params', json.encode(response));

      return ProjectTasksModel.fromMap(response as Map<String, dynamic>);
    } catch (e) {
      // Try to load cached data from Hive box when offline/failed
      final box = Hive.box('cache_box');
      final String? cachedData = box.get('tasks_cache_$params') as String?;
      if (cachedData != null) {
        try {
          final decoded = json.decode(cachedData) as Map<String, dynamic>;
          return ProjectTasksModel.fromMap(decoded);
        } catch (_) {}
      }

      if (e is DioException) {
        throw handleDioException(e);
      }
      if (e is NetworkException) rethrow;
      throw NetworkException(
        message: e.toString(),
        type: NetworkErrorType.unknown,
      );
    }
  }

  @override
  Future<bool> updateTask(UpdateTaskInputs params) async {
    try {
      final response = await baseApiService.put(
        "${ConstantsNetwork.updateTask}/${params.taskId}",
        data: params.toMap(),
      );

      return response["completed"] as bool;
    } on DioException catch (e) {
      throw handleDioException(e);
    } catch (e) {
      if (e is NetworkException) rethrow;
      throw NetworkException(
        message: e.toString(),
        type: NetworkErrorType.unknown,
      );
    }
  }

  @override
  Future<Todos> addTask(AddTaskInputs params) async {
    try {
      final response = await baseApiService.post(
        ConstantsNetwork.addTask,
        data: params.toMap(),
      );

      return Todos.fromMap(response as Map<String, dynamic>);
    } on DioException catch (e) {
      throw handleDioException(e);
    } catch (e) {
      if (e is NetworkException) rethrow;
      throw NetworkException(
        message: e.toString(),
        type: NetworkErrorType.unknown,
      );
    }
  }

  // mason-methods-end
}
