// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ReportModel _$ReportModelFromJson(Map<String, dynamic> json) => ReportModel(
      fileName: json['file_name'] as String,
      fileVersion: (json['file_version'] as num).toInt(),
      userName: json['user_name'] as String,
      action: json['action'] as String,
      details: json['details'] as String,
      timestamp: json['timestamp'] as String,
    );

Map<String, dynamic> _$ReportModelToJson(ReportModel instance) =>
    <String, dynamic>{
      'file_name': instance.fileName,
      'file_version': instance.fileVersion,
      'user_name': instance.userName,
      'action': instance.action,
      'details': instance.details,
      'timestamp': instance.timestamp,
    };
