import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';

class Filter extends StatefulWidget {
  const Filter({super.key});

  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  bool selected=false;
  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        setState(() {
          selected=!selected;
        });
      },
      textColor:selected ?ColorsManager.white: ColorsManager.primary,
      color: selected?  ColorsManager.primary:ColorsManager.white,
      hoverColor: const Color.fromARGB(255, 217, 179, 226),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: const Text('My Groups'),
    );
  }
}
