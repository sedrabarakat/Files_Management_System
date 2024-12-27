import 'package:equatable/equatable.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';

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
  int groupId;
  int id;

  SaveFileEvent({
    required  this.groupId,
    required  this.id});

  @override
  List<Object?> get props => [groupId,id];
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

class SearchFilesEvent extends FilesEvents{
  String value;

  SearchFilesEvent(this.value);

  @override
  List<Object?> get props => [value];
}

class CheckInFilesEvent extends FilesEvents{

  @override
  List<Object?> get props => [];
}

class GetFilesDifferenceEvent extends FilesEvents{
  int fileId;
  int fileVer1;
  int fileVer2;

  GetFilesDifferenceEvent(this.fileId, this.fileVer1, this.fileVer2);

  @override
  List<Object?> get props => [fileId,fileVer1,fileVer2];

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