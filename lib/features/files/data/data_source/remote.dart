import 'dart:io';
import 'package:dio/dio.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import 'package:internet_apps/core/domain/network/services/api_service.dart';

import '../../../../core/domain/network/dio_services/dio_helper.dart';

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
    required List<int> file,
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
}

class FilesRemoteSourceImpl extends FilesRemoteSource{

  ApiServices apiServices;

  FilesRemoteSourceImpl(this.apiServices);

  @override
  Future<BaseModel>getGroupFiles({
    required int groupId,
})async{
    final response = await apiServices.get("${ApiConfig.getGroupFiles}$groupId/files",
    body: {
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
    final response= await apiServices.get("${ApiConfig.getFile}$fileId");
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
    required List<int> file,
    int ? id
})async{
    final response= await apiServices.post(ApiConfig.saveFile,
    body: {
      "name":name,
      "group_id":groupId,
      if(id!=null)"id":id,
      "file": file.toString()
    }
   // formData: FormData.fromMap()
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
    final response= await apiServices.delete("${ApiConfig.deleteFile}$fileId$fileVer");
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



}