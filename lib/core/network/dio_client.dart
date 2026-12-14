import 'package:dio/dio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shop_app/core/network/api_constant.dart';
import 'package:shop_app/core/utils/common/constant.dart';
import 'package:shop_app/core/utils/common/token_storage.dart';
import 'package:shop_app/features/authentication/presentation/screens/login_screen.dart';

/// Shared Dio clients, created once and reused by every data source.
class DioClient {
  DioClient._();

  static const Duration _timeout = Duration(seconds: 20);

  /// Client for the shop backend: base URL, JSON headers and the auth token.
  static final Dio api = _createApi();

  /// Client for external APIs (Google Maps), without base URL or auth header.
  static final Dio external = Dio(
    BaseOptions(
      receiveDataWhenStatusError: true,
      connectTimeout: _timeout,
      receiveTimeout: _timeout,
    ),
  );

  static Dio _createApi() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.baseUrl,
        receiveDataWhenStatusError: true,
        connectTimeout: _timeout,
        receiveTimeout: _timeout,
        headers: {
          'Content-Type': 'application/json',
          'lang': 'en',
        },
      ),
    );
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final isAuthCall = options.path == ApiConstant.signIn ||
              options.path == ApiConstant.signUp;
          // Read the token on every request, it changes after login/logout.
          if (!isAuthCall && token.isNotEmpty) {
            options.headers.putIfAbsent('Authorization', () => token);
          }
          handler.next(options);
        },
        onError: (error, handler) async {
          // A 401 means the stored token is no longer accepted. Drop it and
          // send the user back to login instead of letting every later call
          // fail against a dead session.
          if (error.response?.statusCode == 401) {
            await _signOut();
          }
          handler.next(error);
        },
      ),
    );
    return dio;
  }

  static bool _signingOut = false;

  static Future<void> _signOut() async {
    if (_signingOut) return;
    _signingOut = true;
    try {
      final navigator = navigatorKey.currentState;
      token = '';
      await TokenStorage.delete();
      navigator?.pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => LoginScreen()),
        (route) => false,
      );
    } finally {
      _signingOut = false;
    }
  }
}
