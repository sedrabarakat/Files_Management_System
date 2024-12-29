// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:internet_apps/core/theme/colors.dart';


class GroupName extends StatefulWidget {
  const GroupName({
    super.key,
    required this.name,
  });
  final String name;

  @override
  State<GroupName> createState() => _GroupNameState();
}

class _GroupNameState extends State<GroupName> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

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
      child: Text(
        widget.name,
        style: TextStyle(
        
          fontSize: 18,
          decoration:
              isHovered ? TextDecoration.underline : TextDecoration.none,
        ),
      ),
    );
  }
}
