import 'dart:io';
import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';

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
   required File file,
   int ? id
 });

 Future<Either<NetworkExceptions,String>>deleteFile({
   required int fileId,
   required int fileVer
 });

 Future<Either<NetworkExceptions,File>>downloadFile({
   required int fileId,
   required int fileVer,
   required String fileName
 });
}