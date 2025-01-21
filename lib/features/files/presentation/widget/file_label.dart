import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/core/widgets/custom_dropdown.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import '../../../../core/helpers/responsive_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../data/model/file_model.dart';
import '../bloc/files_bloc/bloc.dart';

Widget fileLabel({required BuildContext context}) {
  FilesBloc bloc = FilesBloc.get(context);
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return Container(
      padding: EdgeInsets.symmetric(
        vertical: DimensionsHelper.heightPercentage(context, 6),
        horizontal: DimensionsHelper.widthPercentage(context, 2),
      ),
      height: DimensionsHelper.heightPercentage(context, 100),
      width: (ResponsiveHelper.isDesktop(context))
          ? DimensionsHelper.widthPercentage(context, 30)
          : DimensionsHelper.widthPercentage(context, 120),
      decoration: BoxDecorationManager.shadow(
          context: context,
      color: isDarkMode ? ColorsManager.primaryDark2 : ColorsManager.white),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.folder_fill,
                color: ColorsManager.yellow,
                size: DimensionsHelper.radius(context, 5),
              ),
              Text(
                "  ${"file_versions".tr()}",
                style: StyleManager.boldPoppinsStyle(
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const Expanded(child: SizedBox()),
              fileOption(context: context),
              /*Tooltip(
                message: "upload_file".tr(),
                child: IconButton(
                    onPressed: () {
                      bloc.pickFile().then((val) {
                        bloc.add(SaveFileEvent(
                            groupId: bloc.fileVersions[0].groupId!,
                            id: bloc.fileVersions[0].id!));
                      });
                    },
                    icon: const Icon(
                      Icons.upload,
                      color: ColorsManager.black,
                    )),
              ),*/
              Tooltip(
                message: "close_file".tr(),
                child: IconButton(
                    onPressed: () {
                      bloc.closeFile();
                    },
                    icon: Icon(
                      Icons.close,
                      color: isDarkMode ? ColorsManager.white : ColorsManager.black
                    )),
              )
            ],
          ),
          SizedBox(height: DimensionsHelper.heightPercentage(context, 6)),
          Expanded(
              child: ListView.separated(
                  itemBuilder: (context, index) => fileLabelCell(
                      context: context, file: bloc.fileVersions[index]),
                  separatorBuilder: (context, index) => customDivider(
                        context: context,
                      ),
                  itemCount: bloc.fileVersions.length))
        ],
      ));
}

Widget fileLabelCell({required BuildContext context, required FileModel file}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: DimensionsHelper.widthPercentage(context, 13),
            child: Tooltip(
              message: "${file.name}",
              child: Text(
                "${file.name}",
                style: StyleManager.boldPoppinsStyle(
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ),
          ),
          const Expanded(child: SizedBox()),
          Tooltip(
            message: "download_file".tr(),
            child: IconButton(
                onPressed: () {
                  FilesBloc.get(context).add(DownloadFileEvent(
                      fileId: file.id!,
                      fileVer: file.version!,
                      fileName: file.name!));
                },
                icon: Icon(
                  CupertinoIcons.cloud_download,
                    color: isDarkMode ? ColorsManager.white : ColorsManager.primary
                )),
          ),
          Tooltip(
            message: "delete_file_version".tr(),
            child: IconButton(
                onPressed: () {
                  FilesBloc.get(context).add(DeleteFileEvent(
                      fileId: file.id!, fileVer: file.version!));
                },
                icon: Icon(
                  CupertinoIcons.delete,
                  color:  isDarkMode ? ColorsManager.white  : ColorsManager.red,
                )),
          ),
        ],
      ),
      SizedBox(
        height: DimensionsHelper.heightPercentage(context, 3),
      ),
      labelInformation(
          title: "version".tr(), data: "${file.version}", context: context),
      labelInformation(
          title: "status".tr(), data: "${file.status}", context: context),
      labelInformation(
          title: "created".tr(),
          data: "${file.createdAtFormatted}",
          context: context),
      labelInformation(
          title: "updated".tr(),
          data: "${file.updatedAtFormatted}",
          context: context),
      Text(
        "path".tr(),
        style: StyleManager.regularPoppinsStyle(
            color: ColorsManager.black, context: context),
      ),
      Text(
        "${file.path}",
        style: StyleManager.mediumPoppinsStyle(
            context: context, color: ColorsManager.gray),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
    ],
  );
}

