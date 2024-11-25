import 'package:flutter/cupertino.dart';
import '../helpers/dimensions_helper.dart';
import '../utils/asset_manager.dart';

Widget fileAsset({
  required BuildContext context,
  double ? percentageHeight,
}){
  return Image.asset(AssetManager.fileAsset,
    height: DimensionsHelper.heightPercentage(context, percentageHeight ?? 6),);
}