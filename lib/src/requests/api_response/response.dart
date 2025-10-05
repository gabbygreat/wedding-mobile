import 'package:json_annotation/json_annotation.dart';

part 'response.g.dart';

@JsonSerializable(genericArgumentFactories: true)
class ApiResponse<T> {
  final String message;
  final bool error;
  final T? data;

  const ApiResponse({
    required this.message,
    required this.error,
    required this.data,
  });

  factory ApiResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$ApiResponseFromJson(json, fromJsonT);

  factory ApiResponse.fromMessage(Map<String, dynamic> json) => ApiResponse(
    message: json['message'] as String,
    error: json['error'] as bool,
    data: null,
  );

  Map<String, dynamic> toJson(Object? Function(T value) toJsonT) =>
      _$ApiResponseToJson(this, toJsonT);
}
