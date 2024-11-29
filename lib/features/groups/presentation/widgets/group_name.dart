import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/colors.dart';

class GroupName extends StatefulWidget {
  const GroupName({super.key, required this.name, required this.date});
  final String name;
  final String date;

  @override
  State<GroupName> createState() => _GroupNameState();
}

class _GroupNameState extends State<GroupName> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(

      onEnter: (_) {
        setState(() {
          isHovered = true;
        });
      },
      onExit: (_) {
        setState(() {
          isHovered = false;
        });
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.name,
            style: TextStyle(
              fontSize: 18,
              decoration:
                  isHovered ? TextDecoration.underline : TextDecoration.none,
            ),
          ),
          Text(
            "created at: ${DateFormat('yyyy-MM-dd').format(DateTime.parse((widget.date)))}",
            style: const TextStyle(color: ColorsManager.gray, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
