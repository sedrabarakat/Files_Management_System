// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diffrence_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DifferenceModel _$DifferenceModelFromJson(Map<String, dynamic> json) =>
    DifferenceModel(
      headers: json['headers'] as Map<String, dynamic>,
      original: (json['original'] as List<dynamic>)
          .map((e) => OriginalUpdated.fromJson(e as Map<String, dynamic>))
          .toList(),
      exception: json['exception'],
    );

Map<String, dynamic> _$DifferenceModelToJson(DifferenceModel instance) =>
    <String, dynamic>{
      'headers': instance.headers,
      'original': instance.original,
      'exception': instance.exception,
    };

OriginalUpdated _$OriginalUpdatedFromJson(Map<String, dynamic> json) =>
    OriginalUpdated(
      original: json['original'] as String,
      updated: json['updated'] as String,
    );

Map<String, dynamic> _$OriginalUpdatedToJson(OriginalUpdated instance) =>
    <String, dynamic>{
      'original': instance.original,
      'updated': instance.updated,
    };
