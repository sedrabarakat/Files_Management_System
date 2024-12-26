import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import '../../../../core/helpers/responsive_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../data/model/file_model.dart';
import '../bloc/files_bloc/bloc.dart';

Widget fileLabel({required BuildContext context}) {
  FilesBloc bloc = FilesBloc.get(context);
  return Container(
      padding: EdgeInsets.symmetric(
        vertical: DimensionsHelper.heightPercentage(context, 6),
        horizontal: DimensionsHelper.widthPercentage(context, 2),
      ),
      height: DimensionsHelper.heightPercentage(context, 100),
      width: (ResponsiveHelper.isDesktop(context))
          ? DimensionsHelper.widthPercentage(context, 23)
          : DimensionsHelper.widthPercentage(context, 50),
      decoration: BoxDecorationManager.shadow(context: context),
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
                  color: ColorsManager.black,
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
                    icon: const Icon(
                      Icons.close,
                      color: ColorsManager.black,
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
                  color: ColorsManager.black,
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
                icon: const Icon(
                  CupertinoIcons.cloud_download,
                  color: ColorsManager.primary,
                )),
          ),
          Tooltip(
            message: "delete_file_version".tr(),
            child: IconButton(
                onPressed: () {
                  FilesBloc.get(context).add(DeleteFileEvent(
                      fileId: file.id!, fileVer: file.version!));
                },
                icon: const Icon(
                  CupertinoIcons.delete,
                  color: ColorsManager.red,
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
  FilesBloc bloc = FilesBloc.get(context);
  return PopupMenuButton(
    menuPadding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 1),
        vertical:   DimensionsHelper.heightPercentage(context, 3)
    ),
      tooltip: "options",
      iconColor: ColorsManager.black,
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
              FilesBloc.get(context).addToCheckInList(id: bloc.fileVersions.last.id!, version: bloc.fileVersions.last.version!);
              FilesBloc.get(context).add(CheckInFilesEvent());
              FilesBloc.get(context).add(GetFileEvent( bloc.fileVersions.last.id!));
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
                  "check in",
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
            onTap: (){},
            child: Row(
              children: [
                Icon(
                  Icons.file_copy,
                  color: ColorsManager.primary,
                  size: DimensionsHelper.radius(context, 2),
                ),
                SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
                Text(
                  "file versions Difference",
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
