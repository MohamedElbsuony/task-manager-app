// import 'dart:async';
// import 'dart:developer';

// import 'package:dio/dio.dart';
// import 'package:go_router/go_router.dart';
// import 'package:task_manager/core/network/constants_network.dart';
// import 'package:task_manager/core/network/token_response.dart';
// import 'package:task_manager/core/routing/app_router.dart';
// import 'package:task_manager/core/routing/route_paths.dart';
// import 'package:task_manager/core/storage/storage_keys.dart';
// import 'package:task_manager/core/storage/storage_service.dart';
// import 'package:task_manager/features/auth/presentation/blocs/auth/auth_bloc.dart';

// /// Dio interceptor responsible for:
// /// 1. Attaching the access token to every outgoing request
// /// 2. Handling token expiration (401 / 419)
// /// 3. Refreshing the token automatically
// /// 4. Queueing failed requests while refresh is in progress
// class AuthInterceptor extends Interceptor {
//   final Dio dio;

//   /// AuthBloc is used to trigger logout when refresh token fails
//   final AuthBloc authBloc;

//   AuthInterceptor({required this.dio, required this.authBloc});

//   /// Current access token in memory
//   // String? _accessToken;

//   // /// Current refresh token in memory
//   // String? _refreshToken;

//   // /// Flag to ensure initialization happens only once
//   // bool _isInitialized = false;

//   /// Completer used to queue requests during token refresh
//   Completer<bool>? _refreshCompleter;

//   /// Completer used to prevent multiple simultaneous logout actions
//   Completer<void>? _logoutCompleter;

//   static const tag = "🔥 AUTH_INTERCEPTOR";
//   void _log(String msg) => log(msg, name: tag);

//   /// ------------------------------------------------------------
//   /// LAZY INIT & SYNC
//   /// Ensures tokens are loaded from secure storage if not initialized
//   /// ------------------------------------------------------------
//   // Future<void> _ensureInitialized() async {
//   //   if (!_isInitialized || _accessToken == null) {
//   //     _log("Initializing tokens from storage...");

//   //     _accessToken = await StorageService.secure.getString(
//   //       StorageKeys.accessToken,
//   //     );
//   //     _refreshToken = await StorageService.secure.getString(
//   //       StorageKeys.refreshToken,
//   //     );

//   //     _log("AccessToken: $_accessToken");
//   //     _log("RefreshToken: $_refreshToken");

//   //     _isInitialized = true;
//   //   }
//   // }

//   /// ------------------------------------------------------------
//   /// onRequest
//   /// Attaches access token to headers and waits for refresh if ongoing
//   /// ------------------------------------------------------------
//   @override
//   void onRequest(
//     RequestOptions options,
//     RequestInterceptorHandler handler,
//   ) async {
//     _log("➡️ Request: ${options.method} ${options.path}");

//     // await _ensureInitialized();

//     final path = options.path.toLowerCase();

//     final isAuthFree =
//         path.contains('/login') ||
//         path.contains('/refresh') ||
//         path.contains('/logout');

//     if (!isAuthFree) {
//       final token = await StorageService.secure.getString(
//         StorageKeys.accessToken,
//       );

//       if (token != null && token.isNotEmpty) {
//         _log("🔑 Attaching access token");
//         options.headers['Authorization'] = 'Bearer $token';
//       } else {
//         _log("⚠️ No access token found");
//       }
//     } else {
//       _log("🚫 Skipping auth header for: ${options.path}");
//     }

//     handler.next(options);
//   }

//   /// ------------------------------------------------------------
//   /// onError
//   /// Handles 401/419 errors, retries requests after refresh
//   /// ------------------------------------------------------------
//   @override
//   void onError(DioException err, ErrorInterceptorHandler handler) async {
//     _log("❌ Error: ${err.requestOptions.path}");
//     _log("StatusCode: ${err.response?.statusCode}");

//     // await _ensureInitialized();

//     final statusCode = err.response?.statusCode;
//     final requestOptions = err.requestOptions;
//     final responseData = err.response?.data;

//     final String? serverError = responseData is Map
//         ? responseData['error']
//         : null;

//     // Skip handling if request is auth endpoint or already retried
//     if (_isAuthEndpoint(requestOptions.path) ||
//         requestOptions.extra['retried'] == true) {
//       _log("⛔ Skipping interceptor (auth endpoint or already retried)");
//       return handler.next(err);
//     }

//     // Handle token expiration
//     if (statusCode == 401 ||
//         statusCode == 419 ||
//         serverError == 'TOKEN_EXPIRED') {
//       _log("🔁 Token expired → attempting refresh");

//       try {
//         final success = await _handleRefresh();

//         if (success) {
//           // Retry original request after successful refresh
//           _log("✅ Refresh success → retrying request");
//           final response = await _retry(requestOptions);
//           return handler.resolve(response);
//         } else {
//           // Force logout if refresh failed
//           _log("❌ Refresh failed → forcing logout");
//           await _forceLogout();
//           // ✅ Reject with a session-expired marker so the Bloc
//           // can silently ignore it (no UI error shown).
//           return handler.reject(
//             DioException(
//               requestOptions: requestOptions,
//               type: DioExceptionType.cancel,
//               error: 'SESSION_EXPIRED_HANDLED',
//             ),
//           );
//         }
//       } catch (e) {
//         _log("💥 Refresh exception: $e");
//         await _forceLogout();
//         return handler.reject(
//           DioException(
//             requestOptions: requestOptions,
//             type: DioExceptionType.cancel,
//             error: 'SESSION_EXPIRED_HANDLED',
//           ),
//         );
//       }
//     }

