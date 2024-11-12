import 'package:internet_apps/core/domain/network/services/api_service.dart';
import '../../../../../core/domain/api/api_config.dart';
import '../../models/api_response.dart';

abstract class AuthRemoteSource{

  Future<ApiResponse>login({
    required String email,
    required String password,
});

  Future<ApiResponse>signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber
  });
}

class AuthRemoteSourceImpl extends AuthRemoteSource{
  ApiServices apiServices;

  AuthRemoteSourceImpl(this.apiServices);

  @override
  Future<ApiResponse> login({required String email, required String password}) async{
    final response= await apiServices.post(ApiConfig.login,
    body: {
      "email":email,
      "password":password
    });
    return ApiResponse.fomJson(response);
  }

  @override
  Future<ApiResponse> signUp({required String email, required String password, required String firstName, required String lastName, required String phoneNumber})
  async{
    final response= await apiServices.post(ApiConfig.register,
        body: {
          "email":email,
          "password":password,
          "first_name":firstName,
          "last_name":lastName,
          "phone_number":phoneNumber,
          "role_id":1,
        });
    return ApiResponse.fomJson(response);
  }

  }


