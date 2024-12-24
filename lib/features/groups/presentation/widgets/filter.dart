import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/data/data_sources/local.dart';
import '../../../../core/theme/colors.dart';
import '../Bloc/group_bloc.dart';
import '../Bloc/group_event.dart';

class Filter extends StatefulWidget {
  const Filter({super.key});


  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  bool selected = false;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        setState(() {
          selected = !selected;
        });
        selected ? GroupBloc.get(context).add(GetMyGroupsEvent()) : GroupBloc.get(context).add(GetAllGroupsEvent(userId: HiveService.userBox!.get('user')!.id)) ;
      },
      textColor: selected ? ColorsManager.white : ColorsManager.primary,
      color: selected ? ColorsManager.primary : ColorsManager.white,
      hoverColor:selected? Colors.transparent: const Color.fromARGB(255, 217, 179, 226),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child:  Text('my_groups'.tr()),
    );
  }
}
