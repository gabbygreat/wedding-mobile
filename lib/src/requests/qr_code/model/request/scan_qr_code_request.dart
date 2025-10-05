import 'package:json_annotation/json_annotation.dart';

part 'scan_qr_code_request.g.dart';

@JsonSerializable()
class ScanQRCodeRequest {
  final String qrCodeString;

  ScanQRCodeRequest({required this.qrCodeString});

  factory ScanQRCodeRequest.fromJson(Map<String, dynamic> json) =>
      _$ScanQRCodeRequestFromJson(json);

  Map<String, dynamic> toJson() => _$ScanQRCodeRequestToJson(this);
}
