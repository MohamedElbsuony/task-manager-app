import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/storage/storage_keys.dart';
import 'package:task_manager/core/storage/storage_service.dart';
import 'package:task_manager/features/auth/domain/entities/login_model/login_model_entity.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';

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
        await StorageService.secure.saveString(StorageKeys.accessToken, token);
        
        // Save user details for Profile / Settings Screen
        final String fullName = '${entity.firstName ?? ''} ${entity.lastName ?? ''}'.trim();
        await StorageService.shared.saveString(
          StorageKeys.userName,
          fullName.isNotEmpty ? fullName : (entity.username ?? ''),
        );
        await StorageService.shared.saveString(
          StorageKeys.userEmail,
          entity.email ?? 'user@example.com',
        );
        await StorageService.shared.saveString(
          StorageKeys.userImage,
          entity.image ?? '...',
        );
        await StorageService.shared.saveString(
          StorageKeys.userId,
          entity.id?.toString() ?? '5',
        );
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

  @override
  Future<Either<NetworkException, LoginModelEntity>> register(
    RegisterInputs params,
  ) async {
    try {
      final model = await authBaseDatasource.register(params);
      final entity = model.toEntity();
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