Widget fileOption({required BuildContext context}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  FilesBloc bloc = FilesBloc.get(context);
  return PopupMenuButton(
    menuPadding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 1),
        vertical:   DimensionsHelper.heightPercentage(context, 3)
    ),
      tooltip: "options".tr(),
      iconColor: isDarkMode ? ColorsManager.white : ColorsManager.black,
      constraints: BoxConstraints(
          minHeight: DimensionsHelper.heightPercentage(context, 10),
          minWidth:  DimensionsHelper.widthPercentage(context, 5)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      color: ColorsManager.white,

      itemBuilder: (ctx) => [
            PopupMenuItem(
            onTap: (){
              bloc.addToCheckInList(id: bloc.fileVersions.last.id!, version: bloc.fileVersions.last.version!);
              bloc.add(CheckInFilesEvent());
              bloc.add(GetFileEvent(bloc.fileVersions.last.id!));
              bloc.add(GetGroupFilesEvent(bloc.groupId!));
            },
            child: Row(
              children: [
                Icon(
                  Icons.bookmarks_rounded,
                  color: ColorsManager.primary,
                  size: DimensionsHelper.radius(context, 2),
                ),
                SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
                Text(
                  "book_file".tr(),
                  style: StyleManager.regularPoppinsStyle(
                      context: context, color: Colors.black),
                ),
              ],
            )),
            PopupMenuItem(
                onTap:() {
                  bloc.pickFile().then((val) {
                    bloc.add(SaveFileEvent(
                        groupId: bloc.fileVersions[0].groupId!,
                        id: bloc.fileVersions[0].id!));
                  });
                },
                child: Row(
                  children: [
                     Icon(
                      Icons.upload,
                      color: ColorsManager.primary,
                      size: DimensionsHelper.radius(context, 2),
                    ),
                    SizedBox(
                        width: DimensionsHelper.widthPercentage(context, 1)),
                    Text(
                      "upload_file".tr(),
                      style: StyleManager.regularPoppinsStyle(
                          context: context, color: Colors.black),
                    ),
                  ],
                )),
            /*PopupMenuItem(
            onTap: (){},
            child: Row(
              children: [
                 Icon(
                  Icons.file_copy_outlined,
                  color: ColorsManager.primary,
                   size: DimensionsHelper.radius(context, 2),
                ),
                SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
                Text(
                  "file reports",
                  style: StyleManager.regularPoppinsStyle(
                      context: context, color: Colors.black),
                ),
              ],
            )),*/
            PopupMenuItem(
            onTap: (){
                bloc.openFilesDifferenceDialog();
                differenceFilesDialog(context: context);
            },
            child: Row(
              children: [
                Icon(
                  Icons.file_copy,
                  color: ColorsManager.primary,
                  size: DimensionsHelper.radius(context, 2),
                ),
                SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
                Text(
                  "compare_file_versions".tr(),
                  style: StyleManager.regularPoppinsStyle(
                      context: context, color: Colors.black),
                ),
              ],
            )),
          ]);
}

