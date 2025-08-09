import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_ad.dart';
import '../../domain/entities/calc_swap.dart';

class SwapReqStepModel extends Equatable {
  final int step;
  final CarAd? senderAd;
  final CarAd? receiverAd;
  final FromTo? fromToDate;
  final CalcSwap? calcSwap;

  const SwapReqStepModel({
    required this.step,
    required this.senderAd,
    required this.receiverAd,
    required this.fromToDate,
    required this.calcSwap,
  });

  @override
  List<Object?> get props => [
        step,
        senderAd,
        receiverAd,
        fromToDate,
        calcSwap,
      ];
}
