import 'dart:io';

import 'package:equatable/equatable.dart';

abstract class FilesEvents extends Equatable{}

class GetGroupFilesEvent extends FilesEvents{
  int groupId;

  GetGroupFilesEvent(this.groupId);

  @override
  List<Object?> get props => [groupId];
}

class GetFileEvent extends FilesEvents{
  int fileId;

  GetFileEvent(this.fileId);

  @override
  List<Object?> get props => [fileId];
}

class SaveFileEvent extends FilesEvents{
  String name;
  int groupId;
  int id;
  File file;

  SaveFileEvent({
    required  this.name,
    required  this.groupId,
    required  this.file,
    required  this.id});

  @override
  List<Object?> get props => [name,groupId,file,id];
}

class CreateFileEvent extends FilesEvents{
  int groupId;

  CreateFileEvent({
    required  this.groupId,
    });

  @override
  List<Object?> get props => [groupId];
}

class DownloadFileEvent extends FilesEvents{
   int fileId,fileVer;
   String fileName;
   DownloadFileEvent({
     required this.fileId,
     required this.fileVer,
     required this.fileName
});

  @override
  List<Object?> get props => [fileId,fileVer];
}

class DeleteFileEvent extends FilesEvents{
  int fileId,fileVer;

  DeleteFileEvent({
    required this.fileId,
    required this.fileVer
  });

  @override
  List<Object?> get props => [fileId,fileVer];
}
// class OpenFileEvent extends FilesEvents{
//
//    bool isOpen;
//
//    OpenFileEvent(this.isOpen);
//
//   @override
//   List<Object?> get props => [isOpen];
// }