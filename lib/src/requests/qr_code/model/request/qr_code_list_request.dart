import 'package:json_annotation/json_annotation.dart';
import 'package:wedding/src/requests/requests.dart';

part 'qr_code_list_request.g.dart';

@JsonSerializable()
class QRCodeListRequest {
  final List<QRCodeRequest> qrCodeStrings;

  QRCodeListRequest({required this.qrCodeStrings});

  factory QRCodeListRequest.fromJson(Map<String, dynamic> json) =>
      _$QRCodeListRequestFromJson(json);

  Map<String, dynamic> toJson() => _$QRCodeListRequestToJson(this);
}
