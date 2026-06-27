part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props => [];
}

// check auth event
// class CheckAuthEvent extends AuthEvent {}

// login event
class LoginEvent extends AuthEvent {
  final LoginInputs params;

  const LoginEvent(this.params);
  @override
  List<Object> get props => [params];
}

// register event
class RegisterEvent extends AuthEvent {
  final RegisterInputs params;

  const RegisterEvent(this.params);
  @override
  List<Object> get props => [params];
}

// // logout event
// class LogoutEvent extends AuthEvent {
//   const LogoutEvent();
// }
