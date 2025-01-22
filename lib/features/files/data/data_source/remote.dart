import 'package:dio/dio.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import 'package:internet_apps/core/domain/network/services/api_service.dart';



abstract class FilesRemoteSource{
  Future<BaseModel>getGroupFiles({
    required int groupId,
  });
  Future<BaseModel>getFile({
    required int fileId
  });
  Future<BaseModel>saveFile({
    required String name,
    required int groupId,
    required List<int> fileBytes,
    int ? id
  });
  Future<BaseModel>deleteFile({
    required int fileId,
    required int fileVer
  });
  Future<List<int>>downloadFile({
    required int fileId,
    required int fileVer
  });
  Future<BaseModel>searchFile({
    required String value,
  });
  Future<BaseModel>checkInFile({
    required List<Map<String,dynamic>> files,
  });

  Future<BaseModel>getFilesDifference({
    required int fileId,
    required int fileVer1,
    required int fileVer2,
  });
}

class FilesRemoteSourceImpl extends FilesRemoteSource{

  ApiServices apiServices;

  FilesRemoteSourceImpl(this.apiServices);

  @override
  Future<BaseModel>getGroupFiles({
    required int groupId,
})async{
    final response = await apiServices.get(ApiConfig.indexFile,
    queryParams: {
      "group_id":groupId
    }
    );
    return BaseModel(
      data: response['data'],
      msg: response['message'],
      result: response['success']
    );
  }

  @override
  Future<BaseModel>getFile({
    required int fileId
})async{
    final response= await apiServices.get(ApiConfig.indexFile,
    queryParams: {
      'file_id':fileId
    }
    );
    return BaseModel(
        data: response['data'],
        msg: response['message'],
        result: response['success']
    );
  }

  @override
  Future<BaseModel>saveFile({
    required String name,
    required int groupId,
    required List<int> fileBytes,
    int ? id
})async{
    final formData = FormData.fromMap({
      "name": name,
      "group_id": groupId,
      if (id != null) "id": id,
      "file": MultipartFile.fromBytes(
        fileBytes,
        filename: name,
      ),
    });
    final response= await apiServices.post(ApiConfig.saveFile,
    formData: formData
    );
    return BaseModel(
        data: response['data'],
        msg: response['message'],
        result: response['success']
    );
  }

  @override
  Future<BaseModel>deleteFile({
    required int fileId,
    required int fileVer
  })async{
    final response= await apiServices.delete("${ApiConfig.deleteFile}$fileId/$fileVer");
    return BaseModel(
        data: response['data'],
        msg: response['message'],
        result: response['success']
    );
  }

  @override
  Future<List<int>>downloadFile({
    required int fileId,
    required int fileVer
  })async{
    var response= await apiServices.getFile("${ApiConfig.downloadFile}$fileId/$fileVer");
    return response;
  }

  @override
  Future<BaseModel> searchFile({required String value})async {
    final response= await apiServices.get(ApiConfig.indexFile,
    queryParams: {
      "name":value
    });
    return BaseModel(
        data: response['data'],
        msg: response['message'],
        result: response['success']
    );
  }

  @override
  Future<BaseModel> checkInFile({required List<Map<String, dynamic>> files})async{
    final response= await apiServices.post(ApiConfig.checkInFile,
       body: {
         "files":files
       }
    );
    return BaseModel(
        data: response['data'],
        msg: response['message'],
        result: response['success']
    );
  }

  @override
  Future<BaseModel> getFilesDifference({required int fileId, required int fileVer1, required int fileVer2})async{
   final response= await apiServices.get(
       "${ApiConfig.getFilesDiff}$fileId/$fileVer1/$fileVer2");
   return BaseModel(
       data: response['data'],
       msg: response['message'],
       result: response['success']
   );
  }



}