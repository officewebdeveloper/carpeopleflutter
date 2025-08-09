import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/app_constants/app_images.dart';
import '../../../../core/colors/app_colors.dart';
import '../../../../core/enums/license_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';

class DriverLicenseStatusBadge extends StatelessWidget {
  const DriverLicenseStatusBadge({
    Key? key,
    required this.licenseStatus,
  }) : super(key: key);

  final LicenseStatus licenseStatus;

  @override
  Widget build(BuildContext context) {
    if (licenseStatus == LicenseStatus.refused) {
      return Container(
        padding: const EdgeInsetsDirectional.only(
          start: StyleConsts.padding,
          end: StyleConsts.padding,
          top: 5,
          bottom: StyleConsts.textMargin,
        ),
        decoration: BoxDecoration(
          color: licenseStatus.color,
          borderRadius: BorderRadius.circular(42),
        ),
        child: Text(
          licenseStatus.title(AppLocalizations.of(context)!),
          style: TextStyles.textSmallBold.copyWith(
            color: Colors.white,
          ),
        ),
      );
    } else {
      return Container(
        padding: const EdgeInsets.all(6),
        decoration: const BoxDecoration(
          color: AppColors.accentColor,
          shape: BoxShape.circle,
        ),
        child: Image.asset(
          AppImages.tick,
          width: 14,
          height: 14,
          fit: BoxFit.cover,
          color: Colors.white,
        ),
      );
    }
  }
}
