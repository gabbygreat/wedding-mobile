enum DialogErrorType {
  noInternet,
  cancelledError,
  info,
  auth,
  error;
}

class ErrorModel {
  ErrorModel({
    required this.type,
    required this.message,
    this.statusCode,
    this.data,
  });
  String message;
  int? statusCode;
  dynamic data;
  DialogErrorType type;
}
