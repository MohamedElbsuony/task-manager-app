import 'package:equatable/equatable.dart';

class AuthState extends Equatable {
  final AuthStatus status;
  // final LoginModelEntity? user;
  final bool? changeEmailRequested;
  final Map<String, dynamic>? errors;
  final bool? rememberMe;

  final String? message;

  const AuthState({
    this.errors,
    this.changeEmailRequested,
    this.status = AuthStatus.initial,
    // this.user,
    this.message,
    this.rememberMe,
  });

  AuthState copyWith({
    AuthStatus? status,
    bool? changeEmailRequested,
    Map<String, dynamic>? errors,
    // LoginModelEntity? user,
    String? message,
    bool? rememberMe,
  }) {
    return AuthState(
      status: status ?? this.status,
      errors: errors ?? this.errors,
      // user: user ?? this.user,
      message: message ?? this.message,
      changeEmailRequested: changeEmailRequested ?? this.changeEmailRequested,
      rememberMe: rememberMe ?? this.rememberMe,
    );
  }

  @override
  List<Object?> get props => [
    status,
    // user,
    message,
    errors,
    changeEmailRequested,
  ];
}

enum AuthStatus {
  initial,
  loading,
  authenticated,
  unauthenticated,
  failure,
  error,
  registered,
}
