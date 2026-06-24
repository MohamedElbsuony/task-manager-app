import 'package:task_manager/core/network/base_api_service.dart';

import 'auth_base_datasource.dart';

class AuthImplDatasource extends AuthBaseDatasource {
  final BaseApiService baseApiService;
  AuthImplDatasource(this.baseApiService);
  // mason-methods-start

  // mason-methods-end
}
