import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:file_picker/file_picker.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/files/data/model/file_model.dart';
import 'package:internet_apps/features/files/domain/repo/files_repository.dart';
import 'package:path_provider/path_provider.dart';
import '../data_source/remote.dart';

class FileRepoImpl extends FileRepo{
  FilesRemoteSource filesRemoteSource;

  FileRepoImpl(this.filesRemoteSource);
  
  @override
  Future<Either<NetworkExceptions, List<FileModel>>> getGroupFiles({required int groupId})
  async{
    try{
      List<FileModel> filesList=[];
      BaseModel baseModel=await filesRemoteSource.getGroupFiles(groupId: groupId);
      for(int i=0;i<baseModel.data.length;i++){
        filesList.add(
          FileModel.fromJson(baseModel.data[i])
        );
      }
      return right(filesList);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> deleteFile({required int fileId, required int fileVer})async {
    try{
        BaseModel baseModel=await filesRemoteSource.deleteFile(fileId: fileId, fileVer: fileVer);
        return right(baseModel.msg);
    }
        catch(error){
          return left(NetworkExceptions.getException(error));
        }
  }

  @override
  Future<Either<NetworkExceptions,File>> downloadFile({required int fileId, required int fileVer,
  required String fileName})async {

      /*var list =await filesRemoteSource.downloadFile(fileId: fileId, fileVer: fileVer);
      String utf8String = utf8.decode(list);
      List<int> binaryData = utf8.encode(utf8String);*/

    String? selectedDirectory = await FilePicker.platform.getDirectoryPath();


      File file = File("");
      /*await file.writeAsBytes(binaryData);*/
      print('File downloaded and saved at:');

      return Right(file);


  }

  @override
  Future<Either<NetworkExceptions, List<FileModel>>> getFile({required int fileId})async {
    try{
      List<FileModel> filesList=[];
      BaseModel baseModel=await filesRemoteSource.getFile(fileId: fileId);
      for(int i=0;i<baseModel.data.length;i++){
        filesList.add(
            FileModel.fromJson(baseModel.data[i])
        );
      }
      return right(filesList);
    }
        catch(error){
          return left(NetworkExceptions.getException(error));
        }
  }

  @override
  Future<Either<NetworkExceptions, String>> saveFile({
    required String name, required int groupId, required File file, int? id})
  async{
    try{
      BaseModel baseModel=await filesRemoteSource.saveFile(name: name, groupId: groupId,id: id,file: file);
      return right(baseModel.msg);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }
  }




}