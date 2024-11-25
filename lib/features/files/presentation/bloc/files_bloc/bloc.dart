import 'dart:io';
import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/features/files/domain/usecases/files_usecases.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import '../../../data/model/file_model.dart';

class FilesBloc extends Bloc<FilesEvents,FilesStates>{

  FilesUseCases filesUseCases;

  FilesBloc(this.filesUseCases):super(InitFilesStates()){
    on<GetGroupFilesEvent>(getGroupFiles);
    on<GetFileEvent>(getFile);
    on<DeleteFileEvent>(deleteFile);
    on<DownloadFileEvent>(downloadFile);
    on<CreateFileEvent>(createFile);

  }

  static FilesBloc get(context)=>BlocProvider.of(context);

  bool isOpened=false;

  void openFile(){
    isOpened=true;
    emit(ToggleFileState());
  }

  void closeFile(){
    isOpened=false;
    emit(ToggleFileState());
  }

  List<FileModel>filesList=[];
  Future<void>getGroupFiles(GetGroupFilesEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingGetGroupFilesState());
    await filesUseCases.getGroupFiles(groupId: event.groupId).then(
        (value){
          value.fold((error){
            emit(ErrorGetGroupFilesState(error));
          }, (files){
            filesList=files;
            emit(SuccessGetGroupFilesState());
          });
        }
    );
  }

  List<FileModel>fileVersions=[];
  Future<void>getFile(GetFileEvent event,Emitter<FilesStates>emit)async{
    fileVersions=[];
    emit(LoadingGetFilesState());
    await filesUseCases.getFile(fileId: event.fileId).then((value){
      value.fold((error){
        emit(ErrorGetFilesState(error));
      }, (files){
        fileVersions=files;
        emit(SuccessGetFilesState());
      });
    });
  }


  Future<void>deleteFile(DeleteFileEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingDeleteFilesState());
    await filesUseCases.deleteFile(fileId: event.fileId, fileVer: event.fileVer)
    .then((value){
      value.fold((error){
        emit(ErrorDeleteFilesState(error));
      }, (msg){
        emit (SuccessDeleteFilesState(msg));
      });
    });
  }

  Future<void>downloadFile(DownloadFileEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingDownloadFilesState());
    await filesUseCases.downloadFile(fileId: event.fileId, fileVer: event.fileVer,
    fileName: event.fileName)
        .then((value){
      value.fold((error){
        print('hhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh $error');
        emit(ErrorDownloadFilesState(error));
      }, (msg){
        emit (SuccessDownloadFilesState());
      });
    });
  }

  Future<void>createFile(CreateFileEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingCreateFilesState());
    await filesUseCases.createFile(name: chosenFileName!, groupId: event.groupId, file: chosenFile!)
    .then((value){
      value.fold((error){
        emit(ErrorCreateFilesState(error));
      }, (msg){
        emit(SuccessCreateFilesState());
      });
    });
  }


  String ? chosenFileName;
  File ? chosenFile;
  Uint8List? chosenFileBytes;

  Future pickFile()async{
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['csv', 'pdf', 'doc'],
    ).then((value){
      if(value!=null) {
        chosenFileName = value.files.first.name;
       // chosenFile = File(value.files.single.path!); that will throw web error
        chosenFileBytes=value.files.first.bytes; ///here islam
        print(chosenFileBytes);
      }
    });

  }


}
//    html.FileUploadInputElement uploadInput = html.FileUploadInputElement()
//       ..multiple = false;
//
//     uploadInput.click();
//
//     uploadInput.onChange.listen((event) {
//       final file = uploadInput.files;
//
//     });