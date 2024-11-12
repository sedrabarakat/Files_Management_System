import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'api_response.g.dart';

@JsonSerializable()
class ApiResponse {
  final bool status;
  final String token;
  final UserModel user;

  ApiResponse({
    required this.status,
    required this.token,
    required this.user,
  });

  factory ApiResponse.fomJson(Map<String,dynamic>json)=>_$ApiResponseFromJson(json);

  Map<String,dynamic>toJson()=>_$ApiResponseToJson(this);


}