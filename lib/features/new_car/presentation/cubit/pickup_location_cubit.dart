import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';

class PickupLocationCubit extends Cubit<List<dynamic>> {
  PickupLocationCubit() : super(['', 0.0, 0.0]);

  AppLocalizations? locale;

  String? setLocation(
    BuildContext context,
    String location,
    double? latitude,
    double? longitude,
  ) {
    locale = AppLocalizations.of(context);
    try {
      if (location.isEmpty) {
        return locale!.fieldCannotBeEmpty;
      } else if (location.length > 500) {
        return locale!.addressCannotBeMoreThan500Letters;
      } else {
        emit([
          location,
          latitude,
          longitude,
        ]);
        return null;
      }
    } catch (e) {
      AppUtil.captureException(e);
      return null;
    }
  }
}
