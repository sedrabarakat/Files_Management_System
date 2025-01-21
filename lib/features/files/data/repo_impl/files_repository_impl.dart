import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/files/data/model/diffrence_model.dart';
import 'package:internet_apps/features/files/data/model/file_model.dart';
import 'package:internet_apps/features/files/domain/repo/files_repository.dart';
import '../../../../core/helpers/files_helper.dart';
import '../data_source/remote.dart';

class FileRepoImpl extends FileRepo {
  FilesRemoteSource filesRemoteSource;

  FileRepoImpl(this.filesRemoteSource);

  @override
  Future<Either<NetworkExceptions, List<FileModel>>> getGroupFiles(
      {required int groupId}) async {
    try {
      List<FileModel> filesList = [];
      BaseModel baseModel =
      await filesRemoteSource.getGroupFiles(groupId: groupId);
      for (int i = 0; i < baseModel.data.length; i++) {
        filesList.add(FileModel.fromJson(baseModel.data[i]));
      }
      return right(filesList);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> deleteFile(
      {required int fileId, required int fileVer}) async {
    try {
      BaseModel baseModel =
      await filesRemoteSource.deleteFile(fileId: fileId, fileVer: fileVer);
      return right(baseModel.msg);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> downloadFile({required int fileId,
    required int fileVer,
    required String fileName}) async {
    try {
      var list = await filesRemoteSource.downloadFile(
          fileId: fileId, fileVer: fileVer);

      FilesHelper.downloadFileBlob(list: list, fileName: fileName);

      return const Right("File Downloaded Successfully");
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<FileModel>>> getFile(
      {required int fileId}) async {
    try {
      List<FileModel> filesList = [];
      BaseModel baseModel = await filesRemoteSource.getFile(fileId: fileId);
      for (int i = 0; i < baseModel.data.length; i++) {
        filesList.add(FileModel.fromJson(baseModel.data[i]));
      }
      return right(filesList);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> saveFile({required String name,
    required int groupId,
    required List<int> fileBytes,
    int? id}) async {
    try {
      BaseModel baseModel = await filesRemoteSource.saveFile(
          name: name, groupId: groupId, id: id, fileBytes: fileBytes);
      print(baseModel.msg);
      return right(baseModel.msg);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<FileModel>>> fileSearch(
      {required String value}) async {
    try {
      BaseModel baseModel = await filesRemoteSource.searchFile(value: value);
      List<FileModel> files = FileModel.getFilesList(dataList: baseModel.data);
      return right(files);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, List<FileModel>>> checkInFile(
      {required List<Map<String, dynamic>> files}) async {
    try {
      BaseModel baseModel = await filesRemoteSource.checkInFile(files: files);
      List<FileModel> filesList =
      FileModel.getFilesList(dataList: baseModel.data);
      return right(filesList);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, DifferenceModel>> getFilesDifference(
      {required int fileId, required int fileVer1, required int fileVer2})
  async{
    try {
      BaseModel baseModel = await filesRemoteSource.getFilesDifference(fileId: fileId, fileVer1: fileVer1, fileVer2: fileVer2);
      DifferenceModel diff=DifferenceModel.fromJson(baseModel.data);
      return right(diff);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }

/* @override
  Future<Either<NetworkExceptions, DifferenceModel>> getFilesDifference({required int fileId, required int fileVer1, required int fileVer2})
  async{
    try {
      BaseModel baseModel = await filesRemoteSource.getFilesDifference(fileId: fileId, fileVer1: fileVer1, fileVer2: fileVer2);
      DifferenceModel differenceModel=DifferenceModel.fomJson(baseModel.data);
      return right(differenceModel);
    } catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }
}*/

}
