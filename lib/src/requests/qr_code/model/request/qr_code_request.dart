import 'package:json_annotation/json_annotation.dart';

part 'qr_code_request.g.dart';

@JsonSerializable()
class QRCodeRequest {
  final String phone;
  final String name;

  QRCodeRequest({required this.phone, required this.name});

  factory QRCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$QRCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$QRCodeRequestToJson(this);

  @override
  String toString() {
    return {"qrCodeString": phone, "name": name}.toString();
  }
}
