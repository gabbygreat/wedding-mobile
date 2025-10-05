import 'package:json_annotation/json_annotation.dart';

part 'qr_code_data_response.g.dart';

@JsonSerializable()
class QRCodeDataResponse {
  final String id;

  final String phoneNumber;

  final String name;

  final String qrString;

  final bool isUsed;

  final DateTime createdAt;

  final DateTime updatedAt;

  QRCodeDataResponse({
    required this.id,
    required this.name,
    required this.phoneNumber,
    required this.qrString,
    required this.isUsed,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Deserialize
  factory QRCodeDataResponse.fromJson(Map<String, dynamic> json) =>
      _$QRCodeDataResponseFromJson(json);

  /// Serialize
  Map<String, dynamic> toJson() => _$QRCodeDataResponseToJson(this);
}
