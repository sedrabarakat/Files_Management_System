import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/network/services/api_service.dart';
import '../../../../../core/domain/api/api_config.dart';

abstract class AuthRemoteSource{

  Future<BaseModel>login({
    required String email,
    required String password,
});

  Future<BaseModel>signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber
  });
  Future<BaseModel>logout();

  Future<BaseModel>setFcmToken({required String fcmToken});
}

class AuthRemoteSourceImpl extends AuthRemoteSource{
  ApiServices apiServices;

  AuthRemoteSourceImpl(this.apiServices);

  @override
  Future<BaseModel> login({required String email, required String password}) async{
    final response= await apiServices.post(ApiConfig.login,
    body: {
      "email":email,
      "password":password
    });
    return BaseModel(data: response['data'],result: response['success'],
    msg: response['message']);
  }

  @override
  Future<BaseModel> signUp({required String email, required String password, required String firstName, required String lastName, required String phoneNumber})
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
    return BaseModel(data: response['data'],result: response['success'],
        msg: response['message']);
  }

  @override
  Future<BaseModel> logout() async{
    final response= await apiServices.post(ApiConfig.logout);
    return BaseModel(data: response['data'],result: response['success'],
        msg: response['message']);
  }

  @override
  Future<BaseModel> setFcmToken({required String fcmToken})async{
   final response=await apiServices.post(ApiConfig.setFcm,
     body: {
     "fcm":fcmToken
     }
   );
   return BaseModel(data: null, msg: response['message']);
  }

  }


