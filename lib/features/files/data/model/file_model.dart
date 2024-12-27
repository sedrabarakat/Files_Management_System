import 'dart:io';

import 'package:internet_apps/core/utils/date_helper.dart';
import 'package:json_annotation/json_annotation.dart';

part 'file_model.g.dart';

@JsonSerializable()
class FileModel {
  int? id;
  String? name;
  int? version;
  @JsonKey(name: "group_id")
  int? groupId;
  @JsonKey(name: "BookedByMe")
  bool? bookedByMe;
  String? status;
  String? path;
  String? url;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "updated_at")
  String? updatedAt;

  FileModel(this.id, this.name, this.version, this.groupId, this.status,
      this.path, this.url, this.createdAt, this.updatedAt, this.bookedByMe);

  factory FileModel.fromJson(Map<String, dynamic> json) =>
      _$FileModelFromJson(json);

  Map<String, dynamic> toJson() => _$FileModelToJson(this);

  get createdAtFormatted {
    return DateHelper.dateFormatYYMMDD(pickedDate: createdAt);
  }

  get updatedAtFormatted {
    return DateHelper.dateFormatYYMMDD(pickedDate: updatedAt);
  }

  static List<FileModel> getFilesList({required List dataList}) {
    List<FileModel> filesList = [];
    for (int i = 0; i < dataList.length; i++) {
      filesList.add(FileModel.fromJson(dataList[i]));
    }
    return filesList;
  }

  static Map<int, String> getFilesIdNameMap({required List<FileModel> files}) {
    Map<int,String>filesMap={};
    for (int i = 0; i < files.length; i++) {
      filesMap[files[i].id!]=files[i].name!;
    }
    return filesMap;
  }
/*  {id:{ver:"name"}},{id:{name:"name"}}
  id:[{ver:"name"},{ver:"name"}]*/

  static  Map<int,List<NameVersionFile>> getFilesIdVersionMap({required List<FileModel> files}) {

    Map<int,List<NameVersionFile>>filesMap={};

    filesMap[files[0].id!]=[];

    for (int i = 0; i < files.length; i++) {
      filesMap[files[0].id!]!.add(NameVersionFile(files[i].version!, files[i].name!));
    }
    return filesMap;
  }

}


class NameVersionFile{
  int version;
  String name;

  NameVersionFile(this.version, this.name);

}
