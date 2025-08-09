import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/util/get_storage_controller.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../swap/domain/entities/car_condition.dart';
import '../../../swap/presentation/widgets/swap_request_step_two.dart';
import 'car_condition_page.ui.dart';

// ignore: must_be_immutable
class CarConditionPage extends StatelessWidget {
  static const String routeName = "/carCondition";

  CarConditionPage({
    Key? key,
  }) : super(key: key);

  CarAd? _carAd;
  CarCondition? carCondition;
  String? swapRules;
  final GetStorageController _controller = Get.put(GetStorageController());

  AppLocalizations? locale;

  @override
  Widget build(BuildContext context) {
    locale = AppLocalizations.of(context);
    _carAd = ModalRoute.of(context)!.settings.arguments as CarAd?;
    carCondition = _carAd!.carCondition;
    swapRules = _carAd?.user?.rule;
    return CarConditionPageView(this);
  }

  String getPageTitle() {
    return _controller.getUserId == _carAd!.user!.id
        ? locale!.conditionOfMyCar
        : locale!.hostCarCondition;
  }

  String conditionTitle(CarConditionType condition) {
    switch (condition) {
      case CarConditionType.NO_SCRATCHES:
        return locale!.noScratchesOrDents;
      case CarConditionType.SCRATCHES:
        return locale!.scratches;
      case CarConditionType.DENTS:
        return locale!.dents;
      case CarConditionType.IMPERFECTIONS:
        return locale!.imperfections;
      case CarConditionType.NO_IMPERFECTIONS:
        return locale!.noImperfections;
      default:
        return "";
    }
  }
}
