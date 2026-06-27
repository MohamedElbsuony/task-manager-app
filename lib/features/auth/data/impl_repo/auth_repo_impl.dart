import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/storage/storage_keys.dart';
import 'package:task_manager/core/storage/storage_service.dart';
import 'package:task_manager/features/auth/domain/entities/login_model/login_model_entity.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';

import '../../domain/base_repo/auth_base_repo.dart';
import '../datasource/auth_base_datasource.dart';

class AuthImplRepo extends AuthBaseRepo {
  final AuthBaseDatasource authBaseDatasource;

  AuthImplRepo(this.authBaseDatasource);

  // mason-methods-start
  @override
  Future<Either<NetworkException, LoginModelEntity>> login(
    LoginInputs params,
  ) async {
    try {
      final model = await authBaseDatasource.login(params);
      final entity = model.toEntity();
      final token = entity.accessToken;
      if (token != null && token.isNotEmpty) {
        StorageService.secure.saveString(StorageKeys.accessToken, token);
      }

      return Right(entity);
    } on NetworkException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(
        NetworkException(message: e.toString(), type: NetworkErrorType.unknown),
      );
    }
  }

  // mason-methods-end
}
