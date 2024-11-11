import 'package:flutter/material.dart';
// import 'package:flutter_share/flutter_share.dart';
import 'package:intl/intl.dart';

void showSnackbar(BuildContext context, String message,
    {Color? color, bool? isInfo, bool? isError}) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
    content: Row(
      children: [
        !(isInfo ?? false)
            ? Icon((isError ?? false) ? Icons.error_rounded : Icons.done,
                color: Colors.white)
            : Container(),
        !(isInfo ?? false)
            ? SizedBox(
                width: 10,
              )
            : Container(),
        Expanded(
          child: Text(
            message,
          ),
        ),
      ],
    ),
    backgroundColor: color,
  ));
}

int compareTwoTimeOfDays(TimeOfDay first, TimeOfDay second) {
  if (first.hour < second.hour) return -1;
  if (first.hour > second.hour) return 1;
  if (first.minute < second.minute) return -1;
  if (first.minute > second.minute) return 1;
  return 0;
}

String formatTimeString(String time) {
  if (time.isEmpty) {
    return '-';
  }
  TimeOfDay tod = TimeOfDay(
      hour: int.parse(time.split(":")[0]),
      minute: int.parse(time.split(":")[1]));
  final now = DateTime.now();
  final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
  final format = DateFormat.jm();
  return format.format(dt);
}

void navigateTo(context , Widget screen){
  Navigator.of(context).push(MaterialPageRoute(builder: (context) =>screen ));
}

void navigateBack(context) {
  Navigator.of(context).pop();
}




