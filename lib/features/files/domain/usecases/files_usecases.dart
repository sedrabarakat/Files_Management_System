
import 'package:dartz/dartz.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/model/diffrence_model.dart';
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
    required List<int> fileBytes,
    required int id
  }){
    return fileRepo.saveFile(name: name, groupId: groupId,fileBytes: fileBytes, id: id);
  }
  Future<Either<NetworkExceptions,String>>createFile({
    required String name,
    required int groupId,
    required List<int> fileBytes,
  }){
    return fileRepo.saveFile(name: name, groupId: groupId,fileBytes: fileBytes);
  }

  Future<Either<NetworkExceptions,String>>deleteFile({
    required int fileId,
    required int fileVer
  }){
    return fileRepo.deleteFile(fileId: fileId, fileVer: fileVer);
  }

  Future<Either<NetworkExceptions,String>>downloadFile({
    required int fileId,
    required int fileVer,
    required String fileName
  }){
    return fileRepo.downloadFile(fileId: fileId, fileVer: fileVer,fileName: fileName);
  }
  Future<Either<NetworkExceptions,List<FileModel>>>fileSearch({
    required String value
  }){
    return fileRepo.fileSearch(value: value);
  }


  Future<Either<NetworkExceptions,List<FileModel>>> checkInFile(
      {required List<Map<String, dynamic>> files})
  async{
    return fileRepo.checkInFile(files: files);
  }

  Future<Either<NetworkExceptions,DifferenceModel>> getFilesDifference({required int fileId, required int fileVer1, required int fileVer2})
  async{
    return fileRepo.getFilesDifference(fileId: fileId, fileVer1: fileVer1, fileVer2: fileVer2);
  }




}