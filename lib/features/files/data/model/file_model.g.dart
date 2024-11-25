// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileModel _$FileModelFromJson(Map<String, dynamic> json) => FileModel(
      (json['id'] as num?)?.toInt(),
      json['name'] as String?,
      (json['version'] as num?)?.toInt(),
      (json['group_id'] as num?)?.toInt(),
      json['status'] as String?,
      json['path'] as String?,
      json['url'] as String?,
      json['created_at'] as String?,
      json['updated_at'] as String?,
    );

Map<String, dynamic> _$FileModelToJson(FileModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'version': instance.version,
      'group_id': instance.groupId,
      'status': instance.status,
      'path': instance.path,
      'url': instance.url,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };
