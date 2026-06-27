import 'package:dio/dio.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/errors/dio_error_mapper.dart';
import 'package:task_manager/core/network/base_api_service.dart';
import 'package:task_manager/core/network/constants_network.dart';
import 'package:task_manager/features/auth/data/models/login_model/login_model.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';

import 'auth_base_datasource.dart';

class AuthImplDatasource extends AuthBaseDatasource {
  final BaseApiService baseApiService;
  AuthImplDatasource(this.baseApiService);
  // mason-methods-start
  @override
  Future<LoginModel> login(LoginInputs params) async {
    try {
      final response = await baseApiService.post(ConstantsNetwork.login,
      data: params.toMap(),
      );

      return LoginModel.fromMap(response as Map<String, dynamic>);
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
  Future<LoginModel> register(RegisterInputs params) async {
    try {
      final response = await baseApiService.post(
        ConstantsNetwork.register,
        data: params.toMap(),
      );

      return LoginModel.fromMap(response as Map<String, dynamic>);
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
