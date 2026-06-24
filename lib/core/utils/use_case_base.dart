import 'package:dartz/dartz.dart';
import 'package:task_manager/core/errors/custom_error.dart';

abstract class BaseUseCases<T, Params> {
  Future<Either<NetworkException, T>> call(Params params);
}
