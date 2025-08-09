import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/enums/license_status.dart';
import '../../../../core/styles/style_consts.dart';
import '../../../../core/styles/text_styles.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../../../../core/widgets/custom_row.dart';
import '../cubit/update_driver_license_cubit.dart';
import 'driver_license_image.dart';
import 'driver_license_status_badge.dart';

class UserDriverLicenseCard extends StatelessWidget {
  const UserDriverLicenseCard({
    Key? key,
    required this.locale,
    required this.driverLicenseStatus,
    required this.handleDriverLicenseState,
    required this.onDriversLicenseTapped,
  }) : super(key: key);

  final AppLocalizations? locale;
  final int? driverLicenseStatus;
  final Function(BuildContext context, UpdateDriverLicenseState state)
      handleDriverLicenseState;
  final Function(String title) onDriversLicenseTapped;

  @override
  Widget build(BuildContext context) {
    bool showUploadSection = driverLicenseStatus == null ||
        (driverLicenseStatus != null &&
            driverLicenseStatus!.getLicenseStatus().isRefused);
    return Container(
      width: double.infinity,
      margin: const EdgeInsetsDirectional.only(
        start: StyleConsts.margin,
        end: StyleConsts.margin,
        top: StyleConsts.margin,
      ),
      decoration: StyleConsts.universalDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const SizedBox(height: StyleConsts.mediumMargin),
          CustomRow(
            horizontalMargin: const HorizontalMargin.symmetric(
              margin: StyleConsts.mediumMargin,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  locale!.driversLicense,
                  style: TextStyles.textMediumBold,
                ),
                if (driverLicenseStatus != null)
                  DriverLicenseStatusBadge(
                    licenseStatus: driverLicenseStatus!.getLicenseStatus(),
                  ),
              ],
            ),
          ),
          if (showUploadSection)
            DriverLicenseImage(
              controller: controller,
              handleDriverLicenseState: handleDriverLicenseState,
              onDriversLicenseTapped: onDriversLicenseTapped,
            ),
          const SizedBox(height: StyleConsts.mediumMargin),
        ],
      ),
    );
  }
}
