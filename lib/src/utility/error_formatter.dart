import 'package:dio/dio.dart';
import 'package:wedding/src/requests/api_response/api_response.dart';
import 'package:wedding/src/utility/custom_exception.dart';
import 'package:wedding/src/utility/error_model.dart';

class ApiFormatter {
  static ErrorModel format(
    Object error, {
    StackTrace? trace,
    DialogErrorType? errorType,
  }) {
    if (error is DioException) {
      final statusCode = error.response?.statusCode;
      if (error.response?.data != null && error.response?.data is Map) {
        final err = ApiResponse.fromMessage(error.response?.data);

        return ErrorModel(
          message: err.message,
          type: DialogErrorType.error,
          statusCode: statusCode,
        );
      }
      if (error.type == DioExceptionType.connectionError) {
        return ErrorModel(
          message: 'Check your internet connection',
          type: DialogErrorType.noInternet,
          statusCode: statusCode,
        );
      } else if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        return ErrorModel(
          message: 'Request took too long',
          type: DialogErrorType.error,
          statusCode: statusCode,
        );
      } else if (error.type == DioExceptionType.cancel) {
        return ErrorModel(
          message: 'Request was cancelled',
          type: DialogErrorType.cancelledError,
          statusCode: statusCode,
        );
      } else {
        return ErrorModel(
          message: 'An unexpected error occured',
          type: DialogErrorType.error,
          statusCode: statusCode,
        );
      }
    } else if (error is CustomException) {
      return ErrorModel(
        type: errorType ?? DialogErrorType.error,
        message: error.message,
      );
    }
    return ErrorModel(
      message: 'Something went wrong',
      type: DialogErrorType.error,
    );
  }
}
