// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qr_code_list_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QRCodeListRequest _$QRCodeListRequestFromJson(Map<String, dynamic> json) =>
    QRCodeListRequest(
      qrCodeStrings: (json['qrCodeStrings'] as List<dynamic>)
          .map((e) => QRCodeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$QRCodeListRequestToJson(QRCodeListRequest instance) =>
    <String, dynamic>{'qrCodeStrings': instance.qrCodeStrings};
