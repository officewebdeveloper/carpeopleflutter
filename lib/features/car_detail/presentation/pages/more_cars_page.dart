import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:get/get.dart';

import '../../../../core/enums/more_cars.dart';
import '../../../../core/util/get_storage_controller.dart';
import '../bloc/more_cars_bloc.dart';
import 'more_cars_page.ui.dart';

class MoreCarsPage extends StatefulWidget {
  static const String routeName = '/otherCars';

  const MoreCarsPage({Key? key}) : super(key: key);

  @override
  State<MoreCarsPage> createState() => MoreCarsPageController();
}

class MoreCarsPageController extends State<MoreCarsPage> {
  AppLocalizations? locale;

  late GetStorageController controller;
  late MoreCarsBloc moreCarsBloc;

  late Map<String, dynamic> payload;
  late MoreCarType? moreType;
  late String? adId;

  @override
  void initState() {
    super.initState();
    controller = Get.put(GetStorageController());
  }

  @override
  Widget build(BuildContext context) {
    _initData(context);
    return MoreCarsPageView(this);
  }

  void _initData(BuildContext context) {
    payload =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    locale = AppLocalizations.of(context);
    moreCarsBloc = BlocProvider.of<MoreCarsBloc>(
      context,
      listen: false,
    );

    moreType = payload['moreCarsType'] as MoreCarType?;
    adId = payload['adId'] as String?;

    moreCarsBloc.add(
      GetMoreCarsEvent(
        adId,
        controller.getUserId,
        getMoreCarType(moreType),
      ),
    );
  }

  int getMoreCarType(MoreCarType? type) {
    switch (type) {
      case MoreCarType.lessExpensiveCars:
        return 1;
      case MoreCarType.moreExpensiveCars:
        return 2;
      case MoreCarType.samePriceCars:
        return 3;
      default:
        return -1;
    }
  }

  String getTitle(MoreCarType? moreCarType) {
    switch (moreCarType) {
      case MoreCarType.moreExpensiveCars:
        return locale!.moreExpensiveCars;
      case MoreCarType.lessExpensiveCars:
        return locale!.lessExpensiveCars;
      case MoreCarType.samePriceCars:
        return locale!.samePriceCars;
      default:
        return locale!.moreExpensiveCars;
    }
  }

  void onRetry() {
    moreCarsBloc.add(
      GetMoreCarsEvent(
        adId,
        controller.getUserId,
        getMoreCarType(moreType),
      ),
    );
  }
}
