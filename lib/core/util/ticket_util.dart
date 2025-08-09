import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../colors/app_colors.dart';

class TicketUtil {
  static String getStatus(AppLocalizations locale, int? status) {
    switch (status) {
      case 0:
        return locale.pending;
      case 1:
        return locale.answered;
      case 2:
        return locale.completed;
      default:
        return "N/A";
    }
  }

  static Color getStatusColor(int? status) {
    switch (status) {
      case 0:
        return AppColors.hintInputTextColor;
      case 1:
        return AppColors.colorBlue;
      case 2:
        return AppColors.greenColor;
      default:
        return AppColors.hintInputTextColor;
    }
  }
}
