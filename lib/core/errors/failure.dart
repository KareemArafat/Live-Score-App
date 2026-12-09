import 'package:live_score_app/core/localization/translations.dart';
import 'package:dio/dio.dart';

abstract class Failure {
  final String errorMessage;
  const Failure(this.errorMessage);
}

class ServerFailure extends Failure {
  const ServerFailure(super.errorMessage);

  factory ServerFailure.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure(t.connectionTimeout);
      case DioExceptionType.sendTimeout:
        return ServerFailure(t.sendTimeout);
      case DioExceptionType.receiveTimeout:
        return ServerFailure(t.receiveTimeout);
      case DioExceptionType.badCertificate:
        return ServerFailure(t.badCertificate);
      case DioExceptionType.cancel:
        return ServerFailure(t.requestCancelled);
      case DioExceptionType.connectionError:
        return ServerFailure(t.noInternet);
      case DioExceptionType.unknown:
        return ServerFailure(t.unexpectedError);
      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          e.response?.statusCode ?? 500,
          e.response?.data,
        );
    }
  }

  factory ServerFailure.fromResponse(int statusCode, dynamic response) {
    switch (statusCode) {
      case 400:
      case 401:
      case 403:
        if (response is Map<String, dynamic>) {
          return ServerFailure(response['error']['message']);
        }
        return ServerFailure(t.unauthorized);
      case 404:
        return ServerFailure(t.notFound);
      case 500:
        return ServerFailure(t.serverError);
      default:
        return ServerFailure(t.genericError);
    }
  }
}
