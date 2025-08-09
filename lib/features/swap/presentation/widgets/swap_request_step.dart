import 'package:flutter/material.dart';

import '../../../home/domain/entities/car_ad.dart';
import '../../../new_car/presentation/cubit/date_select_radio_cubit.dart';
import '../../data/models/swap_request_step_model.dart';
import 'swap_request_step_one.dart';
import 'swap_request_step_three.dart';
import 'swap_request_step_two.dart';

class SwapRequestStep extends StatelessWidget {
  const SwapRequestStep({
    Key? key,
    required this.dateSelectType,
    required this.carAd,
    required this.swapReq,
    required this.datesList,
  }) : super(key: key);

  final DateSelectType? dateSelectType;
  final CarAd? carAd;
  final SwapReqStepModel swapReq;
  final List<Map<String, DateTime?>> datesList;

  @override
  Widget build(BuildContext context) {
    switch (swapReq.step) {
      case 1:
        return SwapRequestStepOne(
          dateSelectType: dateSelectType,
          dates: datesList,
          swapReqStepModel: SwapReqStepModel(
            step: 1,
            senderAd: swapReq.senderAd,
            receiverAd: carAd,
            fromToDate: null,
            calcSwap: null,
          ),
        );
      case 2:
        return SwapRequestStepTwo(
          swapReq: swapReq,
        );
      case 3:
        return SwapRequestStepThree(
          swapReqStepModel: swapReq,
        );
      default:
        return const Offstage();
    }
  }
}
