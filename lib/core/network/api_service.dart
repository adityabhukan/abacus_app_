import 'dart:async';
import 'dart:convert';

import 'package:abacus_app11/core/constants/api_constant.dart';
import 'package:abacus_app11/core/storage/local_storage.dart';
import 'package:abacus_app11/core/storage/session_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:io';

import '../network/network_error.dart';

class ApiService {
  /// ----------------------------
  /// PUBLIC POST METHOD
  /// ----------------------------
  Future<Map<String, dynamic>> post(
    String url,
    Map<String, dynamic>? body, {
    Map<String, String>? headers,
    bool requiresAuth = false,
  }) async {
    return _sendRequest(
      url: url,
      body: body,
      headers: headers,
      requiresAuth: requiresAuth,
      retry: true,
    );
  }

  /// ----------------------------
/// PUBLIC PUT METHOD
/// ----------------------------
Future<Map<String, dynamic>> put(
  String url,
  Map<String, dynamic>? body, {
  Map<String, String>? headers,
  bool requiresAuth = false,
}) async {
  return _sendPutRequest(
    url: url,
    body: body,
    headers: headers,
    requiresAuth: requiresAuth,
    retry: true,
  );
}

/// ----------------------------
/// PUBLIC PATCH METHOD
/// ----------------------------
Future<Map<String, dynamic>> patch(
  String url,
  Map<String, dynamic>? body, {
  Map<String, String>? headers,
  bool requiresAuth = false,
}) async {
  return _sendPatchRequest(
    url: url,
    body: body,
    headers: headers,
    requiresAuth: requiresAuth,
    retry: true,
  );
}

  /// ----------------------------
/// PUBLIC GET METHOD
/// ----------------------------
Future<Map<String, dynamic>> get(
  String url, {
  Map<String, String>? headers,
  bool requiresAuth = false,
}) async {
  return _sendGetRequest(
    url: url,
    headers: headers,
    requiresAuth: requiresAuth,
    retry: true,
  );
}

  /// ----------------------------
  /// GUEST LOGIN
  /// No Body
  /// ----------------------------
  Future<Map<String, dynamic>> guestLogin() async {
    try {
      final response = await http.post(
        Uri.parse(ApiConstants.guest),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      );

      _printLog(
  method: "POST",
  url: ApiConstants.guest,
  request: "No Body",
  response: response,
);

      final data = jsonDecode(response.body);

      return data;
    } on TimeoutException {
  return {
    "success": false,
    "message": NetworkError.connectionTimeout,
  };
} on SocketException {
  return {
    "success": false,
    "message": NetworkError.noInternet,
  };
} catch (_) {
  return {
    "success": false,
    "message": NetworkError.somethingWentWrong,
  };
}
  }

  /// ----------------------------
  /// INTERNAL REQUEST
  /// ----------------------------
  Future<Map<String, dynamic>> _sendRequest({
    required String url,
    Map<String, dynamic>? body,
    Map<String, String>? headers,
    required bool requiresAuth,
    required bool retry,
  }) async {
    try {
      final requestHeaders = await _buildHeaders(
        headers,
        requiresAuth,
      );

      final response = await http
          .post(
            Uri.parse(url),
            headers: requestHeaders,
            body: jsonEncode(body ?? {}),
          )
          .timeout(const Duration(seconds: 30));

      _printLog(
  method: "POST",
  url: url,
  request: jsonEncode(body ?? {}),
  response: response,
);

      if (response.body.isEmpty) {
        return {
          "success": false,
          "message": "Empty response",
        };
      }

      final data = jsonDecode(response.body);

      /// ----------------------------
      /// TOKEN EXPIRED
      /// ----------------------------
      if (response.statusCode == 401 &&
          retry &&
          requiresAuth) {
        final refreshed = await _refreshToken();

        if (refreshed) {
          return _sendRequest(
            url: url,
            body: body,
            headers: headers,
            requiresAuth: true,
            retry: false,
          );
        } else {
          await LocalStorage.clear();

          SessionManager.accessToken = "";
          SessionManager.refreshToken = "";
          SessionManager.role = "";
          SessionManager.email = "";
          SessionManager.userId = "";
          SessionManager.institutionId = "";

          return {
            "success": false,
            "message": "Session Expired",
          };
        }
      }

      return data;
    } on TimeoutException {
  return {
    "success": false,
    "message": NetworkError.connectionTimeout,
  };
} catch (e) {
  return {
    "success": false,
    "message": NetworkError.fromException(e),
  };
}
  }

