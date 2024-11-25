import 'package:flutter/cupertino.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "home",
        style: TextStyle(fontSize: 50, color: CupertinoColors.black),
      ),
    );
  }
}
