

import 'package:hive_flutter/adapters.dart';
import 'package:json_annotation/json_annotation.dart';
part 'user_model.g.dart';

@JsonSerializable()
@HiveType(typeId: 1)
class UserModel  extends HiveObject{
  @HiveField(0)
  final int id;
  @JsonKey(name: "created_at") @HiveField(1)
  final String createdAt;
  @JsonKey(name: "updated_at") @HiveField(2)
  final String updatedAt;
  @JsonKey(name: "role_id") @HiveField(3)
  final int roleId;
  @JsonKey(name: "first_name") @HiveField(4)
  final String firstName;
  @JsonKey(name: "last_name") @HiveField(5)
  final String lastName;
  @HiveField(6)
  final String email;
  @JsonKey(name: "phone_number") @HiveField(7)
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