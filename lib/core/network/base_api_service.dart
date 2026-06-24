import 'package:dio/dio.dart';
import 'package:task_manager/core/errors/dio_error_mapper.dart';
 
abstract class BaseApiService {
  final Dio dio;

  BaseApiService(this.dio);

  Future<T> get<T>(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);
      return response.data as T;
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  Future<T> post<T>(String path, {dynamic data}) async {
    try {
      final response = await dio.post(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  Future<T> put<T>(
    String path, {
    dynamic data,
    Options? options,

    String? contentType,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await dio.put(
        path,
        data: data,
          
        options: options?.copyWith(contentType: contentType, headers: headers),
      );
      return response.data as T;
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  Future<T> delete<T>(String path, {dynamic data}) async {
    try {
      final response = await dio.delete(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  Future<T> patch<T>(String path, {dynamic data}) async {
    try {
      final response = await dio.patch(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }

  Future<T> head<T>(String path, {dynamic data}) async {
    try {
      final response = await dio.head(path, data: data);
      return response.data as T;
    } on DioException catch (e) {
      throw handleDioException(e);
    }
  }
}

class BaseApiServiceImpl extends BaseApiService {
  BaseApiServiceImpl(super.dio);
}
