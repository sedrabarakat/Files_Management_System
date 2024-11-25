import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


Widget customCashedImage({
  required String imageUrl,
  required double ? height,
  required double ? width,
  BoxFit ? fit
}){
  return CachedNetworkImage(
    height: height,width:width,
    imageUrl: imageUrl,
    fit: fit ?? BoxFit.contain,
    placeholder: (context, url) => SizedBox(),
    errorWidget: (context, url, error) =>const Icon(Icons.error),
  );
}