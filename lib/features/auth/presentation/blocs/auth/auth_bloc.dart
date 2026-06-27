import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/inputs/register_inputs.dart';
import 'package:task_manager/features/auth/domain/use_cases/auth_base_use_cases.dart';
import 'package:task_manager/features/auth/presentation/blocs/auth/auth_state.dart';

part 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;
  final LoginBaseUseCases loginBaseUseCases;
  final RegisterBaseUseCases registerBaseUseCases;

  AuthBloc(
    this.authService,
    this.loginBaseUseCases,
    this.registerBaseUseCases,
  ) : super(const AuthState()) {
    on<AuthEvent>(_onEvent);
  }

  FutureOr<void> _onEvent(AuthEvent event, Emitter<AuthState> emit) async {
    return switch (event) {
      final LoginEvent e => _loginHandler(e, emit),
      final RegisterEvent e => _registerHandler(e, emit),
    };
  }

  // login handler
  Future<void> _loginHandler(LoginEvent e, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await loginBaseUseCases.call(e.params);

      await result.fold(
        (failure) async {
          emit(
            state.copyWith(
              status: AuthStatus.failure,
              message: failure.message,
              errors: failure.fieldErrors ?? {},
            ),
          );
        },
        (data) async {
          final token = data.accessToken;
          if (token != null && token.isNotEmpty) {
            emit(
              state.copyWith(
                status: AuthStatus.authenticated,
                message: "Login successful",
              ),
            );
            await authService.login();
          } else {
            emit(
              state.copyWith(
                status: AuthStatus.failure,
                message: 'Login failed: token missing',
              ),
            );
          }
        },
      );
    } on NetworkException catch (e) {
      emit(state.copyWith(status: AuthStatus.error, message: e.message));
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.error, message: e.toString()));
    }
  }

  // register handler
  Future<void> _registerHandler(RegisterEvent e, Emitter<AuthState> emit) async {
    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final result = await registerBaseUseCases.call(e.params);

      await result.fold(
        (failure) async {
          emit(
            state.copyWith(
              status: AuthStatus.failure,
              message: failure.message,
              errors: failure.fieldErrors ?? {},
            ),
          );
        },
        (data) async {
          emit(
            state.copyWith(
              status: AuthStatus.registered,
              message: "Registration successful! Please login.",
            ),
          );
        },
      );
    } on NetworkException catch (e) {
      emit(state.copyWith(status: AuthStatus.error, message: e.message));
    } catch (e) {
      emit(state.copyWith(status: AuthStatus.error, message: e.toString()));
    }
  }
}
