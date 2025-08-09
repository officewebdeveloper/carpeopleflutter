import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/util/app_util.dart';
import '../../../../core/util/time_util.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../new_car/presentation/cubit/date_select_radio_cubit.dart';
import '../../data/models/swap_request_step_model.dart';
import '../cubit/swap_req_date_cubit.dart';
import '../cubit/swap_req_step_cubit.dart';
import 'swap_request_page.ui.dart';

class SwapRequestPage extends StatefulWidget {
  static const String routeName = '/swapRequest';

  const SwapRequestPage({Key? key}) : super(key: key);

  @override
  State<SwapRequestPage> createState() => SwapRequestPageController();
}

class SwapRequestPageController extends State<SwapRequestPage> {
  AppLocalizations? locale;

  String? title;

  @override
  void initState() {
    super.initState();
    _initComponent();
  }

  List<FromTo>? dates;
  DateSelectType? dateSelectType;
  CarAd? carAd;

  @override
  Widget build(BuildContext context) {
    _initData(context);

    return SwapRequestPageView(this);
  }

  void setPageTitle(SwapReqStepModel swapReq) {
    title = swapReq.step == 2 ? locale!.conditionOfMyCar : locale!.swapRequest;
  }

  void _initData(BuildContext context) {
    try {
      locale = AppLocalizations.of(context);

      carAd = ModalRoute.of(context)!.settings.arguments as CarAd?;

      dates = [];
      dateSelectType = DateSelectType.otherDates;

      if (carAd!.fromToDates!.isNotEmpty) {
        dates = carAd!.fromToDates;
      } else {
        if (carAd!.availabilityDate == 1) {
          dateSelectType = DateSelectType.allDays;
        } else {
          dateSelectType = DateSelectType.allWeekends;
        }
      }
    } catch (e, s) {
      AppUtil.captureException(e, stackTrace: s);
    }
  }

  void _initComponent() {
    Future.delayed(Duration.zero, () {
      BlocProvider.of<SwapReqDateCubit>(
        context,
        listen: false,
      ).refresh();

      BlocProvider.of<SwapRequestStepCubit>(context, listen: false)
          .refreshStep();
    });
  }

  List<Map<String, DateTime?>> getDatesList(
    DateSelectType? dateSelectType,
    List<FromTo>? dates,
  ) {
    switch (dateSelectType) {
      case DateSelectType.allDays:
        {
          return [
            {
              'from': TimeUtil.zeroDateHours(DateTime.now()),
              'to': TimeUtil.zeroDateHours(
                  DateTime.now().add(const Duration(days: 365)))
            }
          ];
        }
      case DateSelectType.allWeekends:
        {
          return TimeUtil.getAllWeekends(
            TimeUtil.zeroDateHours(DateTime.now()),
            TimeUtil.zeroDateHours(
                DateTime.now().add(const Duration(days: 365))),
          );
        }
      case DateSelectType.otherDates:
        {
          return dates!
              .map(
                (date) => {
                  'from': date.from,
                  'to': date.to,
                },
              )
              .toList();
        }
      default:
        return [];
    }
  }
}