Widget labelInformation(
    {required String title,
    required String data,
    required BuildContext context}) {
  return Padding(
    padding:
        EdgeInsets.only(bottom: DimensionsHelper.heightPercentage(context, 2)),
    child: Row(
      children: [
        Text(
          "$title : ",
          style: StyleManager.regularPoppinsStyle(
              color: ColorsManager.black, context: context),
        ),
        const Expanded(child: SizedBox()),
        Text(
          data,
          style: StyleManager.mediumPoppinsStyle(
              context: context, color: ColorsManager.gray),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        )
      ],
    ),
  );
}

 differenceFilesDialog({
  required BuildContext context
}){
   FilesBloc bloc = FilesBloc.get(context);
   int ? fileVer1;
   int ? fileVer2;
  return showDialog(
      context: context,
      builder: (BuildContext context)=>AlertDialog(
        contentPadding: EdgeInsets.symmetric(
            vertical: DimensionsHelper.heightPercentage(context, 2),
            horizontal: DimensionsHelper.widthPercentage(context, 3)),
        titlePadding: EdgeInsets.symmetric(
            vertical: DimensionsHelper.heightPercentage(context, 5),
            horizontal: DimensionsHelper.widthPercentage(context, 3)),
        elevation: 20,
        backgroundColor: ColorsManager.white,
        surfaceTintColor: Colors.white70,
        title: Text("Detect Difference Between Files",style: StyleManager.boldPoppinsStyle(context: context,
        color: ColorsManager.primary),),
        content: BlocBuilder<FilesBloc,FilesStates>(
            builder: (context,state)=>Container(
              height: DimensionsHelper.heightPercentage(context, 60),
              width: DimensionsHelper.widthPercentage(context, 60),
              decoration: BoxDecorationManager.roundedBorder20(),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text("${bloc.fileVersions[0].name}",style: StyleManager.mediumPoppinsStyle(context: context,color: ColorsManager.gray),),
                      SizedBox(width: DimensionsHelper.widthPercentage(context, 4),),
                      Expanded(
                        child: CustomDropdown(
                            items: bloc.versionNameMap,
                            label: "Select Version",
                            onSelected: (v){
                              fileVer1=v;
                            }),
                      ),
                      SizedBox(width: DimensionsHelper.widthPercentage(context, 4),),
                      Expanded(
                        child: CustomDropdown(
                            items: bloc.versionNameMap,
                            label: "Select Version",
                            onSelected: (v){
                              fileVer2=v;
                            }),
                      ),
                      SizedBox(width: DimensionsHelper.widthPercentage(context, 4),),
                      Expanded(
                          child: CustomElevatedButton(
                              buttonColor: ColorsManager.primary,
                              onPressed: () {
                                bloc.add(GetFilesDifferenceEvent(bloc.filesIdVersionMap.keys.first, fileVer1!, fileVer2!));
                              },
                              label: "Get difference")),
                      SizedBox(
                        width: DimensionsHelper.widthPercentage(context, 1),
                      ),
                    ],
                  ),
                  SizedBox(
                    width: DimensionsHelper.heightPercentage(context, 5),
                  ),
                  Expanded(child:
                  ListView.separated(
                      itemBuilder: (context,index)
                      =>Row(
                        children: [
                          Container(
                              padding: EdgeInsets.symmetric(
                                  vertical:DimensionsHelper.heightPercentage(context, 3),
                                  horizontal: DimensionsHelper.widthPercentage(context, 10),
                              ),
                              width: DimensionsHelper.widthPercentage(context, 35),
                              decoration: BoxDecorationManager.roundedBorder20(
                                  color: ColorsManager.primary.withOpacity(.05)
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Original Text",style: StyleManager.mediumPoppinsStyle(context: context,color: ColorsManager.gray),),
                                  Text(bloc.originalUpdated[index].original,
                                    maxLines: 5,
                                    overflow: TextOverflow.ellipsis
                                    ,style: StyleManager.mediumPoppinsStyle(context: context,color: ColorsManager.black),
                                  ),

                                  SizedBox(width: DimensionsHelper.heightPercentage(context, 5)),

                                  Text("Updated Text",style: StyleManager.mediumPoppinsStyle(context: context,color: ColorsManager.gray),),
                                  Text(bloc.originalUpdated[index].updated,
                                    maxLines: 5,
                                    overflow: TextOverflow.ellipsis,
                                    style: StyleManager.mediumPoppinsStyle(context: context,color: ColorsManager.black),),
                                ],
                              )
                          ),
                          SizedBox(width: DimensionsHelper.widthPercentage(context, 10),),

                        ],
                      )
                      ,
                      separatorBuilder: (context,index)=>SizedBox(height: DimensionsHelper.heightPercentage(context, 3),),
                      itemCount: bloc.originalUpdated.length))
                ],
              ),
            ),)
      )
  );
}







