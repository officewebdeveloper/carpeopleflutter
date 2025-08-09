import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../features/profile/domain/entities/user.dart';
import '../colors/app_colors.dart';

enum LicenseStatus {
  isNew,
  accepted,
  refused,
}

extension SwapRequestStatus on User {
  LicenseStatus? get licenseStatus =>
      driverLicenseStatus?.toInt().getLicenseStatus();
}

extension LicenseStatusParsing on int {
  LicenseStatus getLicenseStatus() => _intToLicenseStatus(this);
}

LicenseStatus _intToLicenseStatus(int index) {
  return LicenseStatus.values.singleWhere((status) => status.index == index);
}

extension LicenseStatusExt on LicenseStatus {
  bool get isNew => this == LicenseStatus.isNew;
  bool get isAccepted => this == LicenseStatus.accepted;
  bool get isRefused => this == LicenseStatus.refused;

  Color get color {
    switch (this) {
      case LicenseStatus.isNew:
        return AppColors.accentColor;
      case LicenseStatus.accepted:
        return AppColors.greenColor;
      case LicenseStatus.refused:
        return AppColors.orangeColor;
      default:
        return AppColors.orangeColor;
    }
  }

  String title(
    AppLocalizations locale,
  ) {
    switch (this) {
      case LicenseStatus.isNew:
        return locale.pending;
      case LicenseStatus.accepted:
        return locale.verified;
      case LicenseStatus.refused:
        return locale.uploadAgain;
      default:
        return "";
    }
  }
}
