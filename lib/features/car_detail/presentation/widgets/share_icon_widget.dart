import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import '../../../../core/app_constants/app_icons.dart';
import '../../../../core/widgets/custom_icon.dart';
import '../../../home/domain/entities/car_ad.dart';
import 'share_bottom_sheet.dart';

class ShareIconWidget extends StatelessWidget {
  const ShareIconWidget({
    Key? key,
    required this.carAd,
  }) : super(key: key);

  final CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: const CustomIcon(icon: AppIcons.menuDot),
      onPressed: () {
        showMaterialModalBottomSheet(
          context: context,
          backgroundColor: Colors.transparent,
          builder: (_) => ShareBottomSheet(carAd: carAd!),
        );
      },
    );
  }
}