//     // Pass other errors downstream
//     handler.next(err);
//   }

//   /// ------------------------------------------------------------
//   /// REFRESH LOGIC (Queue Safe)
//   /// Ensures only one refresh request is active at a time
//   /// ------------------------------------------------------------
//   Future<bool> _handleRefresh() async {
//     if (_refreshCompleter != null) {
//       _log("⏳ Already refreshing → waiting...");
//       return _refreshCompleter!.future;
//     }

//     _log("🚀 Starting refresh process");
//     _refreshCompleter = Completer<bool>();

//     try {
//       final success = await _refreshTokenRequest();
//       _refreshCompleter!.complete(success);
//       return success;
//     } catch (e) {
//       _log("💥 Error in handleRefresh: $e");
//       _refreshCompleter!.completeError(e);
//       rethrow;
//     } finally {
//       _refreshCompleter = null;
//     }
//   }

//   /// Sends the refresh token request to the server
//   Future<bool> _refreshTokenRequest() async {
//     final refreshToken = await StorageService.secure.getString(
//       StorageKeys.refreshToken,
//     );

//     if (refreshToken == null || refreshToken.isEmpty) {
//       _log("⚠️ No refresh token → cannot refresh");
//       return false;
//     }

//     try {
//       _log("📡 Sending refresh request...");

//       final refreshDio = Dio(
//         BaseOptions(
//           baseUrl: dio.options.baseUrl,
//           connectTimeout: const Duration(seconds: 15),
//           receiveTimeout: const Duration(seconds: 15),
//         ),
//       );

//       final response = await refreshDio.post(
//         ConstantsNetwork.refreshToken,
//         options: Options(
//           headers: {
//             'Authorization': 'Bearer $refreshToken',
//             'Accept': 'application/json',
//           },
//         ),
//       );

//       _log("📥 Refresh response: ${response.statusCode}");

//       if (response.statusCode == 200 && response.data != null) {
//         final tokenResponse = TokenResponse.fromJson(response.data);

//         final newAccessToken = tokenResponse.accessToken;
//         final newRefreshToken = tokenResponse.refreshToken;

//         // Save to storage ONLY (no memory state)
//         await Future.wait([
//           StorageService.secure.saveString(
//             StorageKeys.accessToken,
//             newAccessToken,
//           ),
//           StorageService.secure.saveString(
//             StorageKeys.refreshToken,
//             newRefreshToken,
//           ),
//         ]);

//         _log("🔄 Tokens refreshed successfully");

//         return true;
//       }

//       _log("❌ Refresh failed with status: ${response.statusCode}");
//       return false;
//     } catch (e) {
//       _log("💥 Refresh request failed: $e");
//       return false;
//     }
//   }

//   /// ------------------------------------------------------------
//   /// RETRY & LOGOUT
//   /// Retry the original request and handle logout safely
//   /// ------------------------------------------------------------
//   Future<Response> _retry(RequestOptions requestOptions) async {
//     _log("🔁 Retrying request: ${requestOptions.path}");

//     // _accessToken = await StorageService.secure.getString(
//     //   StorageKeys.accessToken,
//     // );

//     requestOptions.extra['retried'] = true;

//     final options = Options(
//       method: requestOptions.method,
//       headers: {
//         ...requestOptions.headers,
//         // 'Authorization': 'Bearer $_accessToken',
//       },
//       extra: requestOptions.extra,
//     );

//     return dio.request(
//       requestOptions.path,
//       data: requestOptions.data,
//       queryParameters: requestOptions.queryParameters,
//       options: options,
//     );
//   }

//   /// Force logout: clear tokens and trigger logout event
//   Future<void> _forceLogout() async {
//     if (_logoutCompleter != null) {
//       _log("⏳ Logout already in progress...");
//       return _logoutCompleter!.future;
//     }

//     _log("🚪 Forcing logout...");

//     _logoutCompleter = Completer<void>();

//     try {
//       // ✅ Navigate to auth FIRST — before any await — so the widget tree
//       // is replaced immediately. This ensures BlocConsumers are unmounted
//       // before handler.reject() propagates, preventing dead-context crashes.
//       final navContext = navigatorKey.currentContext;
//       if (navContext != null && navContext.mounted) {
//         GoRouter.of(navContext).go(RoutePaths.auth);
//         _log("🏠 Navigated to auth screen");
//       }

//       // Remove tokens from storage
//       await Future.wait([
//         StorageService.secure.remove(StorageKeys.accessToken),
//         StorageService.secure.remove(StorageKeys.refreshToken),
//       ]);
//       _log("🧹 Tokens cleared");

//       // Dispatch logout event (triggers server-side logout if possible)
//       // authBloc.add(LogoutEvent());
//       _log("📢 Logout event sent");

//       _logoutCompleter!.complete();
//     } catch (e) {
//       _log("💥 Logout error: $e");
//       _logoutCompleter!.completeError(e);
//     } finally {
//       _logoutCompleter = null;
//     }
//   }

//   /// Helper to identify authentication-related endpoints
//   bool _isAuthEndpoint(String path) {
//     final lowerPath = path.toLowerCase();
//     return lowerPath.contains('login') ||
//         lowerPath.contains('refresh') ||
//         lowerPath.contains('logout');
//   }
// }
