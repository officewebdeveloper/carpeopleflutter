import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../app_constants/app_consts.dart';

class CustomImage extends StatelessWidget {
  const CustomImage({
    Key? key,
    required this.imageUrl,
    required this.placeHolder,
    this.width,
    this.height,
  }) : super(key: key);

  final String? imageUrl;
  final Widget placeHolder;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl ?? "",
      fadeInCurve: Curves.linear,
      fadeOutCurve: Curves.linear,
      width: width,
      height: height,
      fadeInDuration: const Duration(milliseconds: AppConsts.animationShort),
      fadeOutDuration: const Duration(milliseconds: AppConsts.animationShort),
      placeholderFadeInDuration:
          const Duration(milliseconds: AppConsts.animationShort),
      placeholder: (context, url) => placeHolder,
      fit: BoxFit.cover,
      errorWidget: (context, url, error) => placeHolder,
    );
  }
}
