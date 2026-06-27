import 'package:equatable/equatable.dart';

class RegisterInputs extends Equatable {
  final String name;
  final String email;
  final String username;
  final String password;

  const RegisterInputs({
    required this.name,
    required this.email,
    required this.username,
    required this.password,
  });

  @override
  List<Object?> get props => [name, email, username, password];

  Map<String, dynamic> toMap() {
    final parts = name.trim().split(' ');
    final firstName = parts.first;
    final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : 'User';

    return {
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'username': username,
      'password': password,
    };
  }
}
