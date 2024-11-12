
import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable()
class UserModel {
  final int id;
  @JsonKey(name: "created_at")
  final String createdAt;
  @JsonKey(name: "updated_at")
  final String updatedAt;
  @JsonKey(name: "role_id")
  final int roleId;
  @JsonKey(name: "first_name")
  final String firstName;
  @JsonKey(name: "last_name")
  final String lastName;
  final String email;
  @JsonKey(name: "phone_number")
  final String phoneNumber;

  UserModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.roleId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
  });

  factory UserModel.fromJson(Map<String,dynamic>json)=>_$UserModelFromJson(json);

  Map<String,dynamic>toJson()=>_$UserModelToJson(this);
}