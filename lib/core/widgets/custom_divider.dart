import 'package:flutter/cupertino.dart';

import '../helpers/dimensions_helper.dart';
import '../theme/colors.dart';

Widget customDivider({
  required BuildContext context,
  Color ? color,
  double ? heightPercentage,
  double ? verticalPadding,
  double ? horizontalPadding
}){
  return Padding(
    padding: EdgeInsets.symmetric(
      horizontal: DimensionsHelper.widthPercentage(context,horizontalPadding?? 1),
      vertical: DimensionsHelper.heightPercentage(context,verticalPadding ?? 3)
    ),
    child: Container(height: DimensionsHelper.heightPercentage(context, heightPercentage ?? 0.05),
      color: color ?? ColorsManager.gray,),
  );
}