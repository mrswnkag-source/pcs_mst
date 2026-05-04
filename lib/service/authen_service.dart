import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '/model/user_model.dart';
import '/util/session_manager.dart';

class ApiService {
  static const String baseUrl = 'http://192.168.0.180:8098/mst-authen';
  static const Duration _timeout = Duration(seconds: 15);

  static String? _authToken;
  static UserModel? _currentUser;

  static String? get authToken => _authToken;
  static UserModel? get currentUser => _currentUser;

  static Future<LoginResult> login(String userName, String password) async {
    final uri = Uri.parse('$baseUrl/v1/authen/login');
    final requestBody = LoginModel(userName: userName, password: password).toJson();

    // DEBUG — ดู request/response จริง
    debugPrint('━━━━━━ LOGIN REQUEST ━━━━━━');
    debugPrint('URL : $uri');
    debugPrint('BODY: ${jsonEncode(requestBody)}');

    try {
      final response = await http.post(
        uri,
        headers: {
          HttpHeaders.contentTypeHeader: 'application/json;charset=UTF-8',
          HttpHeaders.acceptHeader: 'application/json',
        },
        body: jsonEncode(requestBody),
      ).timeout(_timeout);

      debugPrint('━━━━━━ LOGIN RESPONSE ━━━━━━');
      debugPrint('STATUS: ${response.statusCode}');
      debugPrint('BODY  : ${utf8.decode(response.bodyBytes)}');

      return _handleLoginResponse(response);
    } on SocketException {
      return LoginResult.error('Cannot connect to server.\nPlease check your network connection.');
    } on HttpException {
      return LoginResult.error('HTTP error occurred. Please try again.');
    } on FormatException {
      return LoginResult.error('Invalid response from server.');
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        return LoginResult.error('Connection timed out.\nServer may be unavailable.');
      }
      return LoginResult.error('Unexpected error: ${e.toString()}');
    }
  }

  static LoginResult _handleLoginResponse(http.Response response) {
    final body = utf8.decode(response.bodyBytes);
    Map<String, dynamic> json;

    try {
      json = jsonDecode(body) as Map<String, dynamic>;
    } catch (_) {
      return LoginResult.error('Server returned invalid response (${response.statusCode}).');
    }

    if (response.statusCode == 200) {
      final apiResponse = ApiResponse.fromJson(json);

      // if (!apiResponse.success) {
      //   return LoginResult.error(apiResponse.message ?? 'Login failed. Please try again.');
      // }

      UserModel? user;
      if (apiResponse.data != null && apiResponse.data is Map) {
        try {
          user = UserModel.fromJson(apiResponse.data as Map<String, dynamic>);
        } catch (_) {
          user = _tryParseUserFromJson(json);
        }
      } else {
        user = _tryParseUserFromJson(json);
      }

      _authToken = user?.token ?? _extractToken(json);
      _currentUser = user;

      return LoginResult.success(user);
    }

    if (response.statusCode == 401) {
      return LoginResult.error('Invalid username or password.');
    }

    if (response.statusCode == 403) {
      return LoginResult.error('Your account is not authorized.\nPlease contact administrator.');
    }

    final errMsg = _extractMessage(json);
    return LoginResult.error(errMsg ?? 'Server error (${response.statusCode}). Please try again.');
  }

  static UserModel? _tryParseUserFromJson(Map<String, dynamic> json) {
    try {
      if (json.containsKey('userName') || json.containsKey('user_name')) {
        return UserModel.fromJson(json);
      }
      for (final key in ['user', 'userInfo', 'account', 'result']) {
        if (json[key] is Map) {
          return UserModel.fromJson(json[key] as Map<String, dynamic>);
        }
      }
    } catch (_) {}
    return null;
  }

  static String? _extractToken(Map<String, dynamic> json) {
    return json['token']?.toString() ??
        json['accessToken']?.toString() ??
        json['access_token']?.toString();
  }

  static String? _extractMessage(Map<String, dynamic> json) {
    return json['message']?.toString() ??
        json['error']?.toString() ??
        json['errorMessage']?.toString();
  }

  static Future<bool> logout() async {
    if (_authToken == null) {
      SessionManager.stopSession();
      _clearSession();
      return true;
    }
    try {
      final uri = Uri.parse('$baseUrl/v1/authen/logout');
      await http.get(
        uri,
        headers: {
          HttpHeaders.authorizationHeader: 'Bearer $_authToken',
          HttpHeaders.acceptHeader: 'application/json',
        },
      ).timeout(_timeout);
    } catch (_) {}

    _clearSession();
    return true;
  }

  static void _clearSession() {
    _authToken = null;
    _currentUser = null;
  }
}

class LoginResult {
  final bool isSuccess;
  final UserModel? user;
  final String? errorMessage;

  LoginResult._({required this.isSuccess, this.user, this.errorMessage});

  factory LoginResult.success(UserModel? user) =>
      LoginResult._(isSuccess: true, user: user);

  factory LoginResult.error(String message) =>
      LoginResult._(isSuccess: false, errorMessage: message);
}
