import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/files/data/model/file_model.dart';
import 'package:internet_apps/features/files/domain/repo/files_repository.dart';
import '../data_source/remote.dart';
import 'package:universal_html/html.dart' as universal_html;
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
    try{
      var list =await filesRemoteSource.downloadFile(fileId: fileId, fileVer: fileVer);
      print(list);
      Uint8List uint8list = Uint8List.fromList(list);
      // Create a Blob object
      final blob = universal_html.Blob([uint8list],'application/pdf');

      // Generate a URL for the Blob
      final url = universal_html.Url.createObjectUrlFromBlob(blob);

      // Create an anchor element and configure it
      final anchor = universal_html.AnchorElement(href: url)
        ..download = fileName // Set the suggested file name
        ..style.display = 'none'; // Hide the anchor element

      // Add the anchor element to the document
      universal_html.document.body?.append(anchor);

      // Trigger the "Save As" dialog by simulating a click
      anchor.click();

      // Clean up: remove the anchor element and release the object URL
      anchor.remove();
      universal_html.Url.revokeObjectUrl(url);

      File file = File("");

      print('PDF saved as $fileName');

      return Right(file);
    }
    catch(error){
      return left(NetworkExceptions.getException(error));
    }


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
    required String name, required int groupId, required List<int> file, int? id})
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