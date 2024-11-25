import 'package:internet_apps/core/utils/date_helper.dart';
import 'package:json_annotation/json_annotation.dart';
part 'file_model.g.dart';

@JsonSerializable()
class FileModel{
  int? id;
  String? name;
  int? version;
  @JsonKey(name: "group_id")
  int? groupId;
  String? status;
  String? path;
  String? url;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;


  FileModel(this.id, this.name, this.version, this.groupId, this.status,
      this.path, this.url, this.createdAt, this.updatedAt);

  factory FileModel.fromJson(Map<String,dynamic>json)=>_$FileModelFromJson(json);

  Map<String,dynamic>toJson()=>_$FileModelToJson(this);

  get createdAtFormatted{
    return DateHelper.dateFormatYYMMDD(pickedDate: createdAt);
}
  get updatedAtFormatted{
    return DateHelper.dateFormatYYMMDD(pickedDate: updatedAt);
  }
}