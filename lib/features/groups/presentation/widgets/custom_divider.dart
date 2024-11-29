import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: ColorsManager.gray,
      height: 0.1,
    );
  }
}