  /// ----------------------------
/// INTERNAL PUT REQUEST
/// ----------------------------
Future<Map<String, dynamic>> _sendPutRequest({
  required String url,
  Map<String, dynamic>? body,
  Map<String, String>? headers,
  required bool requiresAuth,
  required bool retry,
}) async {
  try {
    final requestHeaders = await _buildHeaders(
      headers,
      requiresAuth,
    );

    final response = await http
        .put(
          Uri.parse(url),
          headers: requestHeaders,
          body: jsonEncode(body ?? {}),
        )
        .timeout(const Duration(seconds: 30));

    _printLog(
      method: "PUT",
      url: url,
      request: jsonEncode(body ?? {}),
      response: response,
    );

    if (response.body.isEmpty) {
      return {
        "success": false,
        "message": "Empty response",
      };
    }

    final data = jsonDecode(response.body);

    if (response.statusCode == 401 &&
        retry &&
        requiresAuth) {
      final refreshed = await _refreshToken();

      if (refreshed) {
        return _sendPutRequest(
          url: url,
          body: body,
          headers: headers,
          requiresAuth: true,
          retry: false,
        );
      }

      await LocalStorage.clear();

      SessionManager.accessToken = "";
      SessionManager.refreshToken = "";
      SessionManager.role = "";
      SessionManager.email = "";
      SessionManager.userId = "";
      SessionManager.institutionId = "";

      return {
        "success": false,
        "message": "Session Expired",
      };
    }

    return data;
  } on TimeoutException {
  return {
    "success": false,
    "message": NetworkError.connectionTimeout,
  };
}catch (e) {
  return {
    "success": false,
    "message": NetworkError.fromException(e),
  };
}
}

/// ----------------------------
/// INTERNAL PATCH REQUEST
/// ----------------------------
Future<Map<String, dynamic>> _sendPatchRequest({
  required String url,
  Map<String, dynamic>? body,
  Map<String, String>? headers,
  required bool requiresAuth,
  required bool retry,
}) async {
  try {
    final requestHeaders = await _buildHeaders(
      headers,
      requiresAuth,
    );

    final response = await http
        .patch(
          Uri.parse(url),
          headers: requestHeaders,
          body: jsonEncode(body ?? {}),
        )
        .timeout(const Duration(seconds: 30));

    _printLog(
      method: "PATCH",
      url: url,
      request: jsonEncode(body ?? {}),
      response: response,
    );

    if (response.body.isEmpty) {
      return {
        "success": false,
        "message": "Empty response",
      };
    }

    final data = jsonDecode(response.body);

    if (response.statusCode == 401 &&
        retry &&
        requiresAuth) {
      final refreshed = await _refreshToken();

      if (refreshed) {
        return _sendPatchRequest(
          url: url,
          body: body,
          headers: headers,
          requiresAuth: true,
          retry: false,
        );
      }

      await LocalStorage.clear();

      SessionManager.accessToken = "";
      SessionManager.refreshToken = "";
      SessionManager.role = "";
      SessionManager.email = "";
      SessionManager.userId = "";
      SessionManager.institutionId = "";

      return {
        "success": false,
        "message": "Session Expired",
      };
    }

    return data;
  } on TimeoutException {
  return {
    "success": false,
    "message": NetworkError.connectionTimeout,
  };
} catch (e) {
  return {
    "success": false,
    "message": NetworkError.fromException(e),
  };
}
}

