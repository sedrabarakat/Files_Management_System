import 'package:flutter/cupertino.dart';

class GroupListScreen extends StatelessWidget{
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
   return Center(child:
     Text("Group List",style: TextStyle(
       fontSize: 50,color: CupertinoColors.black
     ),),);
  }

}