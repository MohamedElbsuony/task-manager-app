import '../../models/login_model/login_model.dart';
import '../../../domain/entities/login_model/login_model_entity.dart';

extension LoginModelMapper on LoginModelEntity {
  LoginModel toModel() {
    return LoginModel(
      id: id,
      username: username,
      email: email,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      image: image,
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }
}
