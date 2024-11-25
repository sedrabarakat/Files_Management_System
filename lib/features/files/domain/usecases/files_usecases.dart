import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/model/file_model.dart';
import '../repo/files_repository.dart';

class FilesUseCases{
  FileRepo fileRepo;
  FilesUseCases(this.fileRepo);

  Future<Either<NetworkExceptions,List<FileModel>>>getGroupFiles({
    required int groupId
}){
    return fileRepo.getGroupFiles(groupId: groupId);
  }

  Future<Either<NetworkExceptions,List<FileModel>>>getFile({
    required int fileId
  }){
    return fileRepo.getFile(fileId: fileId);
  }

  Future<Either<NetworkExceptions,String>>saveFile({
    required String name,
    required int groupId,
    required File file,
    required int id
  }){
    return fileRepo.saveFile(name: name, groupId: groupId,file: file,id: id);
  }
  Future<Either<NetworkExceptions,String>>createFile({
    required String name,
    required int groupId,
    required File file,
  }){
    return fileRepo.saveFile(name: name, groupId: groupId,file: file);
  }

  Future<Either<NetworkExceptions,String>>deleteFile({
    required int fileId,
    required int fileVer
  }){
    return fileRepo.deleteFile(fileId: fileId, fileVer: fileVer);
  }

  Future<Either<NetworkExceptions,File>>downloadFile({
    required int fileId,
    required int fileVer,
    required String fileName
  }){
    return fileRepo.downloadFile(fileId: fileId, fileVer: fileVer,fileName: fileName);
  }





}