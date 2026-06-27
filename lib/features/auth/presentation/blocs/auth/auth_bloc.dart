import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:task_manager/core/errors/custom_error.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/features/auth/domain/inputs/login_inputs.dart';
import 'package:task_manager/features/auth/domain/use_cases/auth_base_use_cases.dart';
import 'package:task_manager/features/auth/presentation/blocs/auth/auth_state.dart';

part 'auth_event.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthService authService;

  final LoginBaseUseCases loginBaseUseCases;
  // final LogoutBaseUseCases logoutBaseUseCases;

  AuthBloc(
    this.authService,

    this.loginBaseUseCases,
    // this.logoutBaseUseCases,
  ) : super(const AuthState()) {
    on<AuthEvent>(_onEvent);
  }

  FutureOr<void> _onEvent(AuthEvent event, Emitter<AuthState> emit) async {
    return switch (event) {
      // final CheckAuthEvent e => _checkAuthHandler(e, emit),
      final LoginEvent e => _loginHandler(e, emit),
      // final LogoutEvent e => _logoutHandler(e, emit),
    };
  }

  // check auth handler
  // Future<void> _checkAuthHandler(
  //   CheckAuthEvent e,
  //   Emitter<AuthState> emit,
  // ) async {
  //   final String? token = await StorageService.secure.getString(
  //     StorageKeys.accessToken,
  //   );
  //   if (token != null && token.isNotEmpty) {
  //     emit(state.copyWith(status: AuthStatus.authenticated));
  //   } else {
  //     emit(state.copyWith(status: AuthStatus.unauthenticated));
  //   }
  // }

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
                // user: data,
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

  // // logout handler
  // FutureOr<void> _logoutHandler(LogoutEvent e, Emitter<AuthState> emit) async {
  //   try {
  //     await logoutBaseUseCases.call(NoParams());
  //   } catch (_) {
  //     // Ignore API errors during logout (like 401) and proceed to local logout
  //   } finally {
  //     emit(state.copyWith(status: AuthStatus.unauthenticated));
  //     await authService.logout();
  //   }
  // }
}
