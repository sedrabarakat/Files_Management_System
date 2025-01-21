import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/features/files/domain/usecases/files_usecases.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import '../../../data/model/check_in_file.dart';
import '../../../data/model/diffrence_model.dart';
import '../../../data/model/file_model.dart';

class FilesBloc extends Bloc<FilesEvents,FilesStates>{

  FilesUseCases filesUseCases;

  FilesBloc(this.filesUseCases):super(InitFilesStates()){
    on<GetGroupFilesEvent>(getGroupFiles);
    on<GetFileEvent>(getFile);
    on<DeleteFileEvent>(deleteFile);
    on<DownloadFileEvent>(downloadFile);
    on<CreateFileEvent>(createFile);
    on<SaveFileEvent>(saveFile);
    on<SearchFilesEvent>(searchFile);
    on<CheckInFilesEvent>(checkInFile);
    on<GetFilesDifferenceEvent>(getFilesDifference);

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
  Map<int,String>filesIdNameMap={};
  int ? groupId;
  Future<void>getGroupFiles(GetGroupFilesEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingGetGroupFilesState());
    await filesUseCases.getGroupFiles(groupId: event.groupId).then(
        (value){
          value.fold((error){
            emit(ErrorGetGroupFilesState(error));
          }, (files){
            filesList=files;
            filesIdNameMap= FileModel.getFilesIdNameMap(files: files);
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
    await filesUseCases.downloadFile(fileId: event.fileId,
        fileVer: event.fileVer,
    fileName: event.fileName)
        .then((value){
      value.fold((error){
        emit(ErrorDownloadFilesState(error));
      }, (msg){
        emit (SuccessDownloadFilesState());
      });
    });
  }

  Future<void>createFile(CreateFileEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingCreateFilesState());
    await filesUseCases.createFile(
        name: chosenFileName!,
        groupId: event.groupId,
        fileBytes: chosenFileBytes!
    )
    .then((value){
      value.fold((error){
        emit(ErrorCreateFilesState(error));
      }, (msg){
         emit(SuccessCreateFilesState(msg));
         add(GetGroupFilesEvent(groupId!));
      });
    });
  }

  Future<void>saveFile(SaveFileEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingSaveFilesState());
    await filesUseCases.saveFile(
        name: chosenFileName!,
        groupId: event.groupId,
        fileBytes: chosenFileBytes!,
        id: event.id)
        .then((value){
      value.fold((error){
        print(error);
        emit(ErrorSaveFilesState(error));
      }, (msg){
        emit(SuccessSaveFilesState(msg));
        add(GetFileEvent(event.id));
      });
    });
  }


  Future<void>searchFile(SearchFilesEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingSearchFilesState());
    await filesUseCases.fileSearch(value: event.value).then(
            (value){
              value.fold((error){
                emit(ErrorSearchFilesState(error));
              }, (files){
                filesList=files;
                emit(SuccessSearchFilesState());
              });
            });
  }

  DifferenceModel ? differenceModel;
  List<OriginalUpdated>  originalUpdated=[];
  Future<void>getFilesDifference(GetFilesDifferenceEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingGetFilesDifferenceState());
    await filesUseCases.getFilesDifference(fileId: event.fileId, fileVer1: event.fileVer1, fileVer2: event.fileVer2)
    .then((response){
      response.fold((error){
        emit(ErrorGetFilesDifferenceState(error));
      }, (difference){
        differenceModel=difference;
        originalUpdated=difference.original;
        originalUpdated.removeAt(0);
        emit(SuccessGetFilesDifferenceState());
      });

    });

  }

  List<CheckInFileModel>checkInFilesList=[];

  Future<void>checkInFile(CheckInFilesEvent event,Emitter<FilesStates>emit)async{
    emit(LoadingCheckInFilesState());
    await filesUseCases.checkInFile(
        files: checkInFilesList.map((fileModel) => fileModel.toMap()).toList()
    )
        .then((value){
      value.fold((error){
        checkInFilesList=[];
        isBookFile=false;
        emit(ErrorCheckInFilesState(error));
      }, (files){
        checkInFilesList=[];
        isBookFile=false;
        emit(SuccessCheckInFilesState());
      });
    });
  }

  void addToCheckInList({
    required int id,
    required int version
}){
    checkInFilesList.add(
        CheckInFileModel(id: id, verNum: version)
    );
     print(checkInFilesList.last);
    emit(AddFilesToListState());
  }

  void removeFromCheckInList({
    required int id,
    required int version
  }){
    checkInFilesList.remove(
        CheckInFileModel(id: id, verNum: version)
    );
    emit(RemoveFilesFromListState());
  }

  void cancelCheckIn(){
    isBookFile=false;
    checkInFilesList.clear();
    emit(RemoveFilesFromListState());
  }

  bool containsCheckInList({
    required int id,
    required int version
  }){
    var element=CheckInFileModel(id: id, verNum: version);
    for(int i=0;i<checkInFilesList.length;i++){
      if(element.id == checkInFilesList[i].id) {
        return true;
      }
    }
    return false;
  }

  String ? chosenFileName;
  Uint8List? chosenFileBytes;

  Future pickFile()async{
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['docx','txt'],
    ).then((value){
      if(value!=null) {
        chosenFileName = value.files.first.name;
        chosenFileBytes=value.files.first.bytes;
      }
      return null;
    });

  }

  bool isBookFile=false;

  void approveBookFile(){
    isBookFile=true;
    emit(ApproveBookFilesState());
  }

  void cancelBookFile(){
    isBookFile=false;
    emit(CancelBookFilesState());
  }

  Map<int,List<NameVersionFile>>filesIdVersionMap={};
  Map<int,String>versionNameMap={};

  void getVersionNameMap(Map<int, List<NameVersionFile>> filesMap) {
    versionNameMap={};

    filesMap.forEach((id, nameVersionList) {
      for (var nameVersionFile in nameVersionList) {
        versionNameMap[nameVersionFile.version] = '${nameVersionFile.name} / version : ${nameVersionFile.version}';
      }
    });
    print(versionNameMap);
  }

  void openFilesDifferenceDialog(){
    filesIdVersionMap=FileModel.getFilesIdVersionMap(files: fileVersions);
    getVersionNameMap(filesIdVersionMap);
    emit(OpenFilesDifferenceDialogState());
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