// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'qr_code_data_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QRCodeDataResponse _$QRCodeDataResponseFromJson(Map<String, dynamic> json) =>
    QRCodeDataResponse(
      id: json['id'] as String,
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      qrString: json['qrString'] as String,
      isUsed: json['isUsed'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$QRCodeDataResponseToJson(QRCodeDataResponse instance) =>
    <String, dynamic>{
      'id': instance.id,
      'phoneNumber': instance.phoneNumber,
      'name': instance.name,
      'qrString': instance.qrString,
      'isUsed': instance.isUsed,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
