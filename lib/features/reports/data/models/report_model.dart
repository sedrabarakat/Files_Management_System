import 'package:json_annotation/json_annotation.dart';

part 'report_model.g.dart';

@JsonSerializable()
class ReportModel {
  @JsonKey(name: 'file_name')
  final String fileName;

  @JsonKey(name: 'file_version')
  final int fileVersion;

  @JsonKey(name: 'user_name')
  final String userName;

  final String action;

  final String details;

  final String timestamp;

  ReportModel({
    required this.fileName,
    required this.fileVersion,
    required this.userName,
    required this.action,
    required this.details,
    required this.timestamp,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) => _$ReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportModelToJson(this);
}
