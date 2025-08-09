import 'package:equatable/equatable.dart';

import '../../../../core/enums/swap_status.dart';

class SwapModel extends Equatable {
  final SwapStatus swapStatus;
  final String swapStartDate;
  final String swapEndDate;
  final int swapPayedAmount;
  final int swapAmount;
  final int daysAmount;
  final int daysLeft;

  const SwapModel({
    required this.swapStatus,
    required this.swapStartDate,
    required this.swapEndDate,
    required this.swapPayedAmount,
    required this.swapAmount,
    required this.daysAmount,
    required this.daysLeft,
  });

  @override
  List<Object> get props => [
        swapStatus,
        swapStartDate,
        swapEndDate,
        swapPayedAmount,
        swapAmount,
        daysAmount,
        daysLeft,
      ];
}

// enum SwapStatus {
//   NotStarted,
//   Swapping,
//   SwappingExtended,
//   Ended,
// }
