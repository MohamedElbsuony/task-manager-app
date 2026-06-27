import 'package:equatable/equatable.dart';

class LoginInputs extends Equatable{
  final String userName;
  final String password;

  const LoginInputs({
    required this.userName,
    required this.password,
  });

  @override
  List<Object?> get props => [userName, password];

  // toMap
  Map<String, dynamic> toMap() {
    return {
      'username': userName,
      'password': password,
      "expiresInMins": 30,
    };
  }
}