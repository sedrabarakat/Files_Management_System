import 'package:json_annotation/json_annotation.dart';
part 'diffrence_model.g.dart';

@JsonSerializable()
class DifferenceModel{
  final Map headers;
  final List<OriginalUpdated> original;
  final dynamic exception;

  DifferenceModel({
    required this.headers,
    required this.original,
    this.exception,
  });

  factory DifferenceModel.fromJson(Map<String, dynamic> json) => _$DifferenceModelFromJson(json);

  Map<String, dynamic> toJson() => _$DifferenceModelToJson(this);
}


@JsonSerializable()
class OriginalUpdated {
  final String original;
  final String updated;

  OriginalUpdated({
    required this.original,
    required this.updated,
  });

  factory OriginalUpdated.fromJson(Map<String, dynamic> json) => _$OriginalUpdatedFromJson(json);

  Map<String, dynamic> toJson() => _$OriginalUpdatedToJson(this);
}
