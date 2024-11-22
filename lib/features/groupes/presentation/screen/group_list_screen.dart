import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/routing/web_router.dart';

class GroupListScreen extends StatelessWidget{
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Column(
     children: [
       Center(child:
         Text("Group List",style: TextStyle(
           fontSize: 50,color: CupertinoColors.black
         ),),),
       IconButton(onPressed: (){
         context.go("${WebRouter.kGroupListScreen}${WebRouter.kFilesListScreen}");
       }, icon: Icon(Icons.add))
     ],
   );
  }

}