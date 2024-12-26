
import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/files/data/model/diffrence_model.dart';

import '../../data/model/file_model.dart';

abstract class FileRepo {

 Future<Either<NetworkExceptions,List<FileModel>>>getGroupFiles({
   required int groupId
});

 Future<Either<NetworkExceptions,List<FileModel>>>getFile({
   required int fileId
 });

 Future<Either<NetworkExceptions,String>>saveFile({
   required String name,
   required int groupId,
   required List<int> fileBytes,
   int ? id
 });

 Future<Either<NetworkExceptions,String>>deleteFile({
   required int fileId,
   required int fileVer
 });

 Future<Either<NetworkExceptions,String>>downloadFile({
   required int fileId,
   required int fileVer,
   required String fileName
 });

 Future<Either<NetworkExceptions,List<FileModel>>>fileSearch({
   required String value
 });

 Future<Either<NetworkExceptions,List<FileModel>>> checkInFile({required List<Map<String, dynamic>> files});

 Future<Either<NetworkExceptions,DifferenceModel>> getFilesDifference({required int fileId, required int fileVer1, required int fileVer2});
}