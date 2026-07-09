import 'dart:io';

class NetworkError {
  static const String noInternet =
      "No internet connection. Please check your network and try again.";

  static const String connectionTimeout =
      "Connection timed out. Please try again.";

  static const String serverError =
      "Server is currently unavailable. Please try again later.";

  static const String requestCancelled =
      "Request was cancelled.";

  static const String sessionExpired =
      "Your session has expired. Please login again.";

  static const String somethingWentWrong =
      "Something went wrong. Please try again.";

  static String fromException(Object error) {
    if (error is SocketException) {
      return noInternet;
    }

    if (error is HttpException) {
      return serverError;
    }

    return somethingWentWrong;
  }
}