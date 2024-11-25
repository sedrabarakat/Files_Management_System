import 'package:flutter/cupertino.dart';
import 'package:internet_apps/features/groupes/presentation/screen/group_info_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GroupInfoScreen();
    // const Center(
    //   child: Text(
    //     "home",
    //     style: TextStyle(fontSize: 50, color: CupertinoColors.black),
    //   ),
    // );
  }
}