  /// ----------------------------
/// INTERNAL GET REQUEST
/// ----------------------------
Future<Map<String, dynamic>> _sendGetRequest({
  required String url,
  Map<String, String>? headers,
  required bool requiresAuth,
  required bool retry,
}) async {
  try {
    final requestHeaders = await _buildHeaders(
      headers,
      requiresAuth,
    );

    final response = await http
        .get(
          Uri.parse(url),
          headers: requestHeaders,
        )
        .timeout(const Duration(seconds: 30));

    _printLog(
      method: "GET",
      url: url,
      request: "No Body",
      response: response,
    );

    if (response.body.isEmpty) {
      return {
        "success": false,
        "message": "Empty response",
      };
    }

    final data = jsonDecode(response.body);

    if (response.statusCode == 401 &&
        retry &&
        requiresAuth) {
      final refreshed = await _refreshToken();

      if (refreshed) {
        return _sendGetRequest(
          url: url,
          headers: headers,
          requiresAuth: true,
          retry: false,
        );
      }

      await LocalStorage.clear();

      SessionManager.accessToken = "";
      SessionManager.refreshToken = "";
      SessionManager.role = "";
      SessionManager.email = "";
      SessionManager.userId = "";
      SessionManager.institutionId = "";

      return {
        "success": false,
        "message": "Session Expired",
      };
    }

    return data;
  } on TimeoutException {
  return {
    "success": false,
    "message": NetworkError.connectionTimeout,
  };
} catch (e) {
  return {
    "success": false,
    "message": NetworkError.fromException(e),
  };
}
}

  /// ----------------------------
  /// REFRESH TOKEN
  /// ----------------------------
  Future<bool> _refreshToken() async {
    try {
      final refreshToken =
          await LocalStorage.getRefreshToken();

      if (refreshToken == null ||
          refreshToken.isEmpty) {
        return false;
      }

      final response = await http.post(
        Uri.parse(ApiConstants.refresh),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({
          "refreshToken": refreshToken,
        }),
      );

      _printLog(
  method: "POST",
  url: ApiConstants.refresh,
  request: jsonEncode({
    "refreshToken": refreshToken,
  }),
  response: response,
);

      if (response.statusCode != 200) {
        return false;
      }

      final data = jsonDecode(response.body);

      final newAccess =
          data["data"]["accessToken"] ?? "";

      final newRefresh =
          data["data"]["refreshToken"] ?? "";

      SessionManager.accessToken = newAccess;
      SessionManager.refreshToken = newRefresh;

      await LocalStorage.saveToken(newAccess);
      await LocalStorage.saveRefreshToken(
        newRefresh,
      );

      return true;
    } catch (_) {
      return false;
    }
  }

  /// ----------------------------
  /// BUILD HEADERS
  /// ----------------------------
  Future<Map<String, String>> _buildHeaders(
    Map<String, String>? headers,
    bool requiresAuth,
  ) async {
    final map = <String, String>{
      "Content-Type": "application/json",
      "Accept": "application/json",
    };

    map.addAll(headers ?? {});

    if (requiresAuth) {
      String token = SessionManager.accessToken;

      if (token.isEmpty) {
        token = await LocalStorage.getToken() ?? "";
      }

      if (token.isNotEmpty) {
        map["Authorization"] = "Bearer $token";
      }
    }

    return map;
  }

  /// ----------------------------
/// LOGGER
/// ----------------------------
void _printLog({
  required String method,
  required String url,
  required dynamic request,
  required http.Response response,
}) {
  if (!kDebugMode) return;

  print("====================================");
  print("$method API");
  print("URL : $url");
  print("REQUEST : $request");
  print("STATUS : ${response.statusCode}");
  print("RESPONSE : ${response.body}");
  print("====================================");
}
}