import 'dart:io';
import 'package:dio/dio.dart';

class AppException implements Exception {
  final String? message;
  final String? prefix;

  AppException([this.message, this.prefix]);

  @override
  String toString() {
    return "$prefix${message != null ? ": $message" : ""}";
  }
}


class FetchDataException extends AppException {
  FetchDataException([String? message]) : super(message, "Error During Communication");
}

class BadRequestException extends AppException {
  BadRequestException([String? message]) : super(message, "Bad Request");
}

class UnauthorisedException extends AppException {
  UnauthorisedException([String? message]) : super(message, "Unauthorised");
}

class InvalidInputException extends AppException {
  InvalidInputException([String? message]) : super(message, "Invalid Input");
}


class DioExceptions {
  static Exception handle(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return FetchDataException("Connection timeout");

      case DioExceptionType.sendTimeout:
        return FetchDataException("Send timeout");

      case DioExceptionType.receiveTimeout:
        return FetchDataException("Receive timeout");

      case DioExceptionType.transformTimeout:
        return FetchDataException("Transform timeout");

      case DioExceptionType.connectionError:
        return FetchDataException("No internet connection");

      case DioExceptionType.badCertificate:
        return FetchDataException("Bad SSL certificate");

      case DioExceptionType.cancel:
        return FetchDataException("Request cancelled");

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response);

      case DioExceptionType.unknown:
        if (error.error is SocketException) {
          return FetchDataException("No internet connection");
        }
        return FetchDataException(
          error.message ?? "Something went wrong",
        );

      default:
        return FetchDataException(
          error.message ?? "Something went wrong",
        );
    }
  }


  static Exception _handleStatusCode(Response? response) {
    final message = _message(response);

    switch (response?.statusCode) {
      case 400:return BadRequestException(message);

      case 401:return UnauthorisedException(message);

      case 403:return UnauthorisedException(message);

      case 404:return BadRequestException(message);

      case 409:return BadRequestException(message);

      case 422:return InvalidInputException(message);

      case 500:
      case 501:
      case 502:
      case 503:
      case 504:return FetchDataException("Internal server error");

      default:
        return FetchDataException(
          message.isNotEmpty ? message : "Something went wrong",
        );
    }
  }


  static String _message(Response? response) {
    final data = response?.data;

    if (data is Map<String, dynamic>) {
      if (data["message"] != null) {
        return data["message"].toString();
      }

      if (data["error"] != null) {
        return data["error"].toString();
      }
    }

    return response?.statusMessage ?? "Something went wrong";
  }
}