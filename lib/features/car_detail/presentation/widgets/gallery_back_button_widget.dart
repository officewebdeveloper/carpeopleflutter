import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/widgets/custom_icon.dart';

class GalleryBackButtonWidget extends StatelessWidget {
  const GalleryBackButtonWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsetsDirectional.only(
        top: 24,
        start: 24,
      ),
      child: GestureDetector(
        child: const CustomIcon(
          icon: AppIcons.arrowBack,
          color: Colors.white,
        ),
        onTap: () {
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.manual,
            overlays: SystemUiOverlay.values,
          );
          SystemChrome.setSystemUIOverlayStyle(
            const SystemUiOverlayStyle(
              systemNavigationBarIconBrightness: Brightness.light,
              systemNavigationBarColor: AppColors.navigationBarColor,
            ),
          );
          Navigator.of(context).maybePop();
        },
      ),
    );
  }
}
